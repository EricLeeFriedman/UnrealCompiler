// The preprocessor proper: the context stack, macro expansion and directives. pp.h describes
// the design; the behaviour follows clang 20 (Lex/PPMacroExpansion.cpp, TokenLexer.cpp,
// PPDirectives.cpp, Pragma.cpp) in clang-cl mode.
#include "base/hash.h"
#include "lex/lexer.h"
#include "pp/pp_internal.h"
#include "pp/os_files.h"

namespace uc {

namespace {

constexpr u32 kNoLimit = ~0u;
constexpr char kPathSeparator = '\\';  // what clang-cl joins a directory and a header name with

enum { kNotExpanded, kExpanded, kProduced };

inline bool is_literal(Tok kind) { return kind >= Tok::CharConstant && kind <= Tok::Utf32StringLiteral; }

inline const PpFile* tu_pp_file(const Pp* pp, u32 tu_file) {
    u32 file = pp->tu_files.data[tu_file].file;
    return file != 0 ? &pp->session->files.data[file] : &pp->predefines;
}

inline PpContext* top_context(Pp* pp) { return &pp->contexts[pp->context_count - 1]; }

// The file being read: the highest file level of the context stack.
PpContext* current_file(Pp* pp) {
    for (u32 i = pp->context_count; i-- > 0;) {
        if (pp->contexts[i].kind == kPpCtxFile) return &pp->contexts[i];
    }
    return &pp->contexts[0];
}

inline void set_stop(PpContext* c) {
    u32 next_directive = c->dir < c->file->directive_count ? c->file->directives[c->dir].hash_tok : kNoLimit;
    c->stop = min_of(next_directive, c->line_limit);
}

// ---- locations and spellings -----------------------------------------------------------------

// The translation unit file whose location range holds `loc`.
u32 tu_file_at(const Pp* pp, u32 loc) {
    const PpTuFile* files = pp->tu_files.data;
    u32 lo = 0;
    u32 hi = pp->tu_files.count;
    while (hi - lo > 1) {
        u32 mid = lo + (hi - lo) / 2;
        if (files[mid].loc_base <= loc) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return lo;
}

// The spelling of `token` written to `out`, which has room for token.length bytes.
u32 write_spelling(const Pp* pp, const PpToken& token, char* out) {
    const char* text = pp_loc_text(pp, token.loc);
    if (!(token.flags & kTokNeedsCleaning)) {
        std::memcpy(out, text, token.length);
        return token.length;
    }
    Token raw = {};
    raw.length = token.length;
    raw.kind = token.kind;
    raw.flags = static_cast<u8>(token.flags);
    return token_spelling(out, Str{text, token.length}, raw);
}

char* scratch_push(Pp* pp, u64 size, u32* loc) {
    u64 offset = arena_pos(&pp->scratch_text);
    if (offset + size >= 0x3FFFFFF0ull) UC_FATAL("pp: more than 1 GiB of pasted and stringized text");
    *loc = kPpScratchBase + static_cast<u32>(offset);
    return push_array<char>(&pp->scratch_text, size);
}

// A token whose spelling is `text`, kept in the scratch text.
PpToken make_token(Pp* pp, Tok kind, const char* text, u32 length, u16 flags) {
    PpToken token = {};
    char* copy = scratch_push(pp, u64{length} + 1, &token.loc);
    std::memcpy(copy, text, length);
    copy[length] = 0;
    token.length = length;
    token.kind = kind;
    token.flags = flags;
    return token;
}

PpToken make_number(Pp* pp, u64 value, u16 flags) {
    char digits[20];
    return make_token(pp, Tok::Number, digits, format_u64(digits, value), flags);
}

// `text` as a string literal token: quoted, with " and \ escaped.
PpToken make_string(Pp* pp, Str text, u16 flags) {
    PpToken token = {};
    char* out = scratch_push(pp, text.len * 2 + 3, &token.loc);
    u32 at = 0;
    out[at++] = '"';
    for (u64 i = 0; i < text.len; ++i) {
        if (text.data[i] == '"' || text.data[i] == '\\') out[at++] = '\\';
        out[at++] = text.data[i];
    }
    out[at++] = '"';
    out[at] = 0;
    token.length = at;
    token.kind = Tok::StringLiteral;
    token.flags = flags;
    return token;
}

PpToken marker_token(Tok kind, u32 loc) {
    PpToken token = {};
    token.loc = loc;
    token.kind = kind;
    return token;
}

// ---- contexts --------------------------------------------------------------------------------

PpContext* push_context(Pp* pp) {
    if (pp->context_count == Pp::kMaxContexts) UC_FATAL("pp: macro expansions nested too deeply");
    PpContext* c = &pp->contexts[pp->context_count++];
    *c = {};
    return c;
}

void pop_context(Pp* pp) {
    PpContext* c = top_context(pp);
    if (c->macro != 0) pp->macros.data[c->macro].disabled = 0;
    if (c->kind == kPpCtxBuffer) pp->exp.truncate(c->exp_mark);
    if (c->kind == kPpCtxFile) --pp->include_depth;
    --pp->context_count;
}

bool next_is_lparen(const Pp* pp) {
    for (u32 i = pp->context_count; i-- > 0;) {
        const PpContext* c = &pp->contexts[i];
        if (c->kind == kPpCtxFile) {
            if (c->tok == c->line_limit) return false;
            return c->file->tokens[c->tok].kind == Tok::LParen;
        }
        if (c->cur != c->end) return c->cur->kind == Tok::LParen;
    }
    return false;
}

// Ends the directive line `c` is reading: drops any expansion still above the file and moves
// past the line.
void end_directive_line(Pp* pp, PpContext* c, const Directive& d) {
    while (top_context(pp) != c) pop_context(pp);
    c->tok = d.end_tok;
    c->line_limit = kNoLimit;
    c->in_pragma = 0;
    c->no_expand = 0;
    set_stop(c);
}

// ---- files -----------------------------------------------------------------------------------

struct Found {
    u32 node;
    u32 dir_index;  // search directory it was found in, plus 1; 0 if found another way
    Str dir;        // what to put before the name to make __FILE__; empty: the name alone
};

inline bool is_file_node(const FileTree* tree, u32 node) {
    return node != 0 && !(tree->nodes.data[node].flags & kFsDirectory);
}

bool find_include_node(Pp* pp, Str name, bool angled, u32 search_from, Found* out) {
    FileTree* tree = &pp->session->tree;
    ++pp->stats.include_lookups;
    *out = {};
    if (path_is_absolute(tree, name)) {
        out->node = file_tree_lookup(tree, pp->cwd_node, name);
        return is_file_node(tree, out->node);
    }
    if (!angled && search_from == 0) {
        // The including file's directory, then (as MSVC does) the directories of the files
        // that include it, innermost first.
        bool innermost = true;
        for (u32 i = pp->context_count; i-- > 0;) {
            const PpContext* c = &pp->contexts[i];
            if (c->kind != kPpCtxFile) continue;
            bool skip = (c->tu_file == 0 || c->tu_file == pp->forced_tail_tu) && !innermost;  // the predefines count only for forced includes
            innermost = false;
            if (skip) continue;
            const PpTuFile& includer = pp->tu_files.data[c->tu_file];
            u32 node = file_tree_lookup(tree, includer.dir_node, name);
            if (is_file_node(tree, node)) {
                out->node = node;
                out->dir = includer.dir_name;
                return true;
            }
        }
    }

    u64 hash = hash_str(name);
    if (search_from == 0) {
        u32 cached = pp->include_cache_index.find(hash, [&](u32 id) { return str_eq(pp->include_cache.data[id].name, name); });
        if (cached != HashIndex::kNone) {
            ++pp->stats.include_cache_hits;
            const PpIncludeCacheEntry& entry = pp->include_cache.data[cached];
            if (entry.node == 0) return false;
            out->node = entry.node;
            out->dir_index = entry.dir_index + 1;
            out->dir = pp->search_dirs.data[entry.dir_index].name;
            return true;
        }
    }
    PpIncludeCacheEntry entry = {};
    for (u32 i = search_from; i < pp->search_dirs.count; ++i) {
        u32 dir = pp->search_dirs.data[i].node;
        if (dir == 0) continue;
        u32 node = file_tree_lookup(tree, dir, name);
        if (is_file_node(tree, node)) {
            entry.node = node;
            entry.dir_index = i;
            break;
        }
    }
    if (search_from == 0) {
        entry.name = push_str(&pp->misc, name);
        pp->include_cache_index.add(hash, pp->include_cache.push(entry));
    }
    if (entry.node == 0) return false;
    out->node = entry.node;
    out->dir_index = entry.dir_index + 1;
    out->dir = pp->search_dirs.data[entry.dir_index].name;
    return true;
}

// Marks what it finds kFsFound: the files a compile needs, for jcc-frontend --deps.
bool find_include(Pp* pp, Str name, bool angled, u32 search_from, Found* out) {
    if (!find_include_node(pp, name, angled, search_from, out)) return false;
    pp->session->tree.nodes.data[out->node].flags |= kFsFound;
    return true;
}

inline bool is_any_separator(char c) { return c == '/' || c == '\\'; }

// The translation unit's record of a session file, made the first time the file is named.
u32 tu_file_for(Pp* pp, u32 file_index, const Found& found, Str name) {
    if (u32* existing = pp->tu_file_of.find(file_index)) return *existing;
    const PpFile& file = pp->session->files.data[file_index];
    PpTuFile f = {};
    f.file = file_index;
    f.loc_base = pp->next_loc_base;
    if (u64{pp->next_loc_base} + file.text.len + 1 >= kPpScratchBase) UC_FATAL("pp: translation unit reads more than 3 GiB of source");
    pp->next_loc_base += static_cast<u32>(file.text.len) + 1;
    f.dir_node = pp->session->tree.nodes.data[file.node].parent;
    if (found.dir.len != 0) {
        bool separated = is_any_separator(found.dir.data[found.dir.len - 1]);
        char* joined = push_array<char>(&pp->misc, found.dir.len + name.len + 2);
        u64 at = 0;
        std::memcpy(joined, found.dir.data, found.dir.len);
        at += found.dir.len;
        if (!separated) joined[at++] = kPathSeparator;
        std::memcpy(joined + at, name.data, name.len);
        at += name.len;
        joined[at] = 0;
        f.name = {joined, at};
    } else {
        f.name = push_str(&pp->misc, name);
    }
    u64 cut = f.name.len;
    while (cut != 0 && !is_any_separator(f.name.data[cut - 1])) --cut;
    if (cut == 0) {
        f.dir_name = str_lit(".");
    } else {
        f.dir_name = {f.name.data, cut > 1 ? cut - 1 : 1};
    }
    f.system = found.dir_index != 0 && found.dir_index - 1 >= pp->system_dirs_from;
    u32 index = pp->tu_files.push(f);
    pp->tu_file_of.put(file_index, index);
    return index;
}

void enter_file(Pp* pp, u32 tu_file, u32 search_from) {
    PpContext* c = push_context(pp);
    c->kind = kPpCtxFile;
    c->file = tu_pp_file(pp, tu_file);
    c->tu_file = tu_file;
    c->line_limit = kNoLimit;
    c->loc_base = pp->tu_files.data[tu_file].loc_base;
    c->search_from = search_from;
    set_stop(c);
    ++pp->include_depth;
    ++pp->stats.files_entered;
}

// ---- macro definitions -----------------------------------------------------------------------

void ensure_macro_slot(Pp* pp, u32 ident) {
    if (ident < pp->macro_of.count) return;
    // Grow to the identifier table's size: later lookups of names seen so far need no check.
    u32 want = max_of(ident + 1, strtab_count(&pp->session->idents));
    u32 extra = want - pp->macro_of.count;
    std::memset(pp->macro_of.push_n(extra), 0, u64{extra} * sizeof(u32));
}

void set_macro(Pp* pp, u32 ident, u32 macro) {
    ensure_macro_slot(pp, ident);
    pp->macro_of.data[ident] = macro;
}

inline u32 macro_index(const Pp* pp, u32 ident) {
    return ident < pp->macro_of.count ? pp->macro_of.data[ident] : 0;
}

// ---- # and ## --------------------------------------------------------------------------------

// The tokens as one string literal (or character constant): the # and #@ operators.
PpToken stringify(Pp* pp, const PpToken* tokens, u32 count, bool charify) {
    u64 room = 3;
    for (u32 i = 0; i < count; ++i) room += u64{tokens[i].length} * 2 + 1;
    PpToken result = {};
    char* out = scratch_push(pp, room, &result.loc);
    u32 at = 0;
    out[at++] = '"';
    for (u32 i = 0; i < count; ++i) {
        const PpToken& token = tokens[i];
        if (i != 0 && (token.flags & (kTokLeadingSpace | kTokStartOfLine))) out[at++] = ' ';
        if (is_literal(token.kind)) {
            // Escape what would end or change the string we are building.
            u32 start = at + token.length;  // write the spelling high in the buffer, then expand it downwards
            u32 length = write_spelling(pp, token, out + start);
            for (u32 k = 0; k < length; ++k) {
                char ch = out[start + k];
                // (A line's end inside a raw string literal is written "\n".)
                if (ch == '\r' && k + 1 < length && out[start + k + 1] == '\n') continue;
                if (ch == '\n') ch = 'n';
                if (ch == '"' || ch == '\\' || ch != out[start + k]) out[at++] = '\\';
                out[at++] = ch;
            }
        } else {
            at += write_spelling(pp, token, out + at);
        }
    }
    // A backslash that would escape the closing quote is dropped, as clang does.
    u32 backslashes = 0;
    while (at - backslashes > 1 && out[at - 1 - backslashes] == '\\') ++backslashes;
    if (backslashes & 1) --at;
    out[at++] = '"';
    if (charify) {
        out[0] = '\'';
        out[at - 1] = '\'';
    }
    out[at] = 0;
    result.length = at;
    result.kind = charify ? Tok::CharConstant : Tok::StringLiteral;
    result.flags = kPpStringified;
    return result;
}

// Pastes `rhs` onto `*lhs`. Returns false, leaving `*lhs` alone, if the two spellings do not
// form one token.
bool paste(Pp* pp, PpToken* lhs, const PpToken& rhs) {
    u64 mark = arena_pos(&pp->scratch_text);
    u32 loc = 0;
    char* text = scratch_push(pp, u64{lhs->length} + rhs.length + 1, &loc);
    u32 length = write_spelling(pp, *lhs, text);
    length += write_spelling(pp, rhs, text + length);
    text[length] = 0;

    Array<Token>* lexed = &pp->session->lex_tokens;
    lexed->clear();
    lex_file(lexed, Str{text, length});
    if (lexed->count != 2 || lexed->data[0].offset != 0 || lexed->data[0].length != length) {
        arena_reset_to(&pp->scratch_text, mark);
        return false;
    }
    const Token& made = lexed->data[0];
    PpToken result = {};
    result.loc = loc;
    result.length = length;
    result.kind = made.kind;
    result.flags = static_cast<u16>((made.flags & ~(kTokStartOfLine | kTokLeadingSpace)) |
                                    (lhs->flags & (kTokStartOfLine | kTokLeadingSpace)));
    if (made.kind == Tok::Identifier) result.ident = strtab_intern(&pp->session->idents, Str{text, length}).value;
    *lhs = result;
    return true;
}

// Where to report what is wrong at `loc`, inside a call of the macro `name`: there, as clang does, unless the tokens come from
// somewhere else (a macro's body, or ##), where the macro's name is the place to show.
static u32 written_near(const PpToken& name, u32 loc) { return loc > name.loc && loc - name.loc < 8192 && loc < kPpScratchBase ? loc : name.loc; }

// Applies the ## operators in pp->exp[mark..]. Also joins L and a string made by #, which is
// how MSVC forms a wide string from L#x.
void paste_pass(Pp* pp, u32 mark, const PpToken& name) {
    PpToken* tokens = pp->exp.data;
    u32 count = pp->exp.count;
    u32 w = mark;
    for (u32 r = mark; r < count; ++r) {
        if (tokens[r].kind == Tok::PasteOp) {
            if (w == mark || r + 1 == count || tokens[r + 1].kind == Tok::PasteOp) continue;  // nothing to paste
            ++r;
            if (!paste(pp, &tokens[w - 1], tokens[r])) {
                // (An error in clang, except of a system header's; GNU's ", ## __VA_ARGS__" pastes nothing, and MSVC's "/##/"
                // makes a comment.)
                const PpToken& left = tokens[w - 1];
                if (left.kind != Tok::Comma && !(left.kind == Tok::Slash && (tokens[r].kind == Tok::Slash || tokens[r].kind == Tok::Star)) && !((pp->options.warnings | pp->warnings_off) & kPpNoPasteError) && !pp_in_system_header(pp, left.loc))
                    pp_error(pp, pp->call_loc != 0 ? pp->call_loc : written_near(name, left.loc), "pasting these two tokens does not make a token");
                tokens[w++] = tokens[r];
            }
            continue;
        }
        if (tokens[r].kind == Tok::Identifier && tokens[r].ident == kPpName_L && r + 1 < count &&
            (tokens[r + 1].flags & kPpStringified) && tokens[r + 1].kind == Tok::StringLiteral) {
            PpToken joined = tokens[r];
            if (paste(pp, &joined, tokens[r + 1])) {
                tokens[w++] = joined;
                ++r;
                continue;
            }
        }
        tokens[w++] = tokens[r];
    }
    pp->exp.truncate(w);
}

// ---- function-like macros --------------------------------------------------------------------

struct MacroArgs {
    PpToken* tokens;       // every argument's tokens, each argument followed by an ArgEnd
    u32* starts;           // starts[i] .. starts[i+1]-1 (the ArgEnd) is argument i
    const PpToken** pre;   // argument i fully macro-expanded, once it has been needed
    u32* pre_count;
    u8* pre_done;
    u32 count;
    bool varargs_elided;   // the variadic argument was left out, comma and all
};

// Reads "( arguments )" of a call of the macro `d`. Returns false after an error; the call's
// tokens are consumed either way.
bool collect_args(Pp* pp, const PpToken& name, const Directive& d, MacroArgs* args, PpToken* rparen) {
    u32 params = d.param_count;
    bool variadic = (d.flags & kDirVariadic) != 0;
    args->starts = push_array<u32>(&pp->work, u64{params} + 2);
    args->pre = push_array_zero<const PpToken*>(&pp->work, u64{params} + 1);
    args->pre_count = push_array_zero<u32>(&pp->work, u64{params} + 1);
    args->pre_done = push_array_zero<u8>(&pp->work, u64{params} + 1);
    Array<PpToken> tokens = {};
    tokens.init(&pp->work, 32);

    PpToken t = {};
    pp_lex(pp, &t, false);  // the '('
    u32 actuals = 0;
    u32 fixed_left = params;
    bool elided_comma = false;
    bool too_many = false;
    u32 extra = 0;  // where the first argument too many starts
    for (;;) {
        u32 start = tokens.count;
        u32 depth = 0;
        for (;;) {
            pp_lex(pp, &t, false);
            if (t.kind == Tok::Eof || t.kind == Tok::Eod || t.kind == Tok::ArgEnd) {
                // (The end of an argument that is being expanded is left for pre_expand to find.)
                if (t.kind == Tok::ArgEnd && top_context(pp)->kind == kPpCtxArg) --top_context(pp)->cur;
                pp_error(pp, name.loc, "unterminated function-like macro invocation");
                return false;
            }
            if (t.kind == Tok::RParen) {
                if (depth == 0) break;
                --depth;
            } else if (t.kind == Tok::LParen) {
                ++depth;
            } else if (t.kind == Tok::Comma) {
                if (t.flags & kPpIgnoredComma) {
                    // (Passed over once: it separates the arguments of a call it lands in after this one.)
                    t.flags &= static_cast<u16>(~kPpIgnoredComma);
                } else if (depth == 0 && (!variadic || fixed_left > 1)) {
                    break;
                }
            }
            tokens.push(t);
        }
        bool closed = t.kind == Tok::RParen;
        if (closed) {
            *rparen = t;
            if (tokens.count != 0 && (tokens.last().flags & kPpCommaAfterElided)) elided_comma = true;
            if (tokens.count == 0) break;  // "()" is no argument, not one empty argument
        }
        if (actuals < params) {
            args->starts[actuals] = start;
        } else if (!too_many) {
            too_many = true;
            extra = tokens.count > start ? tokens[start].loc : t.loc;
        }
        tokens.push(marker_token(Tok::ArgEnd, t.loc));
        ++actuals;
        if (fixed_left != 0) --fixed_left;
        if (closed) break;
    }

    if (too_many) {
        pp_error(pp, written_near(name, extra), "too many arguments provided to function-like macro invocation");
        return false;
    }
    if (actuals < params) {
        if (actuals == 0 && params == 1) {
            // F() for a one-parameter macro: one empty argument, which counts as elided when
            // that parameter is the variadic one.
            args->varargs_elided = variadic;
        } else if ((elided_comma || variadic) && (actuals + 1 == params || (actuals == 0 && params == 2))) {
            args->varargs_elided = true;
        } else {
            pp_error(pp, written_near(name, t.loc), "too few arguments provided to function-like macro invocation");
            return false;
        }
        while (actuals < params) {
            args->starts[actuals++] = tokens.count;
            tokens.push(marker_token(Tok::ArgEnd, t.loc));
        }
    }
    args->starts[params] = tokens.count;
    args->tokens = tokens.data;
    args->count = params;
    return true;
}

inline const PpToken* raw_arg(const MacroArgs* args, u32 i, u32* count) {
    *count = args->starts[i + 1] - args->starts[i] - 1;
    return args->tokens + args->starts[i];
}

// Fully expands argument `i`, as the standard requires before it replaces a parameter that is
// not an operand of # or ##.
void pre_expand(Pp* pp, MacroArgs* args, u32 i) {
    if (args->pre_done[i]) return;
    args->pre_done[i] = 1;
    u32 count = 0;
    const PpToken* raw = raw_arg(args, i, &count);
    bool has_macro = false;
    for (u32 k = 0; k < count && !has_macro; ++k) {
        has_macro = raw[k].kind == Tok::Identifier && pp_is_macro(pp, raw[k].ident);
    }
    if (!has_macro) {
        args->pre[i] = raw;
        args->pre_count[i] = count;
        return;
    }
    PpContext* c = push_context(pp);
    c->kind = kPpCtxArg;
    c->cur = raw;
    c->end = raw + count + 1;  // through the ArgEnd
    u32 depth = pp->context_count;
    ++pp->arg_depth;
    Array<PpToken> expanded = {};
    expanded.init(&pp->work, count + 8);
    PpToken t = {};
    for (;;) {
        pp_lex(pp, &t, true);
        if (t.kind == Tok::ArgEnd || t.kind == Tok::Eof) break;
        expanded.push(t);
    }
    --pp->arg_depth;
    // The ArgEnd came from the argument's own level, which is therefore on top again.
    UC_CHECK(pp->context_count == depth);
    pop_context(pp);
    args->pre[i] = expanded.data;
    args->pre_count[i] = expanded.count;
}

struct Substitution {
    Pp* pp;
    const PpToken* body;
    u32 loc_add;
    const Directive* d;
    MacroArgs* args;
    u32 mark;         // where this expansion starts in pp->exp
    bool next_space;  // the next token written gets a leading space
};

inline void append_arg(Pp* pp, const PpToken* tokens, u32 count) {
    PpToken* out = pp->exp.push_n(count);
    for (u32 i = 0; i < count; ++i) {
        out[i] = tokens[i];
        out[i].flags &= static_cast<u16>(~kPpFileLoc);
    }
}

// Drops a comma that precedes an empty __VA_ARGS__ (GNU's ", ## __VA_ARGS__", and MSVC's
// habit of doing so without the ##).
bool remove_comma_before_va_args(Substitution* s, u32 arg) {
    Array<PpToken>* exp = &s->pp->exp;
    if (!(s->d->flags & kDirVariadic) || arg != s->d->param_count - 1u) return false;
    if (exp->count == s->mark || exp->last().kind != Tok::Comma) return false;
    exp->pop();
    if (exp->count > s->mark) {
        if (exp->last().kind == Tok::PasteOp) exp->pop();
        if (exp->count > s->mark) exp->last().flags |= kPpCommaAfterElided;
    }
    s->next_space = false;
    return true;
}

// Writes body[begin..end) to pp->exp with parameters replaced. Mirrors clang's
// TokenLexer::ExpandFunctionArguments, including which ## operators survive next to an empty
// argument; paste_pass then applies the ones that do.
void substitute(Substitution* s, u32 begin, u32 end) {
    Pp* pp = s->pp;
    const PpToken* body = s->body;
    Array<PpToken>* exp = &pp->exp;
    bool function_like = (s->d->flags & kDirFunctionLike) != 0;
    bool stringify_va_opt = false;
    bool charify_va_opt = false;

    for (u32 i = begin; i < end; ++i) {
        PpToken cur = body[i];
        cur.loc += s->loc_add;
        cur.flags &= static_cast<u16>(~(kPpFileLoc | kTokStartOfLine));
        if (i != begin && body[i - 1].kind != Tok::PasteOp && (cur.flags & kTokLeadingSpace)) s->next_space = true;

        if (cur.kind == Tok::VaOpt && i + 1 < end && body[i + 1].kind == Tok::LParen) {
            u32 close = i + 2;
            for (u32 depth = 0; close < end; ++close) {
                if (body[close].kind == Tok::LParen) {
                    ++depth;
                } else if (body[close].kind == Tok::RParen) {
                    if (depth == 0) break;
                    --depth;
                }
            }
            u32 va = s->d->param_count - 1u;
            bool space = s->next_space;
            s->next_space = false;
            u32 start = exp->count;
            if (s->args->pre_count[va] != 0) substitute(s, i + 2, close);
            if (stringify_va_opt) {
                PpToken made = stringify(pp, exp->data + start, exp->count - start, charify_va_opt);
                if (space) made.flags |= kTokLeadingSpace;
                exp->truncate(start);
                exp->push(made);
                stringify_va_opt = false;
            } else if (exp->count == start) {
                // Nothing came out: next to a ## it behaves as an empty argument does.
                if (exp->count > s->mark && exp->last().kind == Tok::PasteOp) {
                    exp->pop();
                } else if (close + 1 < end && body[close + 1].kind == Tok::PasteOp) {
                    ++close;
                }
            } else {
                PpToken& first = exp->data[start];
                first.flags = static_cast<u16>((first.flags & ~kTokLeadingSpace) | (space ? kTokLeadingSpace : 0));
            }
            s->next_space = false;
            i = close;
            continue;
        }

        if ((cur.kind == Tok::Hash || cur.kind == Tok::HashAt) && function_like && i + 1 < end) {
            if (body[i + 1].kind == Tok::MacroParam) {
                u32 count = 0;
                const PpToken* raw = raw_arg(s->args, body[i + 1].ident, &count);
                PpToken made = stringify(pp, raw, count, cur.kind == Tok::HashAt);
                if (s->next_space) made.flags |= kTokLeadingSpace;
                exp->push(made);
                ++i;
                s->next_space = false;
                continue;
            }
            if (body[i + 1].kind == Tok::VaOpt) {
                stringify_va_opt = true;
                charify_va_opt = cur.kind == Tok::HashAt;
                continue;
            }
        }

        bool nonempty_paste_before = exp->count > s->mark && exp->last().kind == Tok::PasteOp;
        bool paste_before = i != begin && body[i - 1].kind == Tok::PasteOp;
        bool paste_after = i + 1 != end && body[i + 1].kind == Tok::PasteOp;

        if (cur.kind != Tok::MacroParam) {
            exp->push(cur);
            if (s->next_space) {
                exp->last().flags |= kTokLeadingSpace;
                s->next_space = false;
            } else if (paste_before && !nonempty_paste_before) {
                exp->last().flags &= static_cast<u16>(~kTokLeadingSpace);
            }
            continue;
        }

        u32 arg = cur.ident;
        if (!paste_before && s->args->varargs_elided && remove_comma_before_va_args(s, arg)) continue;

        if (!paste_before && !paste_after) {
            u32 count = s->args->pre_count[arg];
            if (count != 0) {
                u32 first = exp->count;
                append_arg(pp, s->args->pre[arg], count);
                // A lone comma that came from an argument does not separate the arguments of a
                // call it lands in: MSVC's behaviour, which clang-cl copies.
                if (count == 1 && exp->last().kind == Tok::Comma) exp->last().flags |= kPpIgnoredComma;
                PpToken& head = exp->data[first];
                head.flags = static_cast<u16>((head.flags & ~(kTokLeadingSpace | kTokStartOfLine)) |
                                              (s->next_space ? kTokLeadingSpace : 0));
                s->next_space = false;
            }
            continue;
        }

        // An operand of ##: the argument goes in as written, not expanded.
        u32 count = 0;
        const PpToken* raw = raw_arg(s->args, arg, &count);
        if (count != 0) {
            bool comma_paste = false;
            if (nonempty_paste_before && exp->count - s->mark >= 2 && exp->data[exp->count - 2].kind == Tok::Comma &&
                arg == s->d->param_count - 1u && (s->d->flags & kDirVariadic)) {
                comma_paste = true;  // ", ## __VA_ARGS__" with arguments: the ## just goes away
                exp->pop();
            }
            u32 first = exp->count;
            append_arg(pp, raw, count);
            if (!comma_paste) {
                PpToken& head = exp->data[first];
                head.flags = static_cast<u16>((head.flags & ~(kTokLeadingSpace | kTokStartOfLine)) |
                                              (s->next_space ? kTokLeadingSpace : 0));
            }
            s->next_space = false;
            continue;
        }

        // An empty argument next to ##: the ## disappears with it.
        if (paste_after) {
            ++i;
            continue;
        }
        if (nonempty_paste_before) exp->pop();
        if (s->args->varargs_elided) remove_comma_before_va_args(s, arg);
    }
}

// Makes the expansion in pp->exp[mark..] the top of the context stack.
int push_expansion(Pp* pp, u32 mark, u32 macro, const PpToken& name) {
    if (pp->exp.count == mark) {
        pp->pending_flags |= name.flags & kTokLeadingSpace;
        return kExpanded;
    }
    PpToken& first = pp->exp.data[mark];
    first.flags = static_cast<u16>((first.flags & ~(kTokLeadingSpace | kTokStartOfLine)) | (name.flags & kTokLeadingSpace));
    PpContext* c = push_context(pp);
    c->kind = kPpCtxBuffer;
    c->cur = pp->exp.data + mark;
    c->end = pp->exp.data + pp->exp.count;
    c->exp_mark = mark;
    c->macro = macro;
    if (macro != 0) pp->macros.data[macro].disabled = 1;
    return kExpanded;
}

// ---- pragmas ---------------------------------------------------------------------------------

// The text between the quotes of a plain string literal token; empty if it is not one.
Str string_content(const Pp* pp, const PpToken& token, u32 loc_add) {
    if (token.kind != Tok::StringLiteral || token.length < 2 || (token.flags & (kTokNeedsCleaning | kTokHasUdSuffix))) return {};
    const char* text = pp_loc_text(pp, token.loc + loc_add);
    if (text[0] != '"') return {};
    return Str{text + 1, token.length - 2u};
}

void push_or_pop_macro(Pp* pp, bool push, Str name) {
    if (name.len == 0) return;
    u32 ident = strtab_intern(&pp->session->idents, name).value;
    if (push) {
        PpSavedMacro saved = {ident, macro_index(pp, ident)};
        pp->saved_macros.push(saved);
        return;
    }
    for (u32 i = pp->saved_macros.count; i-- > 0;) {
        if (pp->saved_macros.data[i].ident != ident) continue;
        set_macro(pp, ident, pp->saved_macros.data[i].macro);
        for (u32 k = i; k + 1 < pp->saved_macros.count; ++k) pp->saved_macros.data[k] = pp->saved_macros.data[k + 1];
        pp->saved_macros.pop();
        return;
    }
}

enum { kPragmaPass, kPragmaPassUnexpanded, kPragmaDone };

void push_warnings(Pp* pp) {
    // (Deeper than 32 the state is not kept, and a "pop" there leaves it as it is.)
    const u32 shift = 2 * pp->undef_depth;
    if (pp->undef_depth < 32) pp->undef_stack = (pp->undef_stack & ~(3ull << shift)) | (static_cast<u64>(pp->undef_says) << shift);
    if (pp->undef_depth < 32) pp->warnings_off_stack[pp->undef_depth] = static_cast<u8>(pp->warnings_off);
    ++pp->undef_depth;
}

void pop_warnings(Pp* pp) {
    if (pp->undef_depth == 0) return;
    --pp->undef_depth;
    if (pp->undef_depth < 32) {
        pp->undef_says = static_cast<u8>((pp->undef_stack >> (2 * pp->undef_depth)) & 3);
        pp->warnings_off = pp->warnings_off_stack[pp->undef_depth];
    }
}

// "#pragma warning(push | pop | disable : 4005)": MSVC's C4005 is -Wmacro-redefined, and the pushes are the ones
// of "#pragma clang diagnostic", as in clang. `tokens` start at the "warning".
void pragma_msvc_warnings(Pp* pp, const PpToken* tokens, u32 count, u32 loc_add) {
    if (count < 4 || tokens[1].kind != Tok::LParen || tokens[2].kind != Tok::Identifier) return;
    const Str verb = strtab_get(&pp->session->idents, StrId{tokens[2].ident});
    if (str_eq(verb, str_lit("push"))) push_warnings(pp);
    if (str_eq(verb, str_lit("pop"))) pop_warnings(pp);
    if (!str_eq(verb, str_lit("disable"))) return;
    for (u32 i = 3; i < count && tokens[i].kind != Tok::Semi; ++i) {
        if (tokens[i].kind == Tok::Number && str_eq(Str{pp_loc_text(pp, tokens[i].loc + loc_add), tokens[i].length}, str_lit("4005"))) pp->warnings_off |= kPpWarnMacroRedefined;
    }
}

// "#pragma clang diagnostic push | pop | ignored "-W..." | warning "-W..."" (also GCC), for the preprocessor's
// warnings; "error "-Wundef"" too. `tokens` start at the "clang" or "GCC".
void pragma_warnings(Pp* pp, const PpToken* tokens, u32 count, u32 loc_add) {
    if (count < 3 || tokens[1].kind != Tok::Identifier || tokens[2].kind != Tok::Identifier) return;
    const PpSession* session = pp->session;
    if (!str_eq(strtab_get(&session->idents, StrId{tokens[1].ident}), str_lit("diagnostic"))) return;
    const Str verb = strtab_get(&session->idents, StrId{tokens[2].ident});
    if (str_eq(verb, str_lit("push"))) {
        push_warnings(pp);
    } else if (str_eq(verb, str_lit("pop"))) {
        pop_warnings(pp);
    } else if (count > 3 && tokens[3].kind == Tok::StringLiteral) {
        const Str flag = string_content(pp, tokens[3], loc_add);
        const bool all = str_eq(flag, str_lit("-Weverything"));
        u32 others = all ? kPpWarnMacroRedefined | kPpWarnExtraTokens | kPpWarnDirective | kPpWarnComment : 0u;
        if (str_eq(flag, str_lit("-Wmacro-redefined"))) others = kPpWarnMacroRedefined;
        if (str_eq(flag, str_lit("-Wextra-tokens"))) others = kPpWarnExtraTokens;
        if (str_eq(flag, str_lit("-W#warnings")) || str_eq(flag, str_lit("-Wcpp"))) others = kPpWarnDirective;
        if (str_eq(flag, str_lit("-Wcomment")) || str_eq(flag, str_lit("-Wcomments")) || str_eq(flag, str_lit("-Wall")) || str_eq(flag, str_lit("-Wmost"))) others = kPpWarnComment;
        if (str_eq(flag, str_lit("-Winvalid-token-paste"))) others = kPpNoPasteError;
        pp->warnings_off = str_eq(verb, str_lit("ignored")) ? pp->warnings_off | others : pp->warnings_off & ~others;
        if (!all && !str_eq(flag, str_lit("-Wundef"))) return;
        if (str_eq(verb, str_lit("ignored"))) pp->undef_says = kPpUndefIgnored;
        // (Turned on for everything, it stays as the command line has it: our other warnings do not read such a pragma.)
        if (str_eq(verb, str_lit("warning"))) pp->undef_says = all ? kPpUndefAsAsked : kPpUndefWarning;
        if (str_eq(verb, str_lit("error"))) pp->undef_says = all ? kPpUndefAsAsked : kPpUndefError;
    }
}

// Runs a pragma that is the preprocessor's own. `tokens` are the ones after "pragma", their
// locations `loc_add` short of the translation unit's (a file's own table is relative to the
// file). Returns kPragmaDone if it was, else how its tokens go to the output.
int run_own_pragma(Pp* pp, const PpToken* tokens, u32 count, u32 tu_file, u32 loc_add) {
    if (count == 0 || tokens[0].kind != Tok::Identifier) return kPragmaPass;
    // ("#pragma comment(libary, ...)": no kind of comment the linker knows. A macro there is expanded.)
    if (count >= 3 && tokens[1].kind == Tok::LParen && tokens[2].kind == Tok::Identifier && !pp_is_macro(pp, tokens[2].ident) && tokens[0].ident == strtab_intern(&pp->session->idents, str_lit("comment")).value) {
        static const char* const kinds[] = {"compiler", "exestr", "lib", "linker", "user"};
        bool known = false;
        for (const char* kind : kinds) known = known || tokens[2].ident == strtab_intern(&pp->session->idents, str_from_cstr(kind)).value;
        if (!known) pp_error(pp, tokens[2].loc + loc_add, "unknown kind of '#pragma comment'");
    }
    switch (tokens[0].ident) {
        case kPpName_once:
            pp->tu_files.data[tu_file].once = 1;
            return kPragmaDone;
        case kPpName_push_macro:
        case kPpName_pop_macro:
            if (count >= 3 && tokens[1].kind == Tok::LParen) {
                push_or_pop_macro(pp, tokens[0].ident == kPpName_push_macro, string_content(pp, tokens[2], loc_add));
            }
            return kPragmaDone;
        case kPpName_region:
        case kPpName_endregion:
        case kPpName_mark:
        case kPpName_include_alias:
            return kPragmaDone;
        case kPpName_clang:
        case kPpName_GCC:
            if (count >= 2 && tokens[1].kind == Tok::Identifier && tokens[1].ident == kPpName_system_header) {
                // (The file is one of the system's from here on: its warnings are not told. Not the main file.)
                if (tu_file > 1) pp->tu_files.data[tu_file].system = 1;
                return kPragmaDone;
            }
            if (tokens[0].ident == kPpName_clang && count >= 2 && tokens[1].kind == Tok::Identifier) {
                const auto is = [&](u32 i, const char* text) { return tokens[i].ident == strtab_intern(&pp->session->idents, str_from_cstr(text)).value; };
                // ("#pragma clang deprecated(NAME)", "final(NAME)" and "optimize on" or "off".)
                if ((is(1, "deprecated") || is(1, "final")) && (count < 3 || tokens[2].kind != Tok::LParen)) pp_error(pp, tokens[1].loc + loc_add, "expected '(' after '#pragma clang deprecated' or 'final'");
                if (is(1, "optimize") && (count < 3 || tokens[2].kind != Tok::Identifier || macro_index(pp, tokens[2].ident) == 0) && (count != 3 || tokens[2].kind != Tok::Identifier || (!is(2, "on") && !is(2, "off")))) pp_error(pp, tokens[1].loc + loc_add, "'#pragma clang optimize' takes \"on\" or \"off\"");
            }
            pragma_warnings(pp, tokens, count, loc_add);
            return kPragmaPassUnexpanded;
        case kPpName_warning:
            pragma_msvc_warnings(pp, tokens, count, loc_add);
            return kPragmaPass;
        default:
            return kPragmaPass;
    }
}

// __pragma(tokens) and _Pragma("text"): the pragma in a form macros can produce.
int expand_pragma_operator(Pp* pp, const PpToken& name, bool string_form) {
    // While an argument is being expanded ahead of substitution the pragma must not run yet;
    // it runs when the substituted tokens are read again.
    if (pp->arg_depth != 0 || !next_is_lparen(pp)) return kNotExpanded;
    Temp temp = temp_begin(&pp->work);
    Array<PpToken> tokens = {};
    tokens.init(&pp->work, 16);
    PpToken t = {};
    pp_lex(pp, &t, false);  // the '('
    bool ok = true;
    if (string_form) {
        pp_lex(pp, &t, true);
        PpToken literal = t;
        pp_lex(pp, &t, true);
        ok = t.kind == Tok::RParen && (literal.kind == Tok::StringLiteral || literal.kind == Tok::WideStringLiteral);
        if (ok) {
            // Undo the quoting, then lex what is left as the pragma's line.
            char* spelling = push_array<char>(&pp->work, literal.length + 1u);
            u32 length = write_spelling(pp, literal, spelling);
            u32 from = spelling[0] == 'L' ? 2 : 1;
            u32 loc = 0;
            char* text = scratch_push(pp, u64{length} + 1, &loc);
            u32 at = 0;
            for (u32 k = from; k + 1 < length; ++k) {
                if (spelling[k] == '\\' && k + 2 < length && (spelling[k + 1] == '"' || spelling[k + 1] == '\\')) ++k;
                text[at++] = spelling[k];
            }
            text[at] = 0;
            Array<Token>* lexed = &pp->session->lex_tokens;
            lexed->clear();
            lex_file(lexed, Str{text, at});
            for (u32 k = 0; k + 1 < lexed->count; ++k) {
                const Token& raw = lexed->data[k];
                PpToken made = {};
                made.loc = loc + raw.offset;
                made.length = raw.length;
                made.kind = raw.kind;
                made.flags = static_cast<u16>(raw.flags & ~kTokStartOfLine);
                if (raw.kind == Tok::Identifier) {
                    made.ident = strtab_intern(&pp->session->idents, Str{text + raw.offset, raw.length}).value;
                }
                tokens.push(made);
            }
        }
    } else {
        for (u32 depth = 0;;) {
            pp_lex(pp, &t, true);
            if (t.kind == Tok::Eof || t.kind == Tok::Eod || t.kind == Tok::ArgEnd) {
                ok = false;
                break;
            }
            if (t.kind == Tok::LParen) {
                ++depth;
            } else if (t.kind == Tok::RParen) {
                if (depth == 0) break;
                --depth;
            }
            tokens.push(t);
        }
    }
    if (!ok) {
        pp_error(pp, name.loc, string_form ? "_Pragma takes a parenthesized string literal" : "unterminated __pragma");
        temp_end(temp);
        return kExpanded;
    }

    int how = run_own_pragma(pp, tokens.data, tokens.count, current_file(pp)->tu_file, 0);
    if (how != kPragmaDone) {
        // __pragma's tokens were expanded as they were read; _Pragma's follow the #pragma rule.
        bool expand_rest = string_form && how == kPragmaPass;
        u32 mark = pp->exp.count;
        pp->exp.push(marker_token(Tok::PragmaBegin, name.loc));
        for (u32 k = 0; k < tokens.count; ++k) {
            PpToken token = tokens.data[k];
            token.flags &= static_cast<u16>(~(kPpFileLoc | kTokStartOfLine));
            if (token.kind == Tok::Identifier && (k == 0 || !expand_rest)) token.flags |= kPpNoExpand;
            pp->exp.push(token);
        }
        pp->exp.push(marker_token(Tok::PragmaEnd, name.loc));
        PpContext* c = push_context(pp);
        c->kind = kPpCtxBuffer;
        c->cur = pp->exp.data + mark;
        c->end = pp->exp.data + pp->exp.count;
        c->exp_mark = mark;
    }
    temp_end(temp);
    return kExpanded;
}

// ---- #embed ----------------------------------------------------------------------------------

// The resource #embed or __has_embed names: an absolute path; or, for a quoted name, the file
// beside the current one; then the embed directories in order. 0 if there is none.
u32 find_embed(Pp* pp, Str name, bool angled) {
    FileTree* tree = &pp->session->tree;
    u32 node = 0;
    if (path_is_absolute(tree, name)) {
        node = file_tree_lookup(tree, pp->cwd_node, name);
    } else {
        if (!angled) node = file_tree_lookup(tree, pp->tu_files.data[current_file(pp)->tu_file].dir_node, name);
        for (u32 i = 0; !is_file_node(tree, node) && i < pp->embed_dirs.count; ++i) {
            if (pp->embed_dirs.data[i] != 0) node = file_tree_lookup(tree, pp->embed_dirs.data[i], name);
        }
    }
    if (!is_file_node(tree, node)) return 0;
    tree->nodes.data[node].flags |= kFsFound;
    return node;
}

// The bytes of the resource at `node`: a session file's text if it has one, else the file read
// into `arena`. False if it cannot be read.
bool embed_bytes(Pp* pp, Arena* arena, u32 node, Str* out) {
    PpSession* session = pp->session;
    u32 file = session->tree.nodes.data[node].file;
    if (file != 0) {
        *out = session->files.data[file].text;
        return true;
    }
    Str path = file_tree_path(&session->tree, arena, node);
    return os_file_read(arena, path, out);
}

// What follows the resource's name: limit(n), prefix(...), suffix(...), if_empty(...) and
// clang::offset(n). The token lists are ranges of the array they were read into.
struct EmbedParams {
    u64 limit;
    u64 offset;
    u32 prefix_begin, prefix_end;
    u32 suffix_begin, suffix_end;
    u32 empty_begin, empty_end;
    bool has_limit;
    bool unsupported;  // a parameter we do not know: #embed fails, __has_embed answers 0
    bool bad;          // malformed: an error was given
};
UC_ASSERT_PLAIN_DATA(EmbedParams);

enum : u8 { kEmbedUnknown, kEmbedLimit, kEmbedPrefix, kEmbedSuffix, kEmbedIfEmpty, kEmbedOffset };

// Which parameter `name` (or `vendor::name`) is; the standard's names may be written __name__.
u8 embed_param_kind(Pp* pp, u32 vendor, u32 name) {
    auto plain = [&](u32 ident) {
        Str s = strtab_get(&pp->session->idents, StrId{ident});
        if (s.len > 4 && s.data[0] == '_' && s.data[1] == '_' && s.data[s.len - 1] == '_' && s.data[s.len - 2] == '_') s = {s.data + 2, s.len - 4};
        return s;
    };
    Str n = plain(name);
    if (vendor != 0) {
        if (str_eq(plain(vendor), str_lit("clang")) && str_eq(n, str_lit("offset"))) return kEmbedOffset;
        return kEmbedUnknown;
    }
    if (str_eq(n, str_lit("limit"))) return kEmbedLimit;
    if (str_eq(n, str_lit("prefix"))) return kEmbedPrefix;
    if (str_eq(n, str_lit("suffix"))) return kEmbedSuffix;
    if (str_eq(n, str_lit("if_empty"))) return kEmbedIfEmpty;
    return kEmbedUnknown;
}

inline bool ends_line(Tok kind) { return kind == Tok::Eod || kind == Tok::Eof || kind == Tok::ArgEnd; }

// Evaluates limit's or offset's argument, `tokens[begin, end)`, as an #if expression would be.
bool embed_count_value(Pp* pp, Array<PpToken>* tokens, u32 begin, u32 end, u32 loc, u64* out) {
    for (u32 i = begin; i < end; ++i) {
        if (tokens->data[i].kind == Tok::Identifier && tokens->data[i].ident == kPpName_defined) {
            pp_error(pp, tokens->data[i].loc, "'defined' is not allowed in an #embed parameter");
            return false;
        }
    }
    u32 mark = pp->exp.count;
    for (u32 i = begin; i < end; ++i) pp->exp.push(tokens->data[i]);
    pp->exp.push(marker_token(Tok::Eod, loc));
    PpContext* c = push_context(pp);
    c->kind = kPpCtxBuffer;
    c->cur = pp->exp.data + mark;
    c->end = pp->exp.data + pp->exp.count;
    c->exp_mark = mark;
    u32 depth = pp->context_count;
    bool negative = false;
    bool ok = pp_eval_integer(pp, out, &negative);
    while (pp->context_count >= depth) pop_context(pp);
    if (ok && negative) {
        pp_error(pp, loc, "the value of an #embed parameter must not be negative");
        ok = false;
    }
    return ok;
}

// Reads the parameters after the resource's name, up to the end of the directive's line (or,
// with `query`, the ')' that closes __has_embed). Balanced tokens go into `tokens`.
void read_embed_params(Pp* pp, u32 loc, bool query, Array<PpToken>* tokens, EmbedParams* out) {
    *out = {};
    u32 seen = 0;  // 1 << kind of each parameter given
    PpToken t = {};
    pp_lex(pp, &t, true);
    for (;;) {
        if (ends_line(t.kind)) {
            if (query) {
                pp_error(pp, loc, "expected ')' after __has_embed's operand");
                out->bad = true;
            }
            return;
        }
        if (query && t.kind == Tok::RParen) return;
        if (t.kind != Tok::Identifier) {
            pp_error(pp, t.loc, "expected the name of an #embed parameter");
            out->bad = true;
            break;
        }
        u32 vendor = 0;
        u32 name = t.ident;
        u32 name_loc = t.loc;
        pp_lex(pp, &t, true);
        if (t.kind == Tok::ColonColon) {
            u32 colons = t.loc;
            pp_lex(pp, &t, true);
            if (t.kind != Tok::Identifier) {
                pp_error(pp, colons, "expected the name of an #embed parameter after '::'");
                out->bad = true;
                break;
            }
            vendor = name;
            name = t.ident;
            pp_lex(pp, &t, true);
        }
        u8 kind = embed_param_kind(pp, vendor, name);
        if (kind == kEmbedUnknown) out->unsupported = true;
        u32 begin = tokens->count;
        bool has_args = t.kind == Tok::LParen;
        if (has_args) {
            // The tokens up to the matching ')', with (), [] and {} balanced.
            Tok open[64] = {};
            u32 depth = 0;
            for (;;) {
                pp_lex(pp, &t, true);
                if (ends_line(t.kind)) {
                    pp_error(pp, name_loc, "expected ')' to end the #embed parameter's tokens");
                    out->bad = true;
                    return;
                }
                if (depth == 0 && t.kind == Tok::RParen) break;
                if (t.kind == Tok::LParen || t.kind == Tok::LSquare || t.kind == Tok::LBrace) {
                    if (depth == 64) {
                        pp_error(pp, t.loc, "#embed parameter nested too deeply");
                        out->bad = true;
                        return;
                    }
                    open[depth++] = t.kind == Tok::LParen ? Tok::RParen : t.kind == Tok::LSquare ? Tok::RSquare : Tok::RBrace;
                } else if (t.kind == Tok::RParen || t.kind == Tok::RSquare || t.kind == Tok::RBrace) {
                    if (depth == 0 || open[depth - 1] != t.kind) {
                        pp_error(pp, t.loc, "unbalanced brackets in an #embed parameter");
                        out->bad = true;
                        break;
                    }
                    --depth;
                }
                PpToken copy = t;
                copy.flags &= static_cast<u16>(~(kPpFileLoc | kTokStartOfLine));
                tokens->push(copy);
            }
            if (out->bad) break;
            pp_lex(pp, &t, true);
        }
        u32 end = tokens->count;
        if (kind == kEmbedUnknown) continue;
        if (!has_args) {
            pp_error(pp, name_loc, "expected '(' after the #embed parameter's name");
            out->bad = true;
            break;
        }
        // (Given twice: an error, but the directive is still carried out, with the later value.)
        if (seen & (1u << kind)) pp_error(pp, name_loc, "an #embed parameter is given twice");
        seen |= 1u << kind;
        switch (kind) {
            case kEmbedLimit:
            case kEmbedOffset: {
                u64 value = 0;
                if (!embed_count_value(pp, tokens, begin, end, name_loc, &value)) {
                    out->bad = true;
                } else if (kind == kEmbedLimit) {
                    out->limit = value;
                    out->has_limit = true;
                } else {
                    out->offset = value;
                }
                break;
            }
            case kEmbedPrefix: out->prefix_begin = begin; out->prefix_end = end; break;
            case kEmbedSuffix: out->suffix_begin = begin; out->suffix_end = end; break;
            default: out->empty_begin = begin; out->empty_end = end; break;
        }
    }
    // After an error: the rest of the line, or of the query, is skipped.
    for (u32 depth = 0; !ends_line(t.kind);) {
        if (query && t.kind == Tok::RParen && depth == 0) return;
        if (t.kind == Tok::LParen) ++depth;
        if (t.kind == Tok::RParen && depth != 0) --depth;
        pp_lex(pp, &t, true);
    }
}

// How many of the resource's `size` bytes the parameters take, and from where.
inline u64 embed_count(const EmbedParams& params, u64 size, u64* from) {
    *from = params.offset < size ? params.offset : size;
    u64 count = size - *from;
    return params.has_limit && params.limit < count ? params.limit : count;
}

// #embed <name> params: the resource's bytes as a list of integer literals separated by
// commas, with the prefix before and the suffix after; if_empty's tokens if there are none.
void do_embed(Pp* pp, PpContext* c, const Directive& d) {
    u32 loc = c->loc_base + c->file->tokens[d.hash_tok].loc;
    c->tok = d.body_tok;
    c->line_limit = d.end_tok;
    set_stop(c);
    Temp temp = temp_begin(&pp->work);
    Str name = {};
    bool angled = false;
    bool ok = pp_read_header_name(pp, &name, &angled) && name.len != 0;
    Array<PpToken> tokens = {};
    tokens.init(&pp->work, 16);
    EmbedParams params = {};
    if (ok) read_embed_params(pp, loc, false, &tokens, &params);
    end_directive_line(pp, c, d);
    if (!ok) {
        pp_error(pp, loc, "expected \"FILENAME\" or <FILENAME>");
    } else if (params.unsupported) {
        pp_error(pp, loc, "unknown #embed parameter");
    } else if (!params.bad) {
        u32 node = find_embed(pp, name, angled);
        Str bytes = {};
        if (node == 0) {
            pp_error(pp, loc, "file not found", name);
        } else if (!embed_bytes(pp, &pp->work, node, &bytes)) {
            pp_error(pp, loc, "cannot read file", name);
        } else {
            u64 from = 0;
            u64 count = embed_count(params, bytes.len, &from);
            u32 mark = pp->exp.count;
            auto copy_range = [&](u32 begin, u32 end) {
                for (u32 i = begin; i < end; ++i) pp->exp.push(tokens.data[i]);
            };
            if (count == 0) {
                copy_range(params.empty_begin, params.empty_end);
            } else {
                copy_range(params.prefix_begin, params.prefix_end);
                // One spelling per byte value, made the first time it is needed.
                PpToken numbers[256] = {};
                PpToken comma = make_token(pp, Tok::Comma, ",", 1, 0);
                for (u64 i = 0; i < count; ++i) {
                    u8 byte = static_cast<u8>(bytes.data[from + i]);
                    if (numbers[byte].length == 0) numbers[byte] = make_number(pp, byte, kTokLeadingSpace);
                    if (i != 0) pp->exp.push(comma);
                    pp->exp.push(numbers[byte]);
                }
                copy_range(params.suffix_begin, params.suffix_end);
            }
            if (pp->exp.count != mark) {
                PpContext* buffer = push_context(pp);
                buffer->kind = kPpCtxBuffer;
                buffer->cur = pp->exp.data + mark;
                buffer->end = pp->exp.data + pp->exp.count;
                buffer->exp_mark = mark;
            }
        }
    }
    temp_end(temp);
}

// __has_embed(<name> params): 0 if the resource is not found or a parameter is not one we
// know, 2 if it is empty after the parameters, else 1.
i64 has_embed(Pp* pp, u32 loc) {
    Temp temp = temp_begin(&pp->work);
    i64 value = 0;
    Str name = {};
    bool angled = false;
    if (!pp_read_header_name(pp, &name, &angled) || name.len == 0) {
        pp_error(pp, loc, "expected \"FILENAME\" or <FILENAME>");
        PpToken t = {};
        do {
            pp_lex(pp, &t, false);
        } while (t.kind != Tok::RParen && !ends_line(t.kind));
    } else {
        Array<PpToken> tokens = {};
        tokens.init(&pp->work, 16);
        EmbedParams params = {};
        read_embed_params(pp, loc, true, &tokens, &params);
        u32 node = params.unsupported || params.bad ? 0 : find_embed(pp, name, angled);
        Str bytes = {};
        if (node != 0 && embed_bytes(pp, &pp->work, node, &bytes)) {
            u64 from = 0;
            value = embed_count(params, bytes.len, &from) == 0 ? 2 : 1;
        }
    }
    temp_end(temp);
    return value;
}

// ---- built-in macros -------------------------------------------------------------------------

u32 include_level(const Pp* pp) {
    u32 files = 0;
    for (u32 i = 0; i < pp->context_count; ++i) {
        if (pp->contexts[i].kind == kPpCtxFile && pp->contexts[i].tu_file != 0) ++files;
    }
    return files != 0 ? files - 1 : 0;
}

// __has_feature(x) and its relatives: reads "( name )" and answers from the tables.
int expand_feature_query(Pp* pp, const PpToken& name, u32 builtin, PpToken* out) {
    if (!next_is_lparen(pp)) {
        pp_error(pp, name.loc, "missing '(' after a feature-test built-in");
        return kNotExpanded;
    }
    PpToken t = {};
    pp_lex(pp, &t, false);  // the '('
    i64 value = 0;
    if (builtin == kPpName_has_embed) {
        value = has_embed(pp, name.loc);
    } else if (builtin == kPpName_has_include || builtin == kPpName_has_include_next) {
        if (pp->in_condition == 0) pp_error(pp, name.loc, "'__has_include' must be used within a preprocessor directive");
        Str header = {};
        bool angled = false;
        if (pp_read_header_name(pp, &header, &angled)) {
            value = pp_include_exists(pp, header, angled, builtin == kPpName_has_include_next) ? 1 : 0;
        } else {
            pp_error(pp, name.loc, "expected \"FILENAME\" or <FILENAME>");
        }
        do {
            pp_lex(pp, &t, false);
        } while (t.kind != Tok::RParen && t.kind != Tok::Eof && t.kind != Tok::Eod && t.kind != Tok::ArgEnd);
    } else {
        // The name asked about: an identifier, scope::identifier, or a string for __has_warning.
        char text[256];
        u32 length = 0;
        for (u32 depth = 0;;) {
            pp_lex(pp, &t, false);
            if (t.kind == Tok::Eof || t.kind == Tok::Eod || t.kind == Tok::ArgEnd) break;
            if (t.kind == Tok::LParen) {
                ++depth;
            } else if (t.kind == Tok::RParen) {
                if (depth == 0) break;
                --depth;
            }
            if (length + t.length <= sizeof(text)) length += write_spelling(pp, t, text + length);
        }
        Str asked = {text, length};
        if (builtin == kPpName_has_warning && (length == 0 || text[0] != '"')) pp_error(pp, name.loc, "'__has_warning' takes a string, \"-Wname\"");
        if (builtin != kPpName_has_warning && builtin != kPpName_is_identifier && length != 0 && text[0] == '"') pp_error(pp, name.loc, "a feature-test built-in takes a name, not a string");
        // (Exceptions and RTTI are as this compile has them, which its macros say: clang's answer to these two
        // is its flags'.)
        const bool of_flags = (builtin == kPpName_has_feature || builtin == kPpName_has_extension) &&
                              !pp->options.lang_c && (str_eq(asked, str_lit("cxx_exceptions")) || str_eq(asked, str_lit("cxx_rtti")));
        if (of_flags) {
            const Str macro = str_eq(asked, str_lit("cxx_rtti")) ? str_lit("__cpp_rtti") : str_lit("__cpp_exceptions");
            value = pp_is_macro(pp, strtab_intern(&pp->session->idents, macro).value) ? 1 : 0;
        } else if (!pp_feature_lookup(builtin, asked, pp->options.lang_c, &value)) {
            PpUnknownQuery unknown = {builtin, push_str(&pp->misc, asked)};
            pp->unknown_queries.push(unknown);
        }
    }
    // An answer that is a date (201907 for an attribute) is a long, as clang writes it.
    char digits[24];
    u32 length = format_u64(digits, static_cast<u64>(value));
    if (value > 1) digits[length++] = 'L';
    *out = make_token(pp, Tok::Number, digits, length, static_cast<u16>(name.flags & (kTokLeadingSpace | kTokStartOfLine)));
    return kProduced;
}

int expand_builtin(Pp* pp, const PpToken& name, u32 builtin, PpToken* out) {
    u16 flags = static_cast<u16>(name.flags & (kTokLeadingSpace | kTokStartOfLine));
    // Where the token counts as being: where it stands if it is written in a file, else where
    // the outermost macro call around it ends.
    u32 loc = (name.flags & kPpFileLoc) ? name.loc : pp->expansion_end;
    switch (builtin) {
        case kPpName_line_: {
            Str file = {};
            u32 line = 0;
            pp_presumed(pp, loc, &file, &line);
            *out = make_number(pp, line, flags);
            return kProduced;
        }
        case kPpName_file_:
        case kPpName_base_file_:
        case kPpName_file_name_: {
            Str file = str_lit("");
            u32 line = 0;
            if (builtin == kPpName_base_file_) {
                // The name the outermost file goes by where it includes the rest: the main
                // file's, or the predefines' while a forced include is being read.
                const PpContext& main = pp->contexts[0];
                bool forced = pp->context_count > 1 && pp->contexts[1].kind == kPpCtxFile && pp->contexts[1].tu_file == 0;
                if (forced) {
                    file = pp->tu_files.data[0].name;
                } else {
                    pp_presumed(pp, main.loc_base + main.file->tokens[main.tok != 0 ? main.tok - 1 : 0].loc, &file, &line);
                }
            } else {
                pp_presumed(pp, loc, &file, &line);
            }
            if (builtin == kPpName_file_name_) {
                u64 cut = file.len;
                while (cut != 0 && !is_any_separator(file.data[cut - 1])) --cut;
                file = {file.data + cut, file.len - cut};
            }
            *out = make_string(pp, file, flags);
            return kProduced;
        }
        case kPpName_date_:
            ++pp->date_time_expanded;
            *out = make_string(pp, pp->options.date.len ? pp->options.date : str_lit("??? ?? ????"), flags);
            return kProduced;
        case kPpName_time_:
            ++pp->date_time_expanded;
            *out = make_string(pp, pp->options.time.len ? pp->options.time : str_lit("??:??:??"), flags);
            return kProduced;
        case kPpName_timestamp_:
            *out = make_string(pp, str_lit("??? ??? ?? ??:??:?? ????"), flags);
            return kProduced;
        case kPpName_counter_:
            *out = make_number(pp, pp->counter++, flags);
            return kProduced;
        case kPpName_include_level_:
            *out = make_number(pp, include_level(pp), flags);
            return kProduced;
        case kPpName_Pragma_:
            return expand_pragma_operator(pp, name, true);
        case kPpName_pragma_:
            return expand_pragma_operator(pp, name, false);
        default:
            return expand_feature_query(pp, name, builtin, out);
    }
}

// ---- macro expansion -------------------------------------------------------------------------

// Expands the macro named by `name`. kNotExpanded: it is a function-like macro not followed by
// '(' and `name` is an ordinary identifier here. kProduced: `*out` is the result.
int expand_macro(Pp* pp, const PpToken& name, u32 macro_id, PpToken* out) {
    PpMacro* macro = &pp->macros.data[macro_id];
    if (top_context(pp)->kind == kPpCtxFile) pp->call_loc = name.loc;
    if (macro->builtin != 0) return expand_builtin(pp, name, macro->builtin, out);

    const PpFile* file = macro->file != 0 ? &pp->session->files.data[macro->file] : &pp->predefines;
    const Directive& d = file->directives[macro->directive];
    const PpToken* body = file->tokens + d.body_tok;
    u32 body_count = d.end_tok - d.body_tok;
    u32 loc_base = macro->loc_base;

    if (!(d.flags & kDirFunctionLike)) {
        ++pp->stats.macros_expanded;
        if (name.flags & kPpFileLoc) pp->expansion_end = name.loc;
        if (body_count == 0) {
            pp->pending_flags |= name.flags & kTokLeadingSpace;
            return kExpanded;
        }
        if (!(d.flags & kDirHasPaste)) {
            // The body is read straight from the file's table.
            PpContext* c = push_context(pp);
            c->kind = kPpCtxBody;
            c->cur = body;
            c->end = body + body_count;
            c->loc_add = loc_base;
            c->macro = macro_id;
            c->at_first = 1;
            c->first_flags = name.flags & kTokLeadingSpace;
            macro->disabled = 1;
            return kExpanded;
        }
        u32 mark = pp->exp.count;
        PpToken* copy = pp->exp.push_n(body_count);
        for (u32 i = 0; i < body_count; ++i) {
            copy[i] = body[i];
            copy[i].loc += loc_base;
            copy[i].flags &= static_cast<u16>(~(kPpFileLoc | kTokStartOfLine));
        }
        paste_pass(pp, mark, name);
        return push_expansion(pp, mark, macro_id, name);
    }

    if (!next_is_lparen(pp)) return kNotExpanded;
    ++pp->stats.macros_expanded;
    Temp temp = temp_begin(&pp->work);
    MacroArgs args = {};
    PpToken rparen = {};
    int result = kExpanded;
    ++pp->collecting_args;
    const bool collected = collect_args(pp, name, d, &args, &rparen);
    --pp->collecting_args;
    if (collected) {
        // Expand the arguments that need it first, in the order the body uses them, so that
        // nothing below lexes while the expansion is being written.
        for (u32 i = 0; i < body_count; ++i) {
            if (body[i].kind != Tok::MacroParam) continue;
            bool operand = (i != 0 && (body[i - 1].kind == Tok::PasteOp || body[i - 1].kind == Tok::Hash ||
                                       body[i - 1].kind == Tok::HashAt)) ||
                           (i + 1 != body_count && body[i + 1].kind == Tok::PasteOp);
            if (!operand) pre_expand(pp, &args, body[i].ident);
        }
        if (d.flags & kDirHasVaOpt) pre_expand(pp, &args, d.param_count - 1u);

        u32 mark = pp->exp.count;
        Substitution s = {};
        s.pp = pp;
        s.body = body;
        s.loc_add = loc_base;
        s.d = &d;
        s.args = &args;
        s.mark = mark;
        substitute(&s, 0, body_count);
        paste_pass(pp, mark, name);
        if (rparen.flags & kPpFileLoc) pp->expansion_end = rparen.loc;
        result = push_expansion(pp, mark, macro_id, name);
    }
    temp_end(temp);
    return result;
}

// ---- directives ------------------------------------------------------------------------------

// Whether "#define"ing `d` in `c` over `old` changes nothing: the same parameters and the same body, token for token
// with white space in the same places.
bool same_definition(const Pp* pp, const PpMacro& old, const PpContext* c, const Directive& d) {
    if (old.builtin != 0) return false;
    const PpFile* file = old.file != 0 ? &pp->session->files.data[old.file] : &pp->predefines;
    const Directive& o = file->directives[old.directive];
    // (From the name on, so that the parameters' names are compared too: "#" and "define" are before it.)
    if (o.param_count != d.param_count || o.flags != d.flags || o.end_tok - o.hash_tok != d.end_tok - d.hash_tok) return false;
    for (u32 i = 3; i < d.end_tok - d.hash_tok; ++i) {
        const PpToken& a = file->tokens[o.hash_tok + i];
        const PpToken& b = c->file->tokens[d.hash_tok + i];
        if (a.kind != b.kind || a.length != b.length) return false;
        // (The space before the body does not count.)
        if (d.hash_tok + i != d.body_tok && ((a.flags & kTokLeadingSpace) != (b.flags & kTokLeadingSpace))) return false;
        if (a.kind == Tok::MacroParam ? a.ident != b.ident : std::memcmp(file->text.data + a.loc, c->file->text.data + b.loc, a.length) != 0) return false;
    }
    return true;
}

// "__VA_OPT__(...)" in a variadic macro's body, as it is defined: its "(" and ")" are there, it is not
// nested, "##" is not first or last in it, and "#" in it is followed by a parameter.
void check_va_opt(Pp* pp, PpContext* c, const Directive& d, u32 loc) {
    const PpToken* tokens = c->file->tokens;
    for (u32 i = d.body_tok; i < d.end_tok; ++i) {
        if (tokens[i].kind != Tok::VaOpt) continue;
        if (i + 1 >= d.end_tok || tokens[i + 1].kind != Tok::LParen) {
            pp_error(pp, loc, "missing '(' following __VA_OPT__");
            return;
        }
        u32 depth = 1;
        u32 j = i + 2;
        for (; j < d.end_tok && depth != 0; ++j) {
            Tok k = tokens[j].kind;
            if (k == Tok::VaOpt) {
                pp_error(pp, loc, "__VA_OPT__ cannot be nested within its own replacement list");
                return;
            }
            if (k == Tok::LParen) ++depth;
            if (k == Tok::RParen) --depth;
            if (depth == 0) break;
            if (k == Tok::Hash && (j + 1 >= d.end_tok || tokens[j + 1].kind != Tok::MacroParam)) {
                pp_error(pp, loc, "'#' is not followed by a macro parameter");
                return;
            }
        }
        if (depth != 0) {
            pp_error(pp, loc, "missing ')' after __VA_OPT__");
            return;
        }
        // (`j` is the ")": the tokens between are i + 2 up to it.)
        if (j > i + 2 && tokens[i + 2].kind == Tok::PasteOp) {
            pp_error(pp, loc, "'##' cannot appear at start of __VA_OPT__ argument");
            return;
        }
        if (j > i + 2 && tokens[j - 1].kind == Tok::PasteOp) {
            pp_error(pp, loc, "'##' cannot appear at end of __VA_OPT__ argument");
            return;
        }
    }
}

void define_macro(Pp* pp, PpContext* c, u32 directive_index) {
    const Directive& d = c->file->directives[directive_index];
    u32 loc = c->loc_base + c->file->tokens[d.hash_tok].loc;
    if (d.flags & kDirBad) {
        pp_error(pp, loc, "malformed #define");
        return;
    }
    if (d.name == kPpName_defined) {
        pp_error(pp, loc, "'defined' cannot be used as a macro name");
        return;
    }
    if (d.flags & kDirHasVaOpt) check_va_opt(pp, c, d, loc);
    // ("#@" with no parameter after it, in a macro of parameters.)
    for (u32 i = d.body_tok; d.param_count != 0 && i < d.end_tok; ++i) {
        if (c->file->tokens[i].kind == Tok::HashAt && (i + 1 >= d.end_tok || c->file->tokens[i + 1].kind != Tok::MacroParam)) {
            pp_error(pp, loc, "'#@' is not followed by a macro parameter");
            return;
        }
    }
    PpMacro macro = {};
    macro.file = pp->tu_files.data[c->tu_file].file;
    macro.directive = directive_index;
    macro.loc_base = c->loc_base;
    const u32 before = macro_index(pp, d.name);
    if (before != 0 && (pp->options.warnings & kPpWarnMacroRedefined) && !same_definition(pp, pp->macros.data[before], c, d)) {
        // (The name is the third token of a "#define". One of the command line's has no place to show.)
        const PpToken& name = c->file->tokens[d.hash_tok + 2];
        const PpMacro& old = pp->macros.data[before];
        const PpFile& old_file = pp->session->files.data[old.file];
        const u32 note = old.builtin != 0 || old.file == 0 ? 0 : old.loc_base + old_file.tokens[old_file.directives[old.directive].hash_tok + 2].loc;
        pp_warn(pp, c->loc_base + name.loc, name.length, kPpWarnMacroRedefined, "'", strtab_get(&pp->session->idents, StrId{d.name}), "' macro redefined", note);
    }
    set_macro(pp, d.name, pp->macros.push(macro));
}

bool eval_line(Pp* pp, PpContext* c, const Directive& d) {
    c->tok = d.body_tok;
    c->line_limit = d.end_tok;
    set_stop(c);
    pp->condition_loc = c->loc_base + c->file->tokens[d.hash_tok].loc;
    bool value = pp_eval_condition(pp);
    end_directive_line(pp, c, d);
    return value;
}

// The "#if" that the group of directive `index` belongs to: clang says an unterminated conditional there, not at its "#else".
static const Directive& opening_if(const PpContext* c, u32 index) {
    u32 inside = 0;
    for (u32 i = index + 1; i-- > 0;) {
        const Dir kind = c->file->directives[i].kind;
        if (kind == Dir::Endif && i != index) ++inside;
        if (kind != Dir::If && kind != Dir::Ifdef && kind != Dir::Ifndef) continue;
        if (inside == 0) return c->file->directives[i];
        --inside;
    }
    return c->file->directives[index];
}

void unterminated(Pp* pp, PpContext* c, u32 directive_index) {
    const Directive& d = opening_if(c, directive_index);
    pp_error(pp, c->loc_base + c->file->tokens[d.hash_tok].loc, "unterminated conditional directive");
    c->dir = c->file->directive_count;
    c->tok = c->file->token_count - 1;
    set_stop(c);
}

// A group that is taken but never closed: said once, and the rest of the file is read.
void check_closed(Pp* pp, PpContext* c, const Directive& d) {
    if (d.next_branch == 0 && d.kind != Dir::Endif && !(d.flags & kDirBad)) {
        pp_error(pp, c->loc_base + c->file->tokens[opening_if(c, static_cast<u32>(&d - &c->file->directives[0])).hash_tok].loc, "unterminated conditional directive");
    }
}

// -Wcomment: passes the comment warnings of the file up to `offset`, saying them where `read`: a group that is skipped
// has none.
void pass_comments(Pp* pp, PpContext* c, u32 offset, bool read) {
    const PpFile* file = c->file;
    while (c->comment_next < file->comment_warning_count) {
        const u32 mark = file->comment_warnings[c->comment_next];
        const u32 at = mark & ~kCommentMarks;
        if (at >= offset) return;
        ++c->comment_next;
        if (mark & kCommentOpen) pp_error(pp, c->loc_base + at, "unterminated /* comment");
        else if (mark & kCommentConflict) {
            if (read) pp_error(pp, c->loc_base + at, "version control conflict marker in file");
        }
        else if (mark & kCommentNoQuote) {
            if (read) pp_warn(pp, c->loc_base + at, 1, kPpWarnInvalidToken, file->text.data[at] == '"' ? "missing terminating '\"' character" : "missing terminating '\'' character", Str{}, "", 0);
        } else if (mark & kCommentSpaceAfterBackslash) {
            if (read) pp_warn(pp, c->loc_base + at, 1, kPpWarnBackslashSpace, "backslash and newline separated by space", Str{}, "", 0);
        }
        else if (read) pp_warn(pp, c->loc_base + at, 1, kPpWarnComment, (mark & kCommentGoesOn) ? "this '//' comment goes on to the next line" : "'/*' is written inside this comment", Str{}, "", 0);
    }
}

// The group that the conditional directive `index` opens is not taken: go to the next branch
// that is.
// -Wextra-tokens: what stands after "#else" or "#endif" on its line.
void check_extra_tokens(Pp* pp, const PpContext* c, const Directive& d) {
    if (d.flags & kDirAfterElse) pp_error(pp, c->loc_base + c->file->tokens[d.hash_tok].loc, "#elif or #else after #else");
    if ((d.kind != Dir::Else && d.kind != Dir::Endif) || d.body_tok == d.end_tok) return;
    const PpToken& extra = c->file->tokens[d.body_tok];
    pp_warn(pp, c->loc_base + extra.loc, extra.length, kPpWarnExtraTokens, d.kind == Dir::Else ? "extra tokens at end of #else directive" : "extra tokens at end of #endif directive", Str{}, "", 0);
}

// "#ifdef A B": -Wextra-tokens, of a directive that takes a name and no more.
void check_after_name(Pp* pp, const PpContext* c, const Directive& d, const char* message) {
    if ((d.flags & kDirBad) || d.body_tok + 1 >= d.end_tok) return;
    const PpToken& extra = c->file->tokens[d.body_tok + 1];
    pp_warn(pp, c->loc_base + extra.loc, extra.length, kPpWarnExtraTokens, message, Str{}, "", 0);
}

void skip_group(Pp* pp, PpContext* c, u32 index) {
    const Directive* directives = c->file->directives;
    for (;;) {
        u32 next = directives[index].next_branch;
        if (next == 0) {
            unterminated(pp, c, index);
            return;
        }
        const Directive& d = directives[next];
        for (u32 i = index + 1; (directives[index].flags & kDirHoldsAfterElse) && i < next; ++i) {
            if (directives[i].flags & kDirAfterElse) pp_error(pp, c->loc_base + c->file->tokens[directives[i].hash_tok].loc, "#elif or #else after #else");
        }
        check_extra_tokens(pp, c, d);
        c->dir = next + 1;
        c->tok = d.end_tok;
        set_stop(c);
        if (c->file->comment_warning_count != 0) pass_comments(pp, c, c->file->tokens[d.hash_tok].loc, false);
        bool taken = true;
        if (d.kind == Dir::Elif) {
            taken = eval_line(pp, c, d);
        } else if (d.kind == Dir::Elifdef || d.kind == Dir::Elifndef) {
            if (d.flags & kDirBad) pp_error(pp, c->loc_base + c->file->tokens[d.hash_tok].loc, "macro name missing");
            taken = pp_is_macro(pp, d.name) == (d.kind == Dir::Elifdef);
        }
        if (taken) {
            check_closed(pp, c, d);
            return;
        }
        index = next;
    }
}

// An #elif or #else reached while reading a taken group: the rest of the conditional is skipped.
void skip_to_endif(Pp* pp, PpContext* c, u32 index) {
    const Directive* directives = c->file->directives;
    while (directives[index].kind != Dir::Endif) {
        u32 next = directives[index].next_branch;
        if (next == 0) {
            unterminated(pp, c, index);
            return;
        }
        check_extra_tokens(pp, c, directives[next]);
        index = next;
    }
    c->dir = index + 1;
    c->tok = directives[index].end_tok;
    set_stop(c);
    if (c->file->comment_warning_count != 0) pass_comments(pp, c, c->file->tokens[directives[index].hash_tok].loc, false);
}

void do_include(Pp* pp, PpContext* c, const Directive& d) {
    u32 loc = c->loc_base + c->file->tokens[d.hash_tok].loc;
    c->tok = d.body_tok;
    c->line_limit = d.end_tok;
    set_stop(c);
    Str name = {};
    bool angled = false;
    bool ok = pp_read_header_name(pp, &name, &angled);
    if (ok && c->tok < d.end_tok) {
        const PpToken& extra = c->file->tokens[c->tok];
        if (d.kind != Dir::Import) pp_warn(pp, c->loc_base + extra.loc, extra.length, kPpWarnExtraTokens, "extra tokens at end of #include directive", Str{}, "", 0);
    }
    end_directive_line(pp, c, d);
    if (!ok || name.len == 0) {
        pp_error(pp, loc, "expected \"FILENAME\" or <FILENAME>");
        return;
    }
    Found found = {};
    u32 search_from = d.kind == Dir::IncludeNext ? c->search_from : 0;
    if (!find_include(pp, name, angled, search_from, &found)) {
        pp_error(pp, loc, "file not found", name);
        return;
    }
    u32 file_index = pp_session_file(pp->session, found.node);
    if (file_index == 0) {
        pp_error(pp, loc, "cannot read file", name);
        return;
    }
    u32 tu_file = tu_file_for(pp, file_index, found, name);
    if (pp->tu_files.data[tu_file].included_at == 0 && c->tu_file != 0) pp->tu_files.data[tu_file].included_at = loc;
    if (found.dir_index == 0 && pp->tu_files.data[c->tu_file].system) pp->tu_files.data[tu_file].system = 1;
    if (pp->tu_files.data[tu_file].once) {
        ++pp->stats.includes_skipped;
        return;
    }
    if (d.kind == Dir::Import) pp->tu_files.data[tu_file].once = 1;
    if (pp->include_depth >= Pp::kMaxIncludeDepth) {
        pp_error(pp, loc, "#include nested too deeply", name);
        return;
    }
    enter_file(pp, tu_file, found.dir_index);
}

// The value of the hexadecimal digit `c`, or 16 for any other character.
u32 hex_digit(char c) {
    if (c >= '0' && c <= '9') return static_cast<u32>(c - '0');
    if (c >= 'a' && c <= 'f') return static_cast<u32>(c - 'a') + 10;
    return c >= 'A' && c <= 'F' ? static_cast<u32>(c - 'A') + 10 : 16;
}

// The file name `text` that a #line directive gives, whose escape sequences are read as any string literal's
// are: "C:\\a.h" is C:\a.h. (Else "#line __LINE__ __FILE__" doubles each backslash every time it is read.)
Str line_file_name(Pp* pp, Str text) {
    if (std::memchr(text.data, '\\', text.len) == nullptr) return push_str(&pp->misc, text);
    char* out = push_array<char>(&pp->misc, text.len);
    u64 len = 0;
    for (u64 i = 0; i < text.len; ++i) {
        char c = text.data[i];
        if (c != '\\' || i + 1 == text.len) {
            out[len++] = c;
            continue;
        }
        c = text.data[++i];
        if (c >= '0' && c <= '7') {
            u32 value = 0;
            for (u32 digits = 0; digits < 3 && i < text.len && text.data[i] >= '0' && text.data[i] <= '7'; ++digits, ++i) value = value * 8 + static_cast<u32>(text.data[i] - '0');
            --i;
            out[len++] = static_cast<char>(value);
        } else if (c == 'x' && i + 1 < text.len && hex_digit(text.data[i + 1]) < 16) {
            u32 value = 0;
            while (i + 1 < text.len && hex_digit(text.data[i + 1]) < 16) value = value * 16 + hex_digit(text.data[++i]);
            out[len++] = static_cast<char>(value);
        } else if (c == 'x') {
            out[len++] = '\\';  // (no escape: a path written with single backslashes)
            out[len++] = c;
        } else {
            const char* const named = "a\ab\bf\fn\nr\rt\tv\v";
            for (const char* at = named; *at != 0; at += 2) {
                if (*at == c) {
                    c = at[1];
                    break;
                }
            }
            out[len++] = c;
        }
    }
    return Str{out, len};
}

// "#line N "file"" and "# N "file"": renumbers the lines that follow.
void do_line(Pp* pp, PpContext* c, const Directive& d) {
    c->tok = d.body_tok;
    c->line_limit = d.end_tok;
    set_stop(c);
    PpToken number = {};
    PpToken file = {};
    pp_lex(pp, &number, true);
    if (number.kind == Tok::Number) pp_lex(pp, &file, true);
    u64 line = 0;
    bool ok = number.kind == Tok::Number;
    if (ok) {
        const char* text = pp_loc_text(pp, number.loc);
        for (u32 i = 0; i < number.length; ++i) {
            if (text[i] == '\'' && i != 0 && i + 1 < number.length) continue;  // (C++14's digit separator)
            if (text[i] < '0' || text[i] > '9') {
                ok = false;
                break;
            }
            line = line * 10 + static_cast<u64>(text[i] - '0');
        }
    }
    Str name = string_content(pp, file, 0);
    // ('# 12 "file" 3', as a preprocessor writes it.)
    bool system = false;
    for (PpToken flag = file; !ends_line(flag.kind) && !system && number.kind == Tok::Number && file.kind == Tok::StringLiteral;) {
        pp_lex(pp, &flag, false);
        system = flag.kind == Tok::Number && flag.length == 1 && pp_loc_text(pp, flag.loc)[0] == '3';
    }
    end_directive_line(pp, c, d);
    if (!ok) {
        pp_error(pp, c->loc_base + c->file->tokens[d.hash_tok].loc, "#line directive requires a positive integer argument");
        return;
    }
    PpTuFile* f = &pp->tu_files.data[c->tu_file];
    u32 hash_offset = c->file->tokens[d.hash_tok].loc;
    PpFile* file_tables = c->tu_file != 0 ? &pp->session->files.data[f->file] : &pp->predefines;
    u32 real_next = pp_file_line(pp->session, file_tables, hash_offset) + 1;
    PpLineMark* mark = push_array<PpLineMark>(&pp->misc, 1);
    const PpLineMark* before = f->line;
    // (Where the last two jumps are of one length this one spans both, so a text of many markers, preprocessed or generated, is no list to walk.)
    const PpLineMark* over = before != nullptr ? before->jump : nullptr;
    const u32 at_over = over != nullptr ? over->count : 0;
    const u32 at_far = over != nullptr && over->jump != nullptr ? over->jump->count : 0;
    const bool both = over != nullptr && before->count - at_over == at_over - at_far;
    *mark = {c->loc_base + hash_offset, static_cast<i32>(static_cast<i64>(line) - real_next), before != nullptr ? before->name : Str{}, system,
             before, both ? over->jump : before, before != nullptr ? before->count + 1 : 1, 0};
    if (name.len != 0) mark->name = line_file_name(pp, name);
    f->line = mark;
}

// Runs the directive at the file level's cursor. Returns true if it put a token in `*out`.
bool run_directive(Pp* pp, PpContext* c, PpToken* out) {
    u32 index = c->dir;
    const Directive& d = c->file->directives[index];
    ++pp->stats.directives;
    // By default the directive's line is skipped.
    c->dir = index + 1;
    c->tok = d.end_tok;
    set_stop(c);
    u32 loc = c->loc_base + c->file->tokens[d.hash_tok].loc;
    if (c->file->comment_warning_count != 0) pass_comments(pp, c, c->file->tokens[d.hash_tok].loc, true);

    switch (d.kind) {
        case Dir::Define:
            define_macro(pp, c, index);
            return false;
        case Dir::Undef:
            if (d.flags & kDirBad) pp_error(pp, loc, "macro name missing");
            else if (d.name == kPpName_defined) pp_error(pp, loc, "'defined' cannot be used as a macro name");
            else if (d.name < pp->macro_of.count) pp->macro_of.data[d.name] = 0;
            check_after_name(pp, c, d, "extra tokens at end of #undef directive");
            return false;
        case Dir::Ifdef:
        case Dir::Ifndef:
            if (d.flags & kDirBad) pp_error(pp, loc, "macro name missing");
            check_after_name(pp, c, d, d.kind == Dir::Ifdef ? "extra tokens at end of #ifdef directive" : "extra tokens at end of #ifndef directive");
            if (pp_is_macro(pp, d.name) != (d.kind == Dir::Ifdef)) {
                skip_group(pp, c, index);
            } else {
                check_closed(pp, c, d);
            }
            return false;
        case Dir::If:
            if (d.flags & kDirBad) pp_error(pp, loc, "conditionals nested too deeply");
            if (!eval_line(pp, c, d)) {
                skip_group(pp, c, index);
            } else {
                check_closed(pp, c, d);
            }
            return false;
        case Dir::Elif:
        case Dir::Elifdef:
        case Dir::Elifndef:
        case Dir::Else:
            // ("#elifdef" with no name after a group that was taken is not looked at.)
            if ((d.flags & kDirBad) && (d.next_branch == 0 || (d.kind != Dir::Elifdef && d.kind != Dir::Elifndef))) {
                pp_error(pp, loc, "#else or #elif without #if");
            } else {
                check_extra_tokens(pp, c, d);
                skip_to_endif(pp, c, index);
            }
            return false;
        case Dir::Endif:
            if (d.flags & kDirBad) pp_error(pp, loc, "#endif without #if");
            else check_extra_tokens(pp, c, d);
            return false;
        case Dir::Include:
        case Dir::IncludeNext:
        case Dir::Import:
            // (As clang does: the line is an error and nothing is read for it. A ')' left out would else take the files read after it for arguments.)
            if (pp->collecting_args != 0) {
                pp_error(pp, loc, "an \"#include\" may not stand among a macro's arguments");
                return false;
            }
            do_include(pp, c, d);
            return false;
        case Dir::Embed:
            do_embed(pp, c, d);
            return false;
        case Dir::Line:
            do_line(pp, c, d);
            return false;
        case Dir::Error: {
            Str message = {};
            if (d.body_tok < d.end_tok) {
                const PpToken& first = c->file->tokens[d.body_tok];
                const PpToken& last = c->file->tokens[d.end_tok - 1];
                message = {c->file->text.data + first.loc, last.loc + last.length - first.loc};
            }
            pp_error(pp, loc, "#error", message);
            return false;
        }
        case Dir::Pragma: {
            if (pp->collecting_args != 0) pp_error(pp, loc, "a \"#pragma\" may not stand among a macro's arguments");
            int how = run_own_pragma(pp, c->file->tokens + d.body_tok, d.end_tok - d.body_tok, c->tu_file, c->loc_base);
            if (how == kPragmaDone) return false;
            // Its tokens go to the output: read the line as ordinary text, bracketed.
            c->tok = d.body_tok;
            c->line_limit = d.end_tok;
            c->in_pragma = 1;
            c->no_expand = how == kPragmaPassUnexpanded ? 1 : 2;  // 2: only the pragma's name is not expanded
            set_stop(c);
            *out = marker_token(Tok::PragmaBegin, loc);
            return true;
        }
        case Dir::Warning: {
            const PpToken& word = c->file->tokens[d.hash_tok + 1];
            if (d.body_tok < d.end_tok) {
                const PpToken& first = c->file->tokens[d.body_tok];
                const PpToken& last = c->file->tokens[d.end_tok - 1];
                pp_warn(pp, c->loc_base + word.loc, word.length, kPpWarnDirective, "", {c->file->text.data + first.loc, last.loc + last.length - first.loc}, "", 0);
            } else {
                pp_warn(pp, c->loc_base + word.loc, word.length, kPpWarnDirective, "#warning", {}, "", 0);
            }
            return false;
        }
        case Dir::Null:
        case Dir::Ident:
            return false;
        case Dir::Unknown:
            pp_error(pp, loc, "invalid preprocessing directive");
            return false;
    }
    return false;
}

}  // namespace

// ---- shared with pp_expr.cpp -----------------------------------------------------------------

void pp_warn(Pp* pp, u32 loc, u32 token_length, u32 which, const char* before, Str name, const char* after, u32 note) {
    if (!(pp->options.warnings & which) || (pp->warnings_off & which) || pp_in_system_header(pp, loc)) return;
    ++pp->warning_count;
    if (pp->warnings.count >= 64) return;
    const Str head = str_from_cstr(before);
    const Str tail = str_from_cstr(after);
    const u64 length = head.len + name.len + tail.len;
    char* text = push_array<char>(&pp->misc, length + 1);
    std::memcpy(text, head.data, head.len);
    if (name.len != 0) std::memcpy(text + head.len, name.data, name.len);
    std::memcpy(text + head.len + name.len, tail.data, tail.len);
    text[length] = 0;
    pp->warnings.push(PpDiag{loc, which, token_length, note, Str{text, length}});
}

void pp_warn_undef(Pp* pp, u32 ident) {
    if (pp->undef_says == kPpUndefIgnored || (pp->undef_says == kPpUndefAsAsked && !(pp->options.warnings & kPpWarnUndef)) || pp_in_system_header(pp, pp->condition_loc)) return;
    ++pp->warning_count;
    if (pp->warnings.count >= 64) return;
    const Str name = strtab_get(&pp->session->idents, StrId{ident});
    const Str tail = str_lit("' is not defined, evaluates to 0");
    char* text = push_array<char>(&pp->misc, name.len + tail.len + 2);
    text[0] = '\'';
    std::memcpy(text + 1, name.data, name.len);
    std::memcpy(text + 1 + name.len, tail.data, tail.len);
    text[1 + name.len + tail.len] = 0;
    if (pp->undef_says == kPpUndefError) pp->warnings_as_errors |= 1ull << pp->warnings.count;
    pp->warnings.push(PpDiag{pp->condition_loc, kPpWarnUndef, 1, 0, Str{text, name.len + tail.len + 1}});
}

void pp_error(Pp* pp, u32 loc, const char* message, Str detail) {
    ++pp->error_count;
    if (pp->diags.count >= 64) return;
    Str text = str_from_cstr(message);
    char* joined = push_array<char>(&pp->misc, text.len + detail.len + 3);
    std::memcpy(joined, text.data, text.len);
    u64 at = text.len;
    if (detail.len != 0) {
        joined[at++] = ':';
        joined[at++] = ' ';
        std::memcpy(joined + at, detail.data, detail.len);
        at += detail.len;
    }
    joined[at] = 0;
    PpDiag diag = {loc, 0, 0, 0, Str{joined, at}};
    pp->diags.push(diag);
}

const char* pp_loc_text(const Pp* pp, u32 loc) {
    if (loc >= kPpScratchBase) return reinterpret_cast<const char*>(pp->scratch_text.base) + (loc - kPpScratchBase);
    u32 index = tu_file_at(pp, loc);
    return tu_pp_file(pp, index)->text.data + (loc - pp->tu_files.data[index].loc_base);
}

bool pp_read_header_name(Pp* pp, Str* name, bool* angled) {
    PpContext* c = top_context(pp);
    if (c->kind == kPpCtxFile && c->tok != c->stop && c->file->tokens[c->tok].kind == Tok::Less) {
        // <name> written in the file: the name is the text up to the '>', whatever tokens the
        // lexer made of it.
        const char* text = c->file->text.data;
        u32 start = c->file->tokens[c->tok].loc + 1;
        u32 at = start;
        while (text[at] != '>' && text[at] != '\n' && text[at] != '\r' && text[at] != 0) ++at;
        if (text[at] != '>') return false;
        *name = {text + start, at - start};
        *angled = true;
        while (c->tok < c->stop && c->file->tokens[c->tok].loc <= at) ++c->tok;
        return true;
    }
    PpToken t = {};
    pp_lex(pp, &t, true);
    if (t.kind == Tok::StringLiteral) {
        *name = string_content(pp, t, 0);
        *angled = false;
        return name->len != 0;
    }
    if (t.kind != Tok::Less) return false;
    // < produced by a macro: the name is the spellings up to the '>', with the spaces between.
    char buffer[1024];
    u32 length = 0;
    for (;;) {
        pp_lex(pp, &t, true);
        if (t.kind == Tok::Greater) break;
        if (t.kind == Tok::Eof || t.kind == Tok::Eod || t.kind == Tok::ArgEnd) return false;
        if (length + t.length + 1 > sizeof(buffer)) return false;
        if (length != 0 && (t.flags & kTokLeadingSpace)) buffer[length++] = ' ';
        length += write_spelling(pp, t, buffer + length);
    }
    *name = push_str(&pp->misc, Str{buffer, length});
    *angled = true;
    return true;
}

bool pp_include_exists(Pp* pp, Str name, bool angled, bool next) {
    Found found = {};
    return find_include(pp, name, angled, next ? current_file(pp)->search_from : 0, &found);
}

void pp_lex(Pp* pp, PpToken* out, bool expand) {
    for (;;) {
        PpContext* c = top_context(pp);
        PpToken t;  // plain-data-ok: assigned on every path below before use
        bool expand_this = expand;
        if (c->kind == kPpCtxFile) {
            if (c->tok == c->stop) {
                if (c->tok == c->line_limit) {
                    u32 loc = c->loc_base + c->file->tokens[c->tok].loc;
                    if (c->in_pragma) {
                        c->in_pragma = 0;
                        c->no_expand = 0;
                        c->line_limit = kNoLimit;
                        set_stop(c);
                        *out = marker_token(Tok::PragmaEnd, loc);
                        return;
                    }
                    *out = marker_token(Tok::Eod, loc);
                    return;
                }
                if (run_directive(pp, c, out)) return;
                continue;
            }
            t = c->file->tokens[c->tok];
            if (t.kind == Tok::Eof) {
                if (c->file->comment_warning_count != 0) pass_comments(pp, c, ~0u, true);
                if (pp->context_count == 1) {
                    t.loc += c->loc_base;
                    *out = t;
                    return;
                }
                pop_context(pp);
                continue;
            }
            ++c->tok;
            t.loc += c->loc_base;
            if (c->no_expand != 0) {
                expand_this = false;
                if (c->no_expand == 2) c->no_expand = 0;
            }
        } else {
            if (c->cur == c->end) {
                pop_context(pp);
                continue;
            }
            t = *c->cur++;
            if (c->kind == kPpCtxBody) {
                t.loc += c->loc_add;
                t.flags &= static_cast<u16>(~(kPpFileLoc | kTokStartOfLine));
                if (c->at_first) {
                    c->at_first = 0;
                    t.flags = static_cast<u16>((t.flags & ~kTokLeadingSpace) | c->first_flags);
                }
            } else if (t.kind == Tok::ArgEnd) {
                *out = t;
                return;
            }
        }
        if (pp->pending_flags != 0) {
            t.flags |= pp->pending_flags;
            pp->pending_flags = 0;
        }
        if (t.kind == Tok::Identifier && t.ident < pp->macro_of.count) {
            u32 macro_id = pp->macro_of.data[t.ident];
            if (macro_id != 0) {
                if (pp->macros.data[macro_id].disabled) {
                    t.flags |= kPpNoExpand;
                } else if (expand_this && !(t.flags & kPpNoExpand)) {
                    int result = expand_macro(pp, t, macro_id, out);
                    if (result == kExpanded) continue;
                    if (result == kProduced) return;
                }
            }
        }
        *out = t;
        return;
    }
}

// ---- public ----------------------------------------------------------------------------------

bool pp_init(Pp* pp, PpSession* session) {
    if (!arena_init(&pp->misc, {.reserve_size = gigabytes(4), .name = "pp misc"}) ||
        !arena_init(&pp->out_arena, {.reserve_size = gigabytes(16), .name = "pp output"}) ||
        !arena_init(&pp->exp_arena, {.reserve_size = gigabytes(4), .name = "pp expansions"}) ||
        !arena_init(&pp->work, {.reserve_size = gigabytes(4), .name = "pp arguments"}) ||
        !arena_init(&pp->scratch_text, {.reserve_size = gigabytes(1), .name = "pp scratch text"}) ||
        !arena_init(&pp->macros_arena, {.reserve_size = gigabytes(4), .name = "pp macros"}) ||
        !arena_init(&pp->macro_of_arena, {.reserve_size = gigabytes(16), .name = "pp macro index"}) ||
        !arena_init(&pp->tu_files_arena, {.reserve_size = gigabytes(1), .name = "pp files"}) ||
        !arena_init(&pp->contexts_arena, {.reserve_size = megabytes(16), .name = "pp contexts"})) {
        pp_destroy(pp);
        return false;
    }
    pp->session = session;
    pp->contexts = push_array<PpContext>(&pp->contexts_arena, Pp::kMaxContexts);
    return true;
}

void pp_destroy(Pp* pp) {
    Arena* arenas[] = {&pp->misc, &pp->out_arena, &pp->exp_arena, &pp->work, &pp->scratch_text,
                       &pp->macros_arena, &pp->macro_of_arena, &pp->tu_files_arena, &pp->contexts_arena};
    for (Arena* arena : arenas) {
        if (arena->base) arena_destroy(arena);
    }
    *pp = {};
}

// The search directories of `options`, and an empty cache of what was found in them.
static void set_search_dirs(Pp* pp, const PpOptions& options) {
    FileTree* tree = &pp->session->tree;
    pp->include_cache_index.init(&pp->misc, 4096);
    pp->include_cache.init(&pp->misc, 4096);
    pp->search_dirs.init(&pp->misc, static_cast<u32>(options.include_dirs.count + options.system_dirs.count) + 1);
    for (u64 pass = 0; pass < 2; ++pass) {
        Slice<Str> dirs = pass == 0 ? options.include_dirs : options.system_dirs;
        if (pass == 1) pp->system_dirs_from = pp->search_dirs.count;
        for (u64 i = 0; i < dirs.count; ++i) {
            PpSearchDir dir = {};
            dir.name = dirs.data[i];
            dir.node = file_tree_lookup(tree, pp->cwd_node, dir.name);
            if (dir.node != 0 && !file_tree_is_directory(tree, dir.node)) dir.node = 0;
            pp->search_dirs.push(dir);
        }
    }
    pp->embed_dirs.init(&pp->misc, static_cast<u32>(options.embed_dirs.count));
    for (u64 i = 0; i < options.embed_dirs.count; ++i) {
        u32 node = file_tree_lookup(tree, pp->cwd_node, options.embed_dirs.data[i]);
        pp->embed_dirs.push(node != 0 && file_tree_is_directory(tree, node) ? node : 0);
    }
}

// `#include "x"` for each of `paths`, after `head` (followed by a newline if it has none),
// with a zero byte after it.
static Str include_lines(Arena* arena, Str head, const Str* paths, u64 count) {
    u64 size = head.len + 2;
    for (u64 i = 0; i < count; ++i) size += paths[i].len + 16;
    char* text = push_array<char>(arena, size);
    u64 at = 0;
    if (head.len != 0) {
        std::memcpy(text, head.data, head.len);
        at = head.len;
        if (text[at - 1] != '\n') text[at++] = '\n';
    }
    for (u64 i = 0; i < count; ++i) {
        std::memcpy(text + at, "#include \"", 10);
        at += 10;
        std::memcpy(text + at, paths[i].data, paths[i].len);
        at += paths[i].len;
        text[at++] = '"';
        text[at++] = '\n';
    }
    text[at] = 0;
    return Str{text, at};
}

bool pp_begin(Pp* pp, const PpOptions& options) {
    PpSession* session = pp->session;
    arena_reset(&pp->misc);
    arena_reset(&pp->out_arena);
    arena_reset(&pp->exp_arena);
    arena_reset(&pp->work);
    arena_reset(&pp->scratch_text);
    arena_reset(&pp->macros_arena);
    arena_reset(&pp->macro_of_arena);
    arena_reset(&pp->tu_files_arena);
    pp->options = options;
    pp->out.init(&pp->out_arena);
    pp->exp.init(&pp->exp_arena);
    pp->macros.init(&pp->macros_arena);
    pp->macro_of.init(&pp->macro_of_arena);
    pp->tu_files.init(&pp->tu_files_arena);
    pp->tu_file_of.init(&pp->misc, 4096);
    pp->saved_macros.init(&pp->misc, 64);
    pp->diags.init(&pp->misc, 64);
    pp->warnings.init(&pp->misc, 64);
    pp->warning_count = 0;
    pp->warnings_off = 0;
    pp->warnings_as_errors = 0;
    pp->undef_says = kPpUndefAsAsked;
    pp->undef_depth = 0;
    pp->undef_stack = 0;
    pp->unknown_queries.init(&pp->misc, 16);
    pp->context_count = 0;
    pp->counter = 0;
    pp->date_time_expanded = 0;
    pp->expansion_end = 0;
    pp->call_loc = 0;
    pp->calls.init(&pp->misc);
    pp->include_depth = 0;
    pp->arg_depth = 0;
    pp->pending_flags = 0;
    pp->error_count = 0;
    pp->stats = {};

    FileTree* tree = &session->tree;
    pp->cwd_node = file_tree_lookup(tree, FileTree::kRoot, options.cwd);
    pp->forced_tail_tu = 0;
    set_search_dirs(pp, options);

    // Built-in macros.
    PpMacro none = {};
    pp->macros.push(none);
    for (u32 name = kPpNameFirstBuiltin; name <= kPpNameLastBuiltin; ++name) {
        PpMacro builtin = {};
        builtin.builtin = static_cast<u8>(name);
        if (name == kPpName_has_c_attribute && !options.lang_c) continue;  // C only: an ordinary identifier in C++
        set_macro(pp, name, pp->macros.push(builtin));
    }

    // The predefines: the caller's #define lines, then the forced includes (a prefix's first
    // prefix_includes of them).
    u64 includes = options.forced_includes.count;
    if (options.prefix_only && options.prefix_includes != 0 && options.prefix_includes < includes) includes = options.prefix_includes;
    pp->prefix_includes = static_cast<u32>(includes);
    Str text = include_lines(&pp->misc, options.predefines, options.forced_includes.data, includes);
    u64 at = text.len;
    pp_prepare_text(session, &pp->misc, text, &pp->predefines);

    PpTuFile predefines = {};
    predefines.loc_base = 16;
    predefines.dir_node = pp->cwd_node;
    predefines.name = str_lit("<built-in>");
    predefines.dir_name = str_lit(".");  // a forced include is named as one from the working directory
    pp->tu_files.push(predefines);
    pp->next_loc_base = 16 + static_cast<u32>(at) + 1;

    if (options.prefix_only) {
        // (The predefines alone: their end is the end, until pp_enter_main.)
        enter_file(pp, 0, 0);
        return true;
    }
    u32 main_node = file_tree_lookup(tree, pp->cwd_node, options.main_file);
    u32 main_file = is_file_node(tree, main_node) ? pp_session_file(session, main_node) : 0;
    if (main_file == 0) {
        // A level to report from, so pp_next has something to stand on.
        enter_file(pp, 0, 0);
        top_context(pp)->tok = pp->predefines.token_count - 1;
        top_context(pp)->dir = pp->predefines.directive_count;
        set_stop(top_context(pp));
        pp_error(pp, 0, "cannot read the main file", options.main_file);
        return false;
    }
    Found found = {};
    found.node = main_node;
    u32 main_tu_file = tu_file_for(pp, main_file, found, options.main_file);
    enter_file(pp, main_tu_file, 0);
    enter_file(pp, 0, 0);
    return true;
}

bool pp_enter_main(Pp* pp, const PpOptions& options) {
    PpSession* session = pp->session;
    FileTree* tree = &session->tree;
    pp->options = options;
    set_search_dirs(pp, options);
    u32 main_node = file_tree_lookup(tree, pp->cwd_node, options.main_file);
    u32 file = is_file_node(tree, main_node) ? pp_session_file(session, main_node) : 0;
    if (file == 0) {
        pp_error(pp, 0, "cannot read the main file", options.main_file);
        return false;
    }
    // (The predefines' level, at its end, gives way to the main file's.)
    while (pp->context_count != 0) pop_context(pp);
    Found found = {};
    found.node = main_node;
    enter_file(pp, tu_file_for(pp, file, found, options.main_file), 0);
    if (options.forced_includes.count > pp->prefix_includes) {
        // The rest of the forced includes, read first: a text of their #include lines, kept
        // with the session's files (as one that is in no directory) for as long as it is read.
        PpFile tail = {};
        Str text = include_lines(&session->text, Str{}, options.forced_includes.data + pp->prefix_includes,
                                 options.forced_includes.count - pp->prefix_includes);
        pp_prepare_text(session, &session->tables, text, &tail);
        PpTuFile f = {};
        f.file = session->files.push(tail);
        f.loc_base = pp->next_loc_base;
        f.dir_node = pp->cwd_node;
        f.name = str_lit("<built-in>");
        f.dir_name = str_lit(".");
        pp->next_loc_base += static_cast<u32>(text.len) + 1;
        pp->forced_tail_tu = pp->tu_files.push(f);
        enter_file(pp, pp->forced_tail_tu, 0);
    }
    return true;
}

void pp_next(Pp* pp, PpToken* out) {
    pp_lex(pp, out, true);
}

void pp_run(Pp* pp) {
    PpToken t = {};
    for (;;) {
        pp_lex(pp, &t, true);
        if (t.kind == Tok::Eof) break;
        if (!(t.flags & kPpFileLoc) && (pp->calls.count == 0 || pp->calls.last().loc != pp->call_loc)) pp->calls.push(PpCall{pp->out.count, pp->call_loc, pp->expansion_end});
        pp->out.push(t);
    }
}

Str pp_spelling(const Pp* pp, Arena* arena, const PpToken& token) {
    const char* text = pp_loc_text(pp, token.loc);
    if (!(token.flags & kTokNeedsCleaning)) return Str{text, token.length};
    char* out = push_array<char>(arena, token.length + 1u);
    u32 length = write_spelling(pp, token, out);
    out[length] = 0;
    return Str{out, length};
}

// The "#line" in force at `loc` of the file, or null.
static const PpLineMark* line_mark_at(const PpTuFile& f, u32 loc) {
    const PpLineMark* mark = f.line;
    while (mark != nullptr && loc < mark->from) mark = mark->jump != nullptr && loc < mark->jump->from ? mark->jump : mark->before;
    return mark;
}

bool pp_presumed(Pp* pp, u32 loc, Str* file, u32* line) {
    if (loc >= kPpScratchBase) return false;
    u32 index = tu_file_at(pp, loc);
    const PpTuFile& f = pp->tu_files.data[index];
    PpFile* tables = f.file != 0 ? &pp->session->files.data[f.file] : &pp->predefines;
    *line = pp_file_line(pp->session, tables, loc - f.loc_base);
    *file = f.name;
    if (const PpLineMark* mark = line_mark_at(f, loc)) {
        *line = static_cast<u32>(static_cast<i64>(*line) + mark->delta);
        if (mark->name.len != 0) *file = mark->name;
    }
    return true;
}

// tu_file_at, which looks where the last look ended first.
static const PpTuFile& tu_file_near(const Pp* pp, u32 loc, u32* near) {
    const Array<PpTuFile>& files = pp->tu_files;
    u32 index = *near;
    if (index >= files.count || loc < files.data[index].loc_base || (index + 1 < files.count && loc >= files.data[index + 1].loc_base)) index = tu_file_at(pp, loc);
    *near = index;
    return files.data[index];
}

bool pp_in_system_header(const Pp* pp, u32 loc, u32* near) {
    if (loc >= kPpScratchBase) return false;
    const PpTuFile& f = tu_file_near(pp, loc, near);
    const PpLineMark* mark = line_mark_at(f, loc);
    return f.system != 0 || (mark != nullptr && mark->system != 0);
}

Str pp_presumed_file(const Pp* pp, u32 loc, u32* near) {
    if (loc >= kPpScratchBase) return Str{};
    const PpTuFile& f = tu_file_near(pp, loc, near);
    const PpLineMark* mark = line_mark_at(f, loc);
    return mark != nullptr && mark->name.len != 0 ? mark->name : f.name;
}

bool pp_in_macro_definition(Pp* pp, u32 loc) {
    if (loc >= kPpScratchBase) return true;
    u32 index = tu_file_at(pp, loc);
    const PpTuFile& f = pp->tu_files.data[index];
    PpFile* tables = f.file != 0 ? &pp->session->files.data[f.file] : &pp->predefines;
    u32 line = pp_file_line(pp->session, tables, loc - f.loc_base);
    const char* text = tables->text.data;
    // To the first line of the directive: each line before it ends in a backslash.
    while (line > 1) {
        u32 end = tables->line_starts[line - 1];
        while (end > 0 && (text[end - 1] == '\n' || text[end - 1] == '\r' || text[end - 1] == ' ' || text[end - 1] == '\t')) --end;
        if (end == 0 || text[end - 1] != '\\') break;
        --line;
    }
    u32 at = tables->line_starts[line - 1];
    while (text[at] == ' ' || text[at] == '\t') ++at;
    if (text[at] != '#') return false;
    for (++at; text[at] == ' ' || text[at] == '\t';) ++at;
    return at + 6 <= tables->text.len && __builtin_memcmp(text + at, "define", 6) == 0;
}

bool pp_in_system_header(Pp* pp, u32 loc) { return pp_in_system_header(pp, loc, &pp->near_file); }

bool pp_column(Pp* pp, u32 loc, u32* column) {
    if (loc >= kPpScratchBase) return false;
    u32 index = tu_file_at(pp, loc);
    const PpTuFile& f = pp->tu_files.data[index];
    PpFile* tables = f.file != 0 ? &pp->session->files.data[f.file] : &pp->predefines;
    u32 offset = loc - f.loc_base;
    u32 line = pp_file_line(pp->session, tables, offset);
    *column = offset - tables->line_starts[line - 1] + 1;
    return true;
}

Str pp_line_text(Pp* pp, u32 loc) {
    u32 column = 0;
    if (!pp_column(pp, loc, &column)) return Str{};
    const char* from = pp_loc_text(pp, loc) - (column - 1);
    u64 n = 0;
    while (from[n] != 0 && from[n] != '\n' && from[n] != '\r') ++n;
    return Str{from, n};
}

u32 pp_included_at(const Pp* pp, u32 loc) { return loc >= kPpScratchBase ? 0 : pp->tu_files.data[tu_file_at(pp, loc)].included_at; }

// The number the last "#define NAME " of the predefines, `key`, gives its macro: 0 if there is none.
static u64 predefined_number(const PpOptions& options, Str key) {
    const Str& text = options.predefines;
    u64 value = 0;
    for (u64 i = 0; i + key.len < text.len; ++i) {
        if (text.data[i] != '#' || memcmp(text.data + i, key.data, key.len) != 0) continue;
        value = 0;
        for (u64 k = i + key.len; k < text.len && text.data[k] >= '0' && text.data[k] <= '9'; ++k) value = value * 10 + static_cast<u64>(text.data[k] - '0');
    }
    return value;
}

bool pp_is_c23(const PpOptions& options) { return options.lang_c && predefined_number(options, str_lit("#define __STDC_VERSION__ ")) >= 202311; }

bool pp_before_cxx11(const PpOptions& options) {
    const u64 language = options.lang_c ? 0 : predefined_number(options, str_lit("#define _MSVC_LANG "));
    return language != 0 && language < 201103;
}

bool pp_before_cxx17(const PpOptions& options) {
    const u64 language = options.lang_c ? 0 : predefined_number(options, str_lit("#define _MSVC_LANG "));
    return language != 0 && language < 201703;
}

bool pp_before_cxx20(const PpOptions& options) {
    const u64 language = options.lang_c ? 0 : predefined_number(options, str_lit("#define _MSVC_LANG "));
    return language != 0 && language < 202002;
}

bool pp_has_char8_t(const PpOptions& options) { return predefined_number(options, str_lit("#define __cpp_char8_t ")) != 0; }

static bool cxx_at_least(const PpOptions& options, u64 language) {
    if (options.lang_c) return false;
    return predefined_number(options, str_lit("#define _MSVC_LANG ")) >= language || predefined_number(options, str_lit("#define __cplusplus ")) >= language;
}

bool pp_is_cxx17(const PpOptions& options) { return cxx_at_least(options, 201703); }
bool pp_is_cxx23(const PpOptions& options) { return cxx_at_least(options, 202302); }
bool pp_is_cxx26(const PpOptions& options) { return cxx_at_least(options, 202400); }

}  // namespace uc
