// The session: reading files and preparing them. Everything here depends only on a file's
// text, never on the translation unit that includes it.
#include "lex/lexer.h"
#include "pp/os_files.h"
#include "pp/pp.h"

#include <cstring>

namespace uc {

// An identifier written with universal character names, "\\u00FCber", as its UTF-8 spelling, "über",
// which is the one name both are: the spelling written into `out`, or `spelling` if it has none.
Str ucn_identifier(Str spelling, char* out, u32 capacity) {
    bool has = false;
    for (u64 i = 0; i < spelling.len && !has; ++i) has = spelling.data[i] == '\\';
    if (!has) return spelling;
    u32 at = 0;
    for (u64 i = 0; i < spelling.len;) {
        u32 cp = static_cast<u8>(spelling.data[i]);
        u32 used = 1;
        if (spelling.data[i] == '\\' && i + 1 < spelling.len && (spelling.data[i + 1] == 'u' || spelling.data[i + 1] == 'U')) {
            u32 digits = spelling.data[i + 1] == 'u' ? 4 : 8;
            u32 v = 0;
            bool ok = i + 2 + digits <= spelling.len;
            for (u32 k = 0; k < digits && ok; ++k) {
                char c = spelling.data[i + 2 + k];
                u32 d = c >= '0' && c <= '9' ? static_cast<u32>(c - '0') : c >= 'a' && c <= 'f' ? static_cast<u32>(c - 'a') + 10 : c >= 'A' && c <= 'F' ? static_cast<u32>(c - 'A') + 10 : 16u;
                ok = d < 16;
                v = v << 4 | d;
            }
            if (ok) {
                cp = v;
                used = 2 + digits;
            }
        }
        u32 need = used > 1 ? (cp < 0x80 ? 1u : cp < 0x800 ? 2u : cp < 0x10000 ? 3u : 4u) : 1u;
        if (at + need > capacity) return spelling;
        if (used == 1 || cp < 0x80) {
            out[at++] = static_cast<char>(cp);
        } else if (cp < 0x800) {
            out[at++] = static_cast<char>(0xC0 | cp >> 6);
            out[at++] = static_cast<char>(0x80 | (cp & 0x3F));
        } else if (cp < 0x10000) {
            out[at++] = static_cast<char>(0xE0 | cp >> 12);
            out[at++] = static_cast<char>(0x80 | (cp >> 6 & 0x3F));
            out[at++] = static_cast<char>(0x80 | (cp & 0x3F));
        } else {
            out[at++] = static_cast<char>(0xF0 | cp >> 18);
            out[at++] = static_cast<char>(0x80 | (cp >> 12 & 0x3F));
            out[at++] = static_cast<char>(0x80 | (cp >> 6 & 0x3F));
            out[at++] = static_cast<char>(0x80 | (cp & 0x3F));
        }
        i += used;
    }
    return Str{out, at};
}

namespace {

constexpr u32 kMaxParams = 1024;
constexpr u32 kMaxNesting = 256;

#define UC_PP_NAME_SPELLING(name, spelling) spelling,
const char* const kNameSpellings[] = {"", UC_PP_NAMES(UC_PP_NAME_SPELLING)};
#undef UC_PP_NAME_SPELLING

Dir directive_kind(u32 ident) {
    switch (ident) {
        case kPpName_if_: return Dir::If;
        case kPpName_ifdef: return Dir::Ifdef;
        case kPpName_ifndef: return Dir::Ifndef;
        case kPpName_elif: return Dir::Elif;
        case kPpName_elifdef: return Dir::Elifdef;
        case kPpName_elifndef: return Dir::Elifndef;
        case kPpName_else_: return Dir::Else;
        case kPpName_endif: return Dir::Endif;
        case kPpName_include: return Dir::Include;
        case kPpName_include_next: return Dir::IncludeNext;
        case kPpName_import: return Dir::Import;
        case kPpName_embed: return Dir::Embed;
        case kPpName_define: return Dir::Define;
        case kPpName_undef: return Dir::Undef;
        case kPpName_line: return Dir::Line;
        case kPpName_error: return Dir::Error;
        case kPpName_warning: return Dir::Warning;
        case kPpName_pragma: return Dir::Pragma;
        case kPpName_ident:
        case kPpName_sccs: return Dir::Ident;
        default: return Dir::Unknown;
    }
}

// Lexes `text` and converts the tokens to the preprocessor's form, interning identifiers.
void make_tokens(PpSession* session, Arena* tables, Str text, PpFile* file) {
    session->lex_tokens.clear();
    CommentWarnings comments = {};
    lex_file(&session->lex_tokens, text, &comments);
    if (comments.count != 0) {
        u32* at = push_array<u32>(tables, comments.count);
        std::memcpy(at, comments.at, u64{comments.count} * sizeof(u32));
        file->comment_warnings = at;
        file->comment_warning_count = comments.count;
    }
    u32 count = session->lex_tokens.count;
    PpToken* tokens = push_array<PpToken>(tables, count);
    const Token* raw = session->lex_tokens.data;
    char cleaned[1024];
    for (u32 i = 0; i < count; ++i) {
        PpToken token;  // plain-data-ok: every field is set below
        token.loc = raw[i].offset;
        token.length = raw[i].length;
        token.ident = 0;
        token.kind = raw[i].kind;
        token.reserved = 0;
        token.flags = static_cast<u16>(raw[i].flags | kPpFileLoc);
        if (raw[i].kind == Tok::Identifier) {
            Str spelling = {text.data + raw[i].offset, raw[i].length};
            if (raw[i].flags & kTokNeedsCleaning) {
                // An identifier split by a backslash-newline. One too long for the buffer keeps
                // its raw spelling: it is still one distinct name, just not the right one.
                if (raw[i].length <= sizeof(cleaned)) spelling = {cleaned, token_spelling(cleaned, text, raw[i])};
            }
            char names[256];
            token.ident = strtab_intern(&session->idents, ucn_identifier(spelling, names, sizeof names)).value;
        }
        tokens[i] = token;
    }
    file->tokens = tokens;
    file->token_count = count;
}

inline bool ends_line(const PpToken& token) {
    return (token.flags & kTokStartOfLine) != 0 || token.kind == Tok::Eof;
}

// Parses "#define NAME(params) body" and marks the body: parameters become MacroParam with
// their index, a pasting ## becomes PasteOp. `directive->body_tok` is at the macro's name on
// entry and at the first body token on return.
void prepare_define(PpToken* tokens, Directive* directive) {
    u32 at = directive->body_tok;
    u32 end = directive->end_tok;
    if (at >= end || tokens[at].kind != Tok::Identifier) {
        directive->flags |= kDirBad;
        return;
    }
    directive->name = tokens[at].ident;
    ++at;

    u32 params[kMaxParams];
    u32 param_count = 0;
    if (at < end && tokens[at].kind == Tok::LParen && !(tokens[at].flags & kTokLeadingSpace)) {
        directive->flags |= kDirFunctionLike;
        ++at;
        if (at < end && tokens[at].kind == Tok::RParen) {
            ++at;
        } else {
            for (;;) {
                if (at >= end || param_count == kMaxParams) {
                    directive->flags |= kDirBad;
                    return;
                }
                if (tokens[at].kind == Tok::Ellipsis) {
                    params[param_count++] = kPpName_va_args;
                    directive->flags |= kDirVariadic;
                    ++at;
                } else if (tokens[at].kind == Tok::Identifier) {
                    params[param_count++] = tokens[at].ident;
                    ++at;
                    if (at < end && tokens[at].kind == Tok::Ellipsis) {  // GNU: "args..."
                        directive->flags |= kDirVariadic;
                        ++at;
                    }
                } else {
                    directive->flags |= kDirBad;
                    return;
                }
                if (at < end && tokens[at].kind == Tok::RParen) {
                    ++at;
                    break;
                }
                if (at >= end || tokens[at].kind != Tok::Comma || (directive->flags & kDirVariadic)) {
                    directive->flags |= kDirBad;
                    return;
                }
                ++at;
            }
        }
    }
    directive->param_count = static_cast<u16>(param_count);
    directive->body_tok = at;
    for (u32 a = 1; a < param_count; ++a) {
        for (u32 b = 0; b < a; ++b) {
            if (params[a] == params[b]) directive->flags |= kDirBad;
        }
    }
    // "##" joins two tokens, so the body neither starts nor ends with it.
    if (at < end && (tokens[at].kind == Tok::HashHash || tokens[end - 1].kind == Tok::HashHash)) directive->flags |= kDirBad;

    for (u32 i = at; i < end; ++i) {
        PpToken& token = tokens[i];
        if (token.kind == Tok::HashHash) {
            token.kind = Tok::PasteOp;
            directive->flags |= kDirHasPaste;
        } else if (token.kind == Tok::Hash && (directive->flags & kDirFunctionLike)) {
            // "#" makes a string of a parameter. (MSVC's "#@" is a token of its own.)
            bool of_parameter = false;
            if (i + 1 < end && tokens[i + 1].kind == Tok::Identifier) {
                of_parameter = tokens[i + 1].ident == kPpName_va_opt && (directive->flags & kDirVariadic);
                for (u32 p = 0; p < param_count; ++p) of_parameter = of_parameter || params[p] == tokens[i + 1].ident;
            }
            if (!of_parameter) directive->flags |= kDirBad;
        } else if (token.kind == Tok::Identifier && (directive->flags & kDirFunctionLike)) {
            if (token.ident == kPpName_va_opt && (directive->flags & kDirVariadic)) {
                token.kind = Tok::VaOpt;
                directive->flags |= kDirHasVaOpt;
                continue;
            }
            for (u32 p = 0; p < param_count; ++p) {
                if (params[p] == token.ident) {
                    token.kind = Tok::MacroParam;
                    token.ident = p;
                    break;
                }
            }
        }
    }
}

// Finds the file's directives and links the conditionals.
void make_directives(PpSession* session, Arena* tables, PpFile* file) {
    PpToken* tokens = file->tokens;
    u32 count = file->token_count;

    // Count first, so the table is one exact allocation.
    u32 directive_count = 0;
    for (u32 i = 0; i < count; ++i) {
        if (tokens[i].kind == Tok::Hash && (tokens[i].flags & kTokStartOfLine)) ++directive_count;
    }
    file->directive_count = directive_count;
    if (directive_count == 0) {
        file->directives = nullptr;
        return;
    }
    Directive* directives = push_array_zero<Directive>(tables, directive_count);
    file->directives = directives;

    u32 open[kMaxNesting];  // the last directive so far of each conditional that is still open
    u32 depth = 0;
    u32 index = 0;
    for (u32 i = 0; i < count; ++i) {
        if (tokens[i].kind != Tok::Hash || !(tokens[i].flags & kTokStartOfLine)) continue;
        Directive* d = &directives[index];
        d->hash_tok = i;
        u32 at = i + 1;
        u32 end = at;
        while (!ends_line(tokens[end])) ++end;
        d->end_tok = end;
        d->body_tok = at;
        if (at == end) {
            d->kind = Dir::Null;
        } else if (tokens[at].kind == Tok::Identifier) {
            d->kind = directive_kind(tokens[at].ident);
            if (d->kind != Dir::Unknown) d->body_tok = at + 1;
        } else if (tokens[at].kind == Tok::Number) {
            d->kind = Dir::Line;  // "# 33 "file"", the form compilers write in their own output
        } else {
            d->kind = Dir::Unknown;
        }

        switch (d->kind) {
            case Dir::Define:
                prepare_define(tokens, d);
                break;
            case Dir::Undef:
            case Dir::Ifdef:
            case Dir::Ifndef:
            case Dir::Elifdef:
            case Dir::Elifndef:
                if (d->body_tok < end && tokens[d->body_tok].kind == Tok::Identifier) {
                    d->name = tokens[d->body_tok].ident;
                } else {
                    d->flags |= kDirBad;
                }
                break;
            default:
                break;
        }

        switch (d->kind) {
            case Dir::If:
            case Dir::Ifdef:
            case Dir::Ifndef:
                if (depth < kMaxNesting) {
                    open[depth] = index;
                } else {
                    d->flags |= kDirBad;
                }
                ++depth;
                break;
            case Dir::Elif:
            case Dir::Elifdef:
            case Dir::Elifndef:
            case Dir::Else:
                if (depth != 0 && depth <= kMaxNesting) {
                    const Directive& before = directives[open[depth - 1]];
                    if (before.kind == Dir::Else || (before.flags & kDirAfterElse)) {
                        d->flags |= kDirAfterElse;
                        for (u32 outer = 0; outer + 1 < depth; ++outer) directives[open[outer]].flags |= kDirHoldsAfterElse;
                    }
                    directives[open[depth - 1]].next_branch = index;
                    open[depth - 1] = index;
                } else {
                    d->flags |= kDirBad;
                }
                break;
            case Dir::Endif:
                if (depth != 0) {
                    if (depth <= kMaxNesting) directives[open[depth - 1]].next_branch = index;
                    --depth;
                } else {
                    d->flags |= kDirBad;
                }
                break;
            default:
                break;
        }
        ++index;
        i = end - 1;
    }
    // Conditionals still open at the end of the file keep next_branch 0: "no partner".
    (void)session;
}

}  // namespace

bool pp_session_init(PpSession* session) {
    if (!file_tree_init(&session->tree) || !strtab_init(&session->idents) ||
        !arena_init(&session->text, {.reserve_size = gigabytes(64), .name = "pp file text"}) ||
        !arena_init(&session->tables, {.reserve_size = gigabytes(64), .name = "pp file tables"}) ||
        !arena_init(&session->files_arena, {.reserve_size = gigabytes(1), .name = "pp files"}) ||
        !arena_init(&session->lex_arena, {.reserve_size = gigabytes(48), .name = "pp lexer tokens"})) {
        pp_session_destroy(session);
        return false;
    }
    session->files.init(&session->files_arena);
    session->lex_tokens.init(&session->lex_arena);
    PpFile none = {};
    session->files.push(none);
    for (u32 i = 1; i < kPpNameCount; ++i) {
        StrId id = strtab_intern(&session->idents, str_from_cstr(kNameSpellings[i]));
        UC_CHECK(id.value == i);
    }
    return true;
}

void pp_session_destroy(PpSession* session) {
    if (session->tree.nodes_arena.base) file_tree_destroy(&session->tree);
    if (session->idents.bytes.base) strtab_destroy(&session->idents);
    if (session->text.base) arena_destroy(&session->text);
    if (session->tables.base) arena_destroy(&session->tables);
    if (session->files_arena.base) arena_destroy(&session->files_arena);
    if (session->lex_arena.base) arena_destroy(&session->lex_arena);
    *session = {};
}

void pp_prepare_text(PpSession* session, Arena* tables, Str text, PpFile* out) {
    *out = {};
    out->text = text;
    make_tokens(session, tables, text, out);
    make_directives(session, tables, out);
}

void pp_session_add_file(PpSession* session, Str absolute_path, Str text) {
    u32 node = file_tree_add(&session->tree, absolute_path, false);
    PpFile file = {};
    pp_prepare_text(session, &session->tables, push_str(&session->text, text), &file);
    file.node = node;
    session->tree.nodes[node].file = session->files.push(file);
}

u32 pp_session_file(PpSession* session, u32 node) {
    if (node == 0) return 0;
    FsNode* fs = &session->tree.nodes[node];
    if (fs->file != 0) return fs->file;
    if (fs->flags & (kFsDirectory | kFsVirtual)) return 0;

    char buffer[4096];
    Str path = {};
    {
        u64 mark = arena_pos(&session->tables);
        Str pushed = file_tree_path(&session->tree, &session->tables, node);
        if (pushed.len < sizeof(buffer)) {
            std::memcpy(buffer, pushed.data, pushed.len);
            path = {buffer, pushed.len};
        }
        arena_reset_to(&session->tables, mark);
    }
    Str text = {};
    if (path.len == 0 || !os_file_read(&session->text, path, &text)) return 0;
    ++session->files_read;
    session->bytes_read += text.len;

    PpFile file = {};
    pp_prepare_text(session, &session->tables, text, &file);
    file.node = node;
    u32 index = session->files.push(file);
    session->tree.nodes[node].file = index;
    return index;
}

u32 pp_file_line(PpSession* session, PpFile* file, u32 offset) {
    if (file->line_starts == nullptr) {
        const char* text = file->text.data;
        u64 len = file->text.len;
        const char* end = text + len;
        // (Lines ended by '\n' alone, as nearly every file's are: found by memchr, which reads
        // many bytes at a time. With a '\r' anywhere, byte by byte.)
        bool newlines_only = std::memchr(text, '\r', len) == nullptr;
        u32 lines = 1;
        if (newlines_only) {
            for (const char* at = text; (at = static_cast<const char*>(std::memchr(at, '\n', static_cast<u64>(end - at)))) != nullptr; ++at) ++lines;
        } else {
            for (u64 i = 0; i < len; ++i) {
                if (text[i] == '\n') {
                    ++lines;
                } else if (text[i] == '\r') {
                    ++lines;
                    if (text[i + 1] == '\n') ++i;  // text[len] is the terminating zero
                }
            }
        }
        u32* starts = push_array<u32>(&session->tables, lines);
        u32 line = 0;
        starts[line++] = 0;
        if (newlines_only) {
            for (const char* at = text; (at = static_cast<const char*>(std::memchr(at, '\n', static_cast<u64>(end - at)))) != nullptr; ++at) {
                starts[line++] = static_cast<u32>(at - text + 1);
            }
        } else {
            for (u64 i = 0; i < len; ++i) {
                if (text[i] == '\n') {
                    starts[line++] = static_cast<u32>(i + 1);
                } else if (text[i] == '\r') {
                    if (text[i + 1] == '\n') ++i;
                    starts[line++] = static_cast<u32>(i + 1);
                }
            }
        }
        file->line_starts = starts;
        file->line_count = lines;
    }
    // The last line that starts at or before `offset`.
    u32 lo = 0;
    u32 hi = file->line_count;
    while (hi - lo > 1) {
        u32 mid = lo + (hi - lo) / 2;
        if (file->line_starts[mid] <= offset) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return lo + 1;
}

}  // namespace uc
