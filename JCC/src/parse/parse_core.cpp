// The parser's foundations: keywords, the token array, scopes, declarations and name lookup.
#include <cstring>

#include "sema/warnings.h"
#include "parse/parse_internal.h"

namespace uc {

// ---- keywords -------------------------------------------------------------------------------

namespace {

struct Spelling {
    const char* text;
    Kw kw;
};

#define UC_KW_SPELLING(name, spelling) {spelling, Kw::name},
#define UC_KW_ALIAS(spelling, name) {spelling, Kw::name},
#define UC_KW_TRAIT(spelling) {spelling, Kw::type_trait},
const Spelling kSpellings[] = {UC_KEYWORDS(UC_KW_SPELLING) UC_KEYWORD_ALIASES(UC_KW_ALIAS) UC_TYPE_TRAITS(UC_KW_TRAIT)};
#undef UC_KW_SPELLING
#undef UC_KW_ALIAS
#undef UC_KW_TRAIT

#define UC_WORD_SPELLING(name, spelling) spelling,
const char* const kWordSpellings[] = {UC_CONTEXT_WORDS(UC_WORD_SPELLING)};
#undef UC_WORD_SPELLING

struct AltToken {
    const char* text;
    Tok kind;
};
const AltToken kAltTokens[] = {
    {"and", Tok::AmpAmp},      {"or", Tok::PipePipe},      {"not", Tok::Exclaim},        {"bitand", Tok::Amp},
    {"bitor", Tok::Pipe},      {"xor", Tok::Caret},        {"compl", Tok::Tilde},        {"not_eq", Tok::ExclaimEqual},
    {"and_eq", Tok::AmpEqual}, {"or_eq", Tok::PipeEqual},  {"xor_eq", Tok::CaretEqual},
};

}  // namespace

void keyword_table_init(KeywordTable* table, PpSession* session, Arena* arena) {
    *table = {};
    StringTable* idents = &session->idents;
    for (const Spelling& s : kSpellings) strtab_intern(idents, str_from_cstr(s.text));
    for (const AltToken& a : kAltTokens) strtab_intern(idents, str_from_cstr(a.text));
    for (u32 i = 0; i < kWordCount; ++i) table->words[i] = strtab_intern(idents, str_from_cstr(kWordSpellings[i])).value;
    table->limit = strtab_count(idents) + 1;
    table->kw_of = push_array_zero<u8>(arena, table->limit);
    table->tok_of = push_array_zero<u8>(arena, table->limit);
    for (const Spelling& s : kSpellings) {
        table->kw_of[strtab_intern(idents, str_from_cstr(s.text)).value] = static_cast<u8>(s.kw);
    }
    // (And GNU's "typeof" in C++: clang's default there, and no C++ program of ours names anything so.)
    table->kw_of[table->words[kWord_typeof_word]] = static_cast<u8>(Kw::typeof_);
    table->cxx17_kw_of = push_array_zero<u8>(arena, table->limit);
    for (u32 i = 0; i < table->limit; ++i) table->cxx17_kw_of[i] = table->kw_of[i];
    for (const Spelling& s : kSpellings) {
        switch (s.kw) {
            case Kw::concept_: case Kw::requires_: case Kw::consteval_: case Kw::constinit_: case Kw::co_await_:
            case Kw::co_return_: case Kw::co_yield_: case Kw::char8_t_:
                if (s.text[0] != '_') table->cxx17_kw_of[strtab_intern(idents, str_from_cstr(s.text)).value] = 0;
                break;
            default: break;
        }
    }
    // C's keywords: C++'s, less the ones only C++ has, which are identifiers in C ("new", "class",
    // and "bool" and "wchar_t", which C's headers define as macros and typedefs; _Bool and the
    // other spellings with an underscore stay), and with C's "restrict" and GNU's "typeof". The
    // alternative tokens ("and", "not") are <iso646.h>'s macros in C. "static_assert" stays: with
    // Microsoft's extensions clang takes it as a keyword in every C.
    table->c_kw_of = push_array_zero<u8>(arena, table->limit);
    for (const Spelling& s : kSpellings) {
        Kw kw = s.kw;
        bool underscore = s.text[0] == '_';
        switch (kw) {
            case Kw::alignas_: case Kw::alignof_: case Kw::bool_: case Kw::thread_local_:
                if (!underscore) kw = Kw::none;
                break;
            case Kw::catch_: case Kw::char8_t_: case Kw::char16_t_: case Kw::char32_t_: case Kw::class_: case Kw::concept_:
            case Kw::consteval_: case Kw::constexpr_: case Kw::constinit_: case Kw::const_cast_: case Kw::co_await_:
            case Kw::co_return_: case Kw::co_yield_: case Kw::decltype_: case Kw::delete_: case Kw::dynamic_cast_:
            case Kw::explicit_: case Kw::export_: case Kw::false_: case Kw::friend_: case Kw::mutable_: case Kw::namespace_:
            case Kw::new_: case Kw::noexcept_: case Kw::nullptr_: case Kw::operator_: case Kw::private_: case Kw::protected_:
            case Kw::public_: case Kw::reinterpret_cast_: case Kw::requires_: case Kw::static_cast_: case Kw::template_:
            case Kw::this_: case Kw::throw_: case Kw::true_: case Kw::try_: case Kw::typeid_: case Kw::typename_:
            case Kw::using_: case Kw::virtual_: case Kw::wchar_t_: case Kw::interface_: case Kw::super:
                kw = Kw::none;
                break;
            case Kw::type_trait:  // (clang has these two in C, and no other)
                if (!str_eq(str_from_cstr(s.text), str_lit("__is_destructible")) && !str_eq(str_from_cstr(s.text), str_lit("__is_nothrow_destructible"))) kw = Kw::none;
                break;
            default: break;
        }
        table->c_kw_of[strtab_intern(idents, str_from_cstr(s.text)).value] = static_cast<u8>(kw);
    }
    table->c_kw_of[table->words[kWord_restrict_word]] = static_cast<u8>(Kw::restrict_);
    table->c_kw_of[table->words[kWord_typeof_word]] = static_cast<u8>(Kw::typeof_);
    // (C23 makes the ones C++ spells without an underscore keywords: "true", "false", "nullptr", "bool", "thread_local", "alignas", "alignof", "constexpr",
    // and "typeof_unqual".)
    table->c23_kw_of = push_array_zero<u8>(arena, table->limit);
    for (u32 i = 0; i < table->limit; ++i) table->c23_kw_of[i] = table->c_kw_of[i];
    for (const Spelling& s : kSpellings) {
        switch (s.kw) {
            case Kw::true_: case Kw::false_: case Kw::nullptr_: case Kw::bool_: case Kw::thread_local_: case Kw::alignas_: case Kw::alignof_: case Kw::constexpr_:
                table->c23_kw_of[strtab_intern(idents, str_from_cstr(s.text)).value] = static_cast<u8>(s.kw);
                break;
            default: break;
        }
    }
    table->c23_kw_of[table->words[kWord_typeof_unqual_word]] = static_cast<u8>(Kw::typeof_);
    for (const AltToken& a : kAltTokens) {
        table->tok_of[strtab_intern(idents, str_from_cstr(a.text)).value] = static_cast<u8>(a.kind);
    }
}

// ---- #pragma pack ---------------------------------------------------------------------------

namespace {

struct PackEntry {
    u32 label;  // the identifier of "push, label", or 0
    u32 value;
};

struct PackState {
    u32 value;
    u32 depth;
    PackEntry stack[64];
};

u32 pragma_number(Parser* p, const PpToken& t) {
    if (t.kind != Tok::Number) return 0;
    Str text = pp_spelling(p->pp, &p->arena, t);
    u32 value = 0;
    for (u64 i = 0; i < text.len && text.data[i] >= '0' && text.data[i] <= '9'; ++i) value = value * 10 + static_cast<u32>(text.data[i] - '0');
    return value;
}

// One of -Wignored-pragmas at `loc`, unless "#pragma clang diagnostic" has it off there.
void warn_of_pragma(Parser* p, u32 loc, const char* message) {
    if ((p->diag_off.words[2] & kThirdIgnoredPragmas) == 0) pp_warn(p->pp, loc, 1, kPpWarnIgnoredPragma, message, Str{}, "", 0);
}

// -Wignored-pragmas for "#pragma pack": what is wrong with its form, and a "pop" of nothing. `depth` is the pushes held.
void warn_of_pack(Parser* p, const PpToken* t, u32 count, u32 depth) {
    const u32* words = p->keywords->words;
    const auto say = [&](u32 at, const char* message) { warn_of_pragma(p, t[at < count ? at : count - 1].loc, message); };
    if (count < 2 || t[1].kind != Tok::LParen) return say(count < 2 ? 0 : 1, "missing '(' after '#pragma pack' - ignoring");
    u32 i = 2;
    if (i < count && t[i].kind == Tok::Number) {
        const u32 value = pragma_number(p, t[i]);
        if (value != 0 && value != 1 && value != 2 && value != 4 && value != 8 && value != 16) say(0, "expected #pragma pack parameter to be '1', '2', '4', '8', or '16'");
        ++i;
    } else if (i < count && t[i].kind == Tok::Identifier) {
        const bool pop = t[i].ident == words[kWord_pop];
        if (!pop && t[i].ident != words[kWord_push]) {
            if (str_eq(strtab_get(&p->pp->session->idents, StrId{t[i].ident}), str_lit("show"))) return;
            return say(i, "unknown action for '#pragma pack' - ignored");
        }
        ++i;
        while (i < count && t[i].kind == Tok::Comma) {
            if (i + 1 >= count || (t[i + 1].kind != Tok::Number && t[i + 1].kind != Tok::Identifier)) return say(i + 1, "expected integer or identifier in '#pragma pack' - ignored");
            i += 2;
            if (t[i - 1].kind == Tok::Number) break;  // nothing follows the value
        }
        if (pop && depth == 0) say(0, "#pragma pack(pop, ...) failed: stack empty");
    }
    if (i >= count || t[i].kind != Tok::RParen) return say(i, "missing ')' after '#pragma pack' - ignoring");
    if (i + 1 < count) say(i + 1, "extra tokens at end of '#pragma pack' - ignored");
}

// One pragma's tokens, after "#pragma": acts on "pack(...)" and records the value it leaves.
// MSVC's forms: pack(), pack(n), pack(push[, label][, n]), pack(pop[, label | n]), pack(show).
void pragma_pack(Parser* p, PackState* s, const PpToken* t, u32 count) {
    const u32* words = p->keywords->words;
    if (count == 0 || t[0].kind != Tok::Identifier || t[0].ident != words[kWord_pack]) return;
    warn_of_pack(p, t, count, s->depth);
    if (count < 3 || t[1].kind != Tok::LParen) return;
    u32 old = s->value;
    u32 i = 2;
    if (t[i].kind == Tok::RParen) {
        s->value = 0;
    } else if (t[i].kind == Tok::Number) {
        s->value = pragma_number(p, t[i]);
    } else if (t[i].kind == Tok::Identifier && (t[i].ident == words[kWord_push] || t[i].ident == words[kWord_pop])) {
        bool push = t[i].ident == words[kWord_push];
        ++i;
        u32 label = 0;
        u32 value = 0;
        bool has_value = false;
        while (i + 1 < count && t[i].kind == Tok::Comma) {
            if (t[i + 1].kind == Tok::Identifier) {
                label = t[i + 1].ident;
            } else if (t[i + 1].kind == Tok::Number) {
                value = pragma_number(p, t[i + 1]);
                has_value = true;
            }
            i += 2;
        }
        if (push) {
            if (s->depth < 64) s->stack[s->depth++] = PackEntry{label, s->value};
            if (has_value) s->value = value;
        } else {
            // "pop, label" pops back to the push that named it, if there is one.
            u32 depth = s->depth;
            if (label != 0) {
                while (depth > 0 && s->stack[depth - 1].label != label) --depth;
                if (depth == 0) depth = s->depth;  // no such label: an ordinary pop
            }
            if (depth > 0) {
                s->value = s->stack[depth - 1].value;
                s->depth = depth - 1;
            }
            if (has_value) s->value = value;
        }
    } else {
        return;  // show, or something unknown
    }
    if (s->value != old) {
        PackChange change = {p->toks.count, s->value};
        p->packs.push(change);
    }
}

// "#pragma vtordisp(...)": the mode MSVC lays out classes defined after it with (whether a
// virtual base gets a vtordisp in front of it). vtordisp(n), vtordisp(push[, n]),
// vtordisp(pop), vtordisp() for the default, vtordisp(on | off) for 1 | 0.
void pragma_vtordisp(Parser* p, const PpToken* t, u32 count) {
    const u32* words = p->keywords->words;
    if (count < 3 || t[0].kind != Tok::Identifier || t[0].ident != words[kWord_vtordisp] || t[1].kind != Tok::LParen) return;
    u32 old = p->vtordisp_value;
    u32 i = 2;
    if (t[i].kind == Tok::Identifier && t[i].ident == words[kWord_push]) {
        if (p->vtordisp_depth < 16) p->vtordisp_stack[p->vtordisp_depth++] = p->vtordisp_value;
        ++i;
        if (i + 1 < count && t[i].kind == Tok::Comma) ++i;
    } else if (t[i].kind == Tok::Identifier && t[i].ident == words[kWord_pop]) {
        if (p->vtordisp_depth > 0) p->vtordisp_value = p->vtordisp_stack[--p->vtordisp_depth];
        else warn_of_pragma(p, t[0].loc, "#pragma vtordisp(pop, ...) failed: stack empty");
        ++i;
    }
    if (t[i].kind == Tok::Number) {
        u32 mode = pragma_number(p, t[i]);
        if (mode <= 2) p->vtordisp_value = mode + 1;
    } else if (t[i].kind == Tok::Identifier && (t[i].ident == words[kWord_on] || t[i].ident == words[kWord_off])) {
        p->vtordisp_value = t[i].ident == words[kWord_on] ? 2 : 1;
    } else if (t[i].kind == Tok::RParen && i == 2) {
        p->vtordisp_value = 0;
    }
    if (p->vtordisp_value != old) {
        PackChange change = {p->toks.count, p->vtordisp_value};
        p->vtordisps.push(change);
    }
}

// "#pragma pointers_to_members(full_generality[, single_inheritance | multiple_inheritance |
// virtual_inheritance])" or "(best_case)": every class after it has the model the pragma names
// (virtual_inheritance and no model both mean the general, unspecified one), or its own.
void pragma_pointers_to_members(Parser* p, const PpToken* t, u32 count) {
    const u32* words = p->keywords->words;
    if (count < 4 || t[0].kind != Tok::Identifier || t[0].ident != words[kWord_ptm] || t[1].kind != Tok::LParen) return;
    u32 value = 0;
    if (t[2].kind == Tok::Identifier && t[2].ident == words[kWord_full_generality]) {
        value = 4;
        if (count > 5 && t[3].kind == Tok::Comma && t[4].kind == Tok::Identifier) {
            if (t[4].ident == words[kWord_single_inh]) value = 1;
            if (t[4].ident == words[kWord_multiple_inh]) value = 2;
        }
    } else if (!(t[2].kind == Tok::Identifier && t[2].ident == words[kWord_best_case])) {
        return;
    }
    if (value != p->ptm_value) {
        p->ptm_value = value;
        PackChange change = {p->toks.count, value};
        p->ptms.push(change);
    }
}

// "#pragma unused(a, b)": the names it says are used.
void pragma_unused(Parser* p, const PpToken* t, u32 count) {
    const u32* words = p->keywords->words;
    if (count < 3 || t[0].kind != Tok::Identifier || t[0].ident != words[kWord_unused_pragma] || t[1].kind != Tok::LParen) return;
    for (u32 i = 2; i < count; ++i) {
        if (t[i].kind == Tok::Identifier) p->pragma_unused.push(PragmaUnused{t[i].ident, static_cast<u32>(p->toks.count)});
    }
}

// "#pragma clang diagnostic push | pop | ignored "-Wdeprecated-declarations" | warning ..." (also GCC) and MSVC's
// "#pragma warning(push | pop | disable : 4996 | default : 4996)": what is switched off. (clang gives a meaning to 4005,
// the preprocessor's, 4018, 4100 and 4996.)
bool spelled_as(const Parser* p, const PpToken& t, const char* word) {
    if (t.kind != Tok::Identifier) return false;
    return str_eq(strtab_get(&p->pp->session->idents, StrId{t.ident}), Str{word, std::strlen(word)});
}

bool any_named(const WarningSet& set) {
    const WarningSet none = {};
    return std::memcmp(&set, &none, sizeof(set)) != 0;
}

void pragma_diagnostic(Parser* p, const PpToken* t, u32 count) {
    if (count < 2 || t[0].kind != Tok::Identifier) return;
    const bool clang = spelled_as(p, t[0], "clang") || spelled_as(p, t[0], "GCC");
    const bool msvc = spelled_as(p, t[0], "warning");
    if (!clang && !msvc) return;
    const WarningSet old = p->diag_off;
    bool push = false;
    bool pop = false;
    int set = -1;    // 1: turned off, 0: on again
    WarningSet named = {};  // the warnings it is about
    if (clang) {
        if (!spelled_as(p, t[1], "diagnostic") || count < 3) return;
        push = spelled_as(p, t[2], "push");
        pop = spelled_as(p, t[2], "pop");
        const bool ignored = spelled_as(p, t[2], "ignored");
        if ((ignored || spelled_as(p, t[2], "warning") || spelled_as(p, t[2], "error") || spelled_as(p, t[2], "fatal")) && count > 3 && t[3].kind == Tok::StringLiteral) {
            u64 mark = p->arena.pos;
            const Str text = pp_spelling(p->pp, &p->arena, t[3]);
            // (The bits that "-Wno-X" turns off, of the name between the quotes.)
            if (text.len > 4 && text.data[1] == '-' && text.data[2] == 'W') {
                char* off = push_array<char>(&p->arena, text.len + 3);
                std::memcpy(off, "-Wno-", 5);
                std::memcpy(off + 5, text.data + 3, text.len - 4);
                WarningSet kept = {};
                for (u32 i = 0; i < kWarningWords; ++i) kept.words[i] = ~u64{0};
                sema_apply_warning_flag(&kept, Str{off, text.len + 1});
                for (u32 i = 0; i < kWarningWords; ++i) named.words[i] = ~kept.words[i];
                // (C's errors that are on without a flag have bits that mean "off": "ignored" sets them, and so does "warning".)
                const u64 errors_off = sema_apply_more_warning_flag(0, Str{off, text.len + 1}) & kMoreErrorsOff;
                named.words[1] |= errors_off;
                if (spelled_as(p, t[2], "warning")) p->diag_off.words[1] |= errors_off, named.words[1] &= ~errors_off;
                // (And C++'s: "register" from C++17 on.)
                const u64 third_off = sema_apply_third_warning_flag(0, Str{off, text.len + 1}) & kThirdErrorsOff;
                named.words[2] |= third_off;
                if (spelled_as(p, t[2], "warning")) p->diag_off.words[2] |= third_off, named.words[2] &= ~third_off;
                if (spelled_as(p, t[2], "error") || spelled_as(p, t[2], "fatal")) p->diag_off.words[2] &= ~third_off;
                if (spelled_as(p, t[2], "error") || spelled_as(p, t[2], "fatal")) p->diag_off.words[1] &= ~errors_off;
            }
            p->arena.pos = mark;
            if (any_named(named)) set = ignored ? 1 : 0;
            if (!ignored && !spelled_as(p, t[2], "warning")) {
                warnings_turn_on(&p->diag_error, named);
            }
        }
    } else if (t[1].kind == Tok::LParen && count > 2) {
        push = spelled_as(p, t[2], "push");
        pop = spelled_as(p, t[2], "pop");
        const bool off = spelled_as(p, t[2], "disable") || spelled_as(p, t[2], "suppress");
        if (off || spelled_as(p, t[2], "default") || spelled_as(p, t[2], "once") || spelled_as(p, t[2], "error")) {
            for (u32 i = 3; i < count; ++i) {
                if (t[i].kind != Tok::Number) continue;
                u64 mark = p->arena.pos;
                Str text = pp_spelling(p->pp, &p->arena, t[i]);
                if (str_eq(text, str_lit("4996"))) named.words[0] |= kWarnDeprecatedDeclarations;
                if (str_eq(text, str_lit("4100"))) named.words[0] |= kWarnUnusedParameter;
                if (str_eq(text, str_lit("4018"))) named.words[0] |= kWarnSignCompare;
                p->arena.pos = mark;
            }
            if (any_named(named)) set = off ? 1 : 0;
        }
    }
    if (push && p->diag_depth < 32) p->diag_stack[p->diag_depth++] = p->diag_off;
    if (pop && p->diag_depth > 0) p->diag_off = p->diag_stack[--p->diag_depth];
    if (set == 1) warnings_turn_on(&p->diag_off, named);
    if (set == 0) warnings_turn_off(&p->diag_off, named);
    if (std::memcmp(&p->diag_off, &old, sizeof(old)) != 0) {
        DiagChange change = {p->toks.count, p->diag_off};
        p->diag_changes.push(change);
    }
}

// "#pragma message("text" "more")", with or without the parentheses, at `loc`: clang tells it as a warning.
void pragma_message(Parser* p, u32 loc, const PpToken* t, u32 count) {
    if (count < 2 || !spelled_as(p, t[0], "message") || (p->diag_off.words[1] & kMorePragmaMessage)) return;
    const u64 mark = p->arena.pos;
    u64 length = 0;
    for (u32 i = 1; i < count; ++i) length += t[i].length;
    char* text = push_array<char>(&p->arena, length + 1);
    u64 at = 0;
    for (u32 i = 1; i < count; ++i) {
        if (t[i].kind != Tok::StringLiteral) continue;
        const Str part = pp_spelling(p->pp, &p->arena, t[i]);
        for (u64 k = 1; k + 1 < part.len; ++k) {
            if (part.data[k] == '\\' && k + 2 < part.len) ++k;  // (the escapes of messages are of paths and quotes)
            text[at++] = part.data[k];
        }
    }
    if (at != 0) pp_warn(p->pp, loc, 1, kPpWarnPragmaMessage, "", Str{text, at}, "", 0);
    p->arena.pos = mark;
}

// "#pragma clang optimize off | on" and "#pragma optimize("", off | on)". (clang takes no other list than "" of MSVC's.)
void pragma_optimize(Parser* p, const PpToken* t, u32 count) {
    u32 bit = 0;
    u32 word = 0;
    if (count >= 3 && spelled_as(p, t[0], "clang") && spelled_as(p, t[1], "optimize")) {
        bit = 1;
        word = 2;
    } else if (count >= 6 && spelled_as(p, t[0], "optimize") && t[1].kind == Tok::LParen && t[2].kind == Tok::StringLiteral && t[3].kind == Tok::Comma &&
               t[5].kind == Tok::RParen) {
        u64 mark = p->arena.pos;
        if (pp_spelling(p->pp, &p->arena, t[2]).len == 2) bit = 2;
        p->arena.pos = mark;
        word = 4;
    }
    if (bit == 0) return;
    u32 now = p->optimize_off;
    if (spelled_as(p, t[word], "off")) now |= bit;
    if (spelled_as(p, t[word], "on")) now &= ~bit;
    if (now == p->optimize_off) return;
    p->optimize_off = now;
    PackChange change = {p->toks.count, now};
    p->optimize_changes.push(change);
}

}  // namespace

bool parse_optimize_off_at(const Parser* p, u32 tok) {
    u32 off = 0;
    for (u64 i = 0; i < p->optimize_changes.count && p->optimize_changes.data[i].tok <= tok; ++i) off = p->optimize_changes.data[i].value;
    return off != 0;
}

WarningSet parse_warnings_off_at(const Parser* p, u32 tok) {
    u64 i = 0;
    while (i < p->diag_changes.count && p->diag_changes.data[i].tok <= tok) ++i;
    return i != 0 ? p->diag_changes.data[i - 1].off : WarningSet{};
}

// ---- set up ---------------------------------------------------------------------------------

namespace {

// The preprocessor's tokens from `from` on, appended to Parser::toks, and an Eof after them:
// without pragmas, with keywords marked and alternative tokens made operators. #pragma pack is
// followed on the way (semantic analysis needs it for record layouts), from the value
// Parser::pack_value says is in effect.
void take_tokens(Parser* p, u32 from) {
    const Pp* pp = p->pp;
    const KeywordTable* keywords = p->keywords;
    bool after_nullability = false;
    PackState pack = {};
    pack.value = p->pack_value;
    bool in_pragma = false;
    u32 pragma_first = 0;
    u32 call = p->pp_calls;
    const bool has_char8_t = p->before_cxx20 && pp_has_char8_t(pp->options);
    for (u32 i = from; i < pp->out.count; ++i) {
        const PpToken& token = pp->out.data[i];
        if (call < pp->calls.count && pp->calls.data[call].tok == i) {
            const PpCall& from_macro = pp->calls.data[call++];
            p->calls.push(PpCall{p->toks.count, from_macro.loc, from_macro.end});
        }
        if (token.kind == Tok::PragmaBegin) {
            in_pragma = true;
            pragma_first = i + 1;
        }
        if (in_pragma) {
            if (token.kind == Tok::PragmaEnd) {
                in_pragma = false;
                pragma_pack(p, &pack, pp->out.data + pragma_first, i - pragma_first);
                pragma_vtordisp(p, pp->out.data + pragma_first, i - pragma_first);
                pragma_pointers_to_members(p, pp->out.data + pragma_first, i - pragma_first);
                pragma_unused(p, pp->out.data + pragma_first, i - pragma_first);
                pragma_diagnostic(p, pp->out.data + pragma_first, i - pragma_first);
                pragma_optimize(p, pp->out.data + pragma_first, i - pragma_first);
                // (Where a macro wrote it, the macro's use is the place.)
                const PpToken& begin = pp->out.data[pragma_first - 1];
                pragma_message(p, p->calls.count != 0 && pp_in_macro_definition(p->pp, begin.loc) ? p->calls.last().loc : begin.loc, pp->out.data + pragma_first, i - pragma_first);
                // What the object file tells the linker: kept for the module.
                const PpToken& word = pp->out.data[pragma_first];
                const u32* words = keywords->words;
                if (i > pragma_first && word.kind == Tok::Identifier && (word.ident == words[kWord_comment] || word.ident == words[kWord_detect_mismatch])) {
                    p->linker_pragmas.push(pragma_first);
                    p->linker_pragmas.push(i - pragma_first);
                }
                // The sections what is defined after them is put in, and the turn it takes at the start.
                if (i > pragma_first && word.kind == Tok::Identifier &&
                    (spelled_as(p, word, "data_seg") || spelled_as(p, word, "bss_seg") || spelled_as(p, word, "const_seg") || spelled_as(p, word, "code_seg") ||
                     spelled_as(p, word, "init_seg"))) {
                    p->segment_pragmas.push(p->toks.count);
                    p->segment_pragmas.push(pragma_first);
                    p->segment_pragmas.push(i - pragma_first);
                }
            }
            continue;
        }
        PpToken t = token;
        t.reserved = 0;
        if (t.kind == Tok::Identifier && t.ident < keywords->limit) {
            if (p->lang_c) {
                t.reserved = p->c23 ? keywords->c23_kw_of[t.ident] : keywords->c_kw_of[t.ident];
            } else if (u8 alt = keywords->tok_of[t.ident]) {
                t.kind = static_cast<Tok>(alt);
            } else {
                t.reserved = keywords->kw_of[t.ident];
                // (Before C++20 its words are names where one can stand, "int requires;", "concept + 1". Before a name, a brace
                // or a parenthesis they are still read as the keywords, so that what is written with them then gets its error.)
                if (p->before_cxx20 && keywords->cxx17_kw_of[t.ident] != t.reserved) {
                    // ("char8_t" is a name whatever follows it, "typedef char char8_t;", unless /Zc:char8_t makes the type.)
                    if (t.reserved == static_cast<u8>(Kw::char8_t_)) {
                        if (!has_char8_t) t.reserved = 0;
                    } else {
                        const Tok next = i + 1 < pp->out.count ? pp->out.data[i + 1].kind : Tok::Eof;
                        if (next != Tok::Identifier && next != Tok::LBrace && next != Tok::LParen) t.reserved = 0;
                    }
                }
            }
        }
        // (clang's "int* _Nonnull p": it says something to its analyzer, and nothing of the type. Beside the type pointed to it is
        // an error, "_Nonnull int* p".)
        bool nullability = t.reserved == static_cast<u8>(Kw::nullability);
        u8 beside = !nullability ? t.reserved : p->toks.count != 0 ? p->toks.last().reserved : 0;
        if ((nullability || after_nullability) && beside != 0 && is_builtin_type(static_cast<Kw>(beside))) {
            ++p->error_count;
            ParseDiag diag = {p->toks.count, "nullability specifier cannot be applied to non-pointer type"};
            if (p->diags.count < 32) p->diags.push(diag);
        }
        after_nullability = nullability;
        if (nullability) continue;
        // A built-in trait's name (and SEH's __except) is the keyword only before its "(": libstdc++ declares "struct __is_void", "__make_unsigned" and
        // others of the same names, which clang then reads as ordinary names.
        if (p->toks.count != 0 && t.kind != Tok::LParen && (p->toks.last().reserved == static_cast<u8>(Kw::seh_except) || (!p->lang_c && (p->toks.last().reserved == static_cast<u8>(Kw::type_trait) || p->toks.last().reserved == static_cast<u8>(Kw::type_transform))))) p->toks.last().reserved = 0;
        p->toks.push(t);
    }
    PpToken eof = {};
    eof.kind = Tok::Eof;
    if (p->toks.count != 0) eof.loc = p->toks.last().loc;
    p->toks.push(eof);
    p->pp_calls = call;
    p->stats.tokens = p->toks.count - 1;
    p->pack_value = pack.value;
    p->pack_depth = pack.depth;
}

}  // namespace

void parser_append(Parser* p) {
    // The Eof the prefix ended with gives way to the tokens that follow it.
    u32 from = p->pp_count;
    --p->toks.count;
    take_tokens(p, from);
    while (p->tok_ref.count < p->toks.count) p->tok_ref.push(0);
    p->pp_count = p->pp->out.count;
}

bool parser_init(Parser* p, const KeywordTable* keywords) {
    if (!arena_init(&p->arena, {.reserve_size = gigabytes(8), .name = "parser"}) ||
        !arena_init(&p->tok_arena, {.reserve_size = gigabytes(8), .name = "parser tokens"}) ||
        !arena_init(&p->ref_arena, {.reserve_size = gigabytes(4), .name = "parser token names"}) ||
        !arena_init(&p->decl_arena, {.reserve_size = gigabytes(8), .name = "parser declarations"}) ||
        !arena_init(&p->scope_arena, {.reserve_size = gigabytes(4), .name = "parser scopes"}) ||
        !arena_init(&p->node_arena, {.reserve_size = gigabytes(8), .name = "parser nodes"})) {
        parser_destroy(p);
        return false;
    }
    p->keywords = keywords;
    return true;
}

void parser_begin(Parser* p, Pp* pp) {
    const KeywordTable* keywords = p->keywords;
    Arena arena = p->arena;
    Arena tok_arena = p->tok_arena;
    Arena ref_arena = p->ref_arena;
    Arena decl_arena = p->decl_arena;
    Arena scope_arena = p->scope_arena;
    Arena node_arena = p->node_arena;
    *p = {};
    p->keywords = keywords;
    p->arena = arena;
    p->tok_arena = tok_arena;
    p->ref_arena = ref_arena;
    p->decl_arena = decl_arena;
    p->scope_arena = scope_arena;
    p->node_arena = node_arena;
    arena_reset(&p->arena);
    arena_reset(&p->tok_arena);
    arena_reset(&p->ref_arena);
    arena_reset(&p->decl_arena);
    arena_reset(&p->scope_arena);
    arena_reset(&p->node_arena);
    p->pp = pp;
    // In C every name a declaration gives linkage has C's linkage, as in extern "C".
    p->lang_c = pp->options.lang_c;
    p->c23 = pp_is_c23(pp->options);
    p->before_cxx20 = pp_before_cxx20(pp->options);
    p->before_cxx11 = pp_before_cxx11(pp->options);
    p->templates_at_end =
        !p->lang_c && (pp->options.templates == kTemplatesAtEnd || (pp->options.templates == kTemplatesAsOfLanguage && p->before_cxx20));
    p->cxx17 = pp_is_cxx17(pp->options);
    p->cxx23 = pp_is_cxx23(pp->options);
    p->cxx26 = pp_is_cxx26(pp->options);
    p->c_linkage = p->lang_c ? 1 : 0;

    p->toks.init(&p->tok_arena, pp->out.count + 1);
    p->packs.init(&p->arena);
    p->vtordisps.init(&p->arena);
    p->diag_changes.init(&p->arena);
    p->optimize_changes.init(&p->arena);
    p->ptms.init(&p->arena);
    p->early_members.init(&p->arena);
    p->pragma_unused.init(&p->arena);
    p->lost_captures.init(&p->arena);
    p->class_only_declspecs.init(&p->arena);
    p->vtordisp_value = 0;
    p->vtordisp_depth = 0;
    p->linker_pragmas.init(&p->arena);
    p->segment_pragmas.init(&p->arena);
    p->calls.init(&p->arena, pp->calls.count);
    p->diags.init(&p->arena);
    take_tokens(p, 0);
    p->pp_count = pp->out.count;
    p->decls.init(&p->decl_arena);
    p->scopes.init(&p->scope_arena);
    p->nodes.init(&p->node_arena);
    Node no_node = {};
    p->nodes.push(no_node);
    p->links.init(&p->arena);
    p->names.init(&p->arena, 1 << 16);
    p->name_scopes.init(&p->arena);
    p->template_names.init(&p->arena, 1 << 12);
    p->deferred.init(&p->arena);
    p->at_end.init(&p->arena);
    p->heads.init(&p->arena);
    p->split_log.init(&p->arena);
    p->closer_log.init(&p->arena);
    p->static_asserts.init(&p->arena);
    p->skipped_groups.init(&p->arena);
    p->rivals.init(&p->arena);
    p->tag_uses.init(&p->arena);
    p->odd_forms.init(&p->arena);
    p->bare_bodies.init(&p->arena);
    p->extra_semis.init(&p->arena);
    p->odd_literals.init(&p->arena);
    p->virtual_names.init(&p->arena);
    p->consteval_names.init(&p->arena);
    p->trait_nodes.init(&p->arena);
    p->typedefs.init(&p->arena);
    p->outside_names.init(&p->arena);
    p->unfound_names.init(&p->arena);
    p->late_defaults.init(&p->arena);
    p->guesses.init(&p->arena);
    p->tok_ref.data = push_array_zero<u32>(&p->ref_arena, p->toks.count);
    p->tok_ref.count = p->toks.count;
    p->tok_ref.capacity = p->toks.count;
    p->tok_ref.arena = &p->ref_arena;
    p->syntax.init(&p->arena);
    p->closers.init(&p->arena, 1 << 14);
    p->bounds.init(&p->arena, 1 << 10);
    p->targ_nodes.init(&p->arena, 1 << 12);
    p->requires_clauses.init(&p->arena, 1 << 8);
    p->requires_ends.init(&p->arena, 1 << 8);
    p->decltypes.init(&p->arena, 1 << 8);
    p->knr_lists.init(&p->arena, 1 << 4);
    p->noexcepts.init(&p->arena, 1 << 8);
    p->lambda_scopes.init(&p->arena, 1 << 8);
    Decl none = {};
    p->decls.push(none);
    Scope no_scope = {};
    p->scopes.push(no_scope);
    ScopeLink no_link = {};
    p->links.push(no_link);

    Decl unit = {};
    unit.kind = DeclKind::Namespace;
    unit.flags = kDeclHidden;
    p->global_decl = p->decls.push(unit);
    p->parent = p->global_decl;
    scope_push(p, ScopeKind::Namespace, p->global_decl);
    p->decls.data[p->global_decl].own_scope = p->scope;

    // What the compiler declares before the first line.
    const u32* words = keywords->words;
    declare_hidden(p, DeclKind::Typedef, words[kWord_va_list], p->scope, 0);
    declare_hidden(p, DeclKind::Typedef, words[kWord_ms_va_list], p->scope, 0);
    declare_hidden(p, DeclKind::Typedef, words[kWord_size_t_], p->scope, 0);
    declare_hidden(p, DeclKind::Typedef, words[kWord_nsconst], p->scope, 0);
    declare_hidden(p, DeclKind::Class, words[kWord_type_info], p->scope, 0);
    declare_hidden(p, DeclKind::Class, words[kWord_guid], p->scope, 0);
    declare_hidden(p, DeclKind::ClassTemplate, words[kWord_make_integer_seq], p->scope, 0);
    declare_hidden(p, DeclKind::ClassTemplate, words[kWord_type_pack_element], p->scope, 0);
    declare_hidden(p, DeclKind::ClassTemplate, words[kWord_builtin_common_type], p->scope, 0);
}

void parser_destroy(Parser* p) {
    if (p->arena.base) arena_destroy(&p->arena);
    if (p->tok_arena.base) arena_destroy(&p->tok_arena);
    if (p->ref_arena.base) arena_destroy(&p->ref_arena);
    if (p->decl_arena.base) arena_destroy(&p->decl_arena);
    if (p->node_arena.base) arena_destroy(&p->node_arena);
    if (p->scope_arena.base) arena_destroy(&p->scope_arena);
    *p = {};
}

void parse_token_place(Parser* p, u32 tok, Str* file, u32* line) {
    *file = str_lit("?");
    *line = 0;
    if (tok < p->toks.count) pp_presumed(p->pp, p->toks.data[tok].loc, file, line);
}

// The macro call whose expansion has token `tok`, or null for one written in a file.
static const PpCall* token_macro_call(const Parser* p, u32 tok) {
    // (The end of the file after what is written in it: no macro writes that.)
    if (p->toks.data[tok].kind == Tok::Eof && tok != 0 && (p->toks.data[tok - 1].flags & kPpFileLoc)) return nullptr;
    if (p->toks.data[tok].flags & kPpFileLoc) return nullptr;
    // The last call that starts at the token or before it.
    u32 low = 0, high = p->calls.count;
    while (low < high) {
        u32 mid = (low + high) / 2;
        if (p->calls.data[mid].tok <= tok) low = mid + 1;
        else high = mid;
    }
    return low != 0 ? &p->calls.data[low - 1] : nullptr;
}

// Where token `tok` is written, or where the macro was used whose body has it.
static u32 token_use_loc(const Parser* p, u32 tok) {
    const PpCall* call = token_macro_call(p, tok);
    return call != nullptr ? call->loc : p->toks.data[tok].loc;
}

u32 parse_names_until(const Parser* p, u32 tok) {
    // The last of those bodies that starts at the token or before it.
    u32 low = 0, high = p->at_end.count;
    while (low < high) {
        const u32 mid = (low + high) / 2;
        if (p->at_end.data[mid].tok <= tok)
            low = mid + 1;
        else
            high = mid;
    }
    return low != 0 && tok < p->at_end.data[low - 1].end ? p->toks.count : tok;
}

bool parse_name_still_unfound(Parser* p, const UnfoundName& at) {
    if (p->tok_ref.data[at.tok] != 0) return false;
    // (In "enum class A::E { x = Y };" what A declares is found by semantic analysis.)
    const Scope& in = p->scopes.data[at.scope];
    if (in.kind == ScopeKind::Enum && in.owner != 0 && p->decls.data[in.owner].tok != 0 && p->toks.data[p->decls.data[in.owner].tok - 1].kind == Tok::ColonColon) return false;
    const u32 scope = p->scope;
    p->scope = at.scope;
    const u32 found = lookup_unqualified(p, p->toks.data[at.tok].ident);
    p->scope = scope;
    if (p->lookup_dependent || p->lookup_unseen != 0) return false;
    // (Before "::" a namespace or a class that is declared after it is used. What is not found at all is judged by its name alone.)
    if (p->toks.data[at.tok + 1].kind == Tok::ColonColon) {
        if (found == 0) return false;
        const Decl& q = p->decls.data[found];
        return (q.kind == DeclKind::Namespace || q.kind == DeclKind::Class || q.kind == DeclKind::ClassTemplate) && p->scopes.data[q.scope].kind == ScopeKind::Namespace &&
               q.tok > parse_names_until(p, at.tok) && !(q.flags & (kDeclHidden | kDeclFriend));
    }
    if (at.type != 0) {
        // ("B b; struct B {};": a type of a namespace, declared only further on, or only where it is not looked for, "template <class T> struct S {}; T v;".)
        if (found == 0) return true;
        const Decl& t = p->decls.data[found];
        return (t.kind == DeclKind::Class || t.kind == DeclKind::ClassTemplate || t.kind == DeclKind::Typedef || t.kind == DeclKind::Enum ||
                t.kind == DeclKind::AliasTemplate) &&
               p->scopes.data[t.scope].kind == ScopeKind::Namespace && t.tok > parse_names_until(p, at.tok) &&
               !(t.flags & (kDeclHidden | kDeclFriend));
    }
    if (found == 0) return true;
    // (A variable or an enumerator of a namespace that is declared after it is used; of a class, a member function sees what comes later.)
    const Decl& d = p->decls.data[found];
    return (d.kind == DeclKind::Var || d.kind == DeclKind::Enumerator) && p->scopes.data[d.scope].kind == ScopeKind::Namespace &&
           d.tok > parse_names_until(p, at.tok) && !(d.flags & kDeclHidden);
}

bool parse_token_is_argument(const Parser* p, u32 tok) {
    const PpCall* call = token_macro_call(p, tok);
    const u32 loc = p->toks.data[tok].loc;
    return call != nullptr && loc > call->loc && loc < call->end;
}

u32 parse_token_use_end(const Parser* p, u32 tok) {
    const PpCall* call = token_macro_call(p, tok);
    return call != nullptr ? call->end : p->toks.data[tok].loc;
}

void parse_token_use(Parser* p, u32 tok, Str* file, u32* line) {
    *file = str_lit("?");
    *line = 0;
    if (tok < p->toks.count) pp_presumed(p->pp, token_use_loc(p, tok), file, line);
}

void parse_token_error_place(Parser* p, u32 tok, Str* file, u32* line) {
    if (tok < p->toks.count && parse_token_is_argument(p, tok)) parse_token_place(p, tok, file, line);
    else parse_token_use(p, tok, file, line);
}

Str parse_token_macro_name(Parser* p, u32 tok) {
    const PpCall* call = tok < p->toks.count && !parse_token_is_argument(p, tok) ? token_macro_call(p, tok) : nullptr;
    u32 column = 0;
    if (call == nullptr || !pp_column(p->pp, call->loc, &column) || column == 0) return {};
    const Str line = pp_line_text(p->pp, call->loc);
    u64 end = column - 1;
    while (end < line.len && (line.data[end] == '_' || (line.data[end] >= '0' && line.data[end] <= '9') || ((line.data[end] | 32) >= 'a' && (line.data[end] | 32) <= 'z'))) ++end;
    return end > column - 1 ? Str{line.data + column - 1, end - (column - 1)} : Str{};
}

u32 parse_token_error_loc(const Parser* p, u32 tok) { return parse_token_is_argument(p, tok) ? p->toks.data[tok].loc : token_use_loc(p, tok); }

Str parse_token_use_file(const Parser* p, u32 tok, u32* near) { return tok < p->toks.count ? pp_presumed_file(p->pp, token_use_loc(p, tok), near) : Str{}; }

// ---- tokens ---------------------------------------------------------------------------------

bool fail(Parser* p, const char* message) {
    if (p->tentative != 0) return false;
    ++p->error_count;
    // (At the end of the file one '}' is said to be missing, not one for each block that is open there.)
    if (p->diags.count != 0 && p->toks.data[p->pos].kind == Tok::Eof && p->diags.data[p->diags.count - 1].tok == p->pos && strncmp(message, "expected '}'", 12) == 0 &&
        strncmp(p->diags.data[p->diags.count - 1].message, "expected '}'", 12) == 0)
        return false;
    if (p->diags.count < 32) {
        ParseDiag diag = {p->pos, message};
        p->diags.push(diag);
    }
    return false;
}

bool expect(Parser* p, Tok kind, const char* message) {
    if (eat(p, kind)) return true;
    // ("f(a;)" and "x[1;]": the ';' is the one thing wrong, so it is said and passed over.)
    if ((kind == Tok::RParen || kind == Tok::RSquare || kind == Tok::RBrace) && p->tentative == 0 && at(p, Tok::Semi) && p->toks.data[p->pos + 1].kind == kind) {
        fail(p, kind == Tok::RParen ? "unexpected ';' before ')'" : kind == Tok::RSquare ? "unexpected ';' before ']'" : "unexpected ';' before '}'");
        bump(p);
        bump(p);
        return true;
    }
    fail(p, message);
    // A missing ';' is reported and then taken as there, as clang does, so the rest of the file is still
    // checked. (Not while a tentative parse is looking: there it is only a no.)
    if (kind != Tok::Semi || p->tentative != 0 || p->pretended_semi == p->pos + 1) return false;
    p->pretended_semi = p->pos + 1;
    return true;
}

Mark look_begin(Parser* p) {
    ++p->tentative;
    ++p->stats.tentative_parses;
    return Mark{p->pos, p->split_log.count, p->closer_log.count, p->scope, p->scopes.count, p->links.count, p->no_greater, p->head_first, p->head_count};
}

static void restore_state(Parser* p, const Mark& mark) {
    --p->tentative;
    p->scope = mark.scope;
    // Scopes and links made while looking ahead hold nothing: drop them.
    p->scopes.truncate(mark.scope_count);
    p->links.truncate(mark.link_count);
    p->no_greater = mark.no_greater;
    p->head_first = mark.head_first;
    p->head_count = mark.head_count;
}

void look_end(Parser* p, const Mark& mark) {
    while (p->split_log.count > mark.splits) {
        u32 entry = p->split_log.pop();
        PpToken* t = &p->toks.data[entry >> 8];
        t->kind = static_cast<Tok>(entry & 0xFF);
        t->flags &= static_cast<u16>(~kPpSplitGreater);
        t->loc -= 1;
        t->length += 1;
    }
    // (A template argument list that was read only while looking, "a.Max < b || c > d" tried as
    // "Max<b || c>": semantic analysis is not to find it.)
    while (p->closer_log.count > mark.closers) p->closers.remove(p->closer_log.pop());
    p->pos = mark.pos;
    restore_state(p, mark);
}

void look_keep(Parser* p, const Mark& mark) {
    if (p->tentative == 1) {
        p->split_log.truncate(mark.splits);
        p->closer_log.truncate(mark.closers);
    }
    restore_state(p, mark);
}

// After "asm": whether GNU's form follows, "asm volatile("...")".
bool at_gnu_asm(const Parser* p) {
    u32 i = 0;
    while (kw_of(peek(p, i)) == Kw::volatile_ || kw_of(peek(p, i)) == Kw::inline_ || kw_of(peek(p, i)) == Kw::goto_) ++i;
    return peek(p, i).kind == Tok::LParen;
}

// After "__asm", steps over Microsoft's form: "{ instructions }", or one line of them, which ends with the line, at the
// next "__asm" or at the '}' of the block it sits in. A ';' starts a comment that ends with its line, whatever is in it.
bool skip_ms_asm(Parser* p) {
    bool braces = at(p, Tok::LBrace);
    if (!braces && (at(p, Tok::RBrace) || at(p, Tok::Eof) || (cur(p).flags & kTokStartOfLine))) return false;
    u32 depth = 0;
    bool comment = false;
    for (bool first = true;; first = false) {
        if (at(p, Tok::Eof)) return !braces;
        if (!first && (cur(p).flags & kTokStartOfLine)) {
            if (!braces) return true;
            comment = false;
        }
        if (!comment) {
            if (at(p, Tok::Semi)) {
                comment = true;
            } else if (at(p, Tok::LBrace)) {
                ++depth;
            } else if (at(p, Tok::RBrace)) {
                if (depth == 0) return true;
                if (--depth == 0 && braces) {
                    bump(p);
                    return true;
                }
            } else if (!braces && at_kw(p, Kw::asm_)) {
                return true;
            }
        }
        bump(p);
    }
}

// Whether a ')' follows soon that closes the '(' still open at the '}' here: then the brace is a stray one, "if (} <= x) {",
// which ends nothing.
static bool closes_after_brace(const Parser* p) {
    u32 open = 1;
    for (u32 i = p->pos + 1; i < p->pos + 40 && i < p->toks.count; ++i) {
        const Tok kind = p->toks.data[i].kind;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::Eof) return false;
        if (kind == Tok::LParen) ++open;
        if (kind == Tok::RParen && --open == 0) return true;
    }
    return false;
}

bool skip_balanced(Parser* p) {
    u32 depth = 0;
    u64 braces = 0;  // of the last 64 brackets open, a bit for each, the innermost lowest: set for a '{'
    bool told = true;  // whether `braces` has them all: deeper than that, every closer is taken to match
    for (;;) {
        told = told && depth <= 64;
        if (depth != 0 && at_kw(p, Kw::asm_)) {
            bump(p);
            if (!at_gnu_asm(p) && !skip_ms_asm(p)) return false;
            continue;
        }
        switch (tk(p)) {
            case Tok::LParen:
            case Tok::LSquare: ++depth; braces <<= 1; break;
            case Tok::LBrace: ++depth; braces = braces << 1 | 1; break;
            // (In code that parses every closer matches. One that does not is taken as clang takes it, so that one
            // mistake does not move the end of every body around it: a ')' or ']' where a '{' is open closes nothing,
            // and a '}' where a '(' is open ends the block it was in, unless its ')' follows.)
            case Tok::RParen:
            case Tok::RSquare:
                if (depth == 0) return false;
                if (told && (braces & 1)) break;
                --depth;
                braces >>= 1;
                break;
            case Tok::RBrace:
                if (depth != 0 && told && !(braces & 1)) {
                    if (closes_after_brace(p)) break;
                    for (; depth != 0 && !(braces & 1); braces >>= 1) --depth;
                }
                if (depth == 0) return false;
                --depth;
                braces >>= 1;
                break;
            case Tok::Eof: return false;
            default: break;
        }
        bump(p);
        if (depth == 0) return true;
    }
}

bool at_greater(const Parser* p) {
    Tok kind = tk(p);
    return kind == Tok::Greater || kind == Tok::GreaterGreater || kind == Tok::GreaterEqual || kind == Tok::GreaterGreaterEqual;
}

bool close_angle(Parser* p) {
    PpToken* t = &p->toks.data[p->pos];
    Tok rest = Tok::None;
    switch (t->kind) {
        case Tok::Greater: bump(p); return true;
        case Tok::GreaterGreater: rest = Tok::Greater; break;
        case Tok::GreaterEqual: rest = Tok::Equal; break;
        case Tok::GreaterGreaterEqual: rest = Tok::GreaterEqual; break;
        default: return fail(p, "expected '>'");
    }
    if (p->tentative != 0) p->split_log.push((p->pos << 8) | static_cast<u32>(t->kind));
    if (t->kind == Tok::GreaterGreater) t->flags |= kPpSplitGreater;  // (see angles_closed)
    t->kind = rest;
    t->loc += 1;
    t->length -= 1;
    return true;
}

// alignas(...) at the current token: its operand is parsed, so semantic analysis can evaluate
// it, and kept in Parser::bounds under the alignas token. Looked at first, so that an operand
// this cannot parse is only stepped over, as it was before.
static bool number_is_alignment(Str digits, u64 most);
static bool parse_alignas(Parser* p) {
    if (p->tentative != 0 || peek(p).kind != Tok::LParen) return false;
    u32 keyword = p->pos;
    Mark mark = look_begin(p);
    bump(p);
    bump(p);
    bool is_type = parse_type_id(p, DeclCtx::TypeId) && (at(p, Tok::RParen) || at(p, Tok::Ellipsis));
    look_end(p, mark);
    bool is_value = false;
    if (!is_type) {
        mark = look_begin(p);
        bump(p);
        bump(p);
        is_value = parse_constant_expression(p) && (at(p, Tok::RParen) || at(p, Tok::Ellipsis));
        look_end(p, mark);
    }
    if (!is_type && !is_value) return false;
    bump(p);
    bump(p);
    u32 saved = nest_begin(p);
    u32 first = p->pos;
    p->node = 0;
    bool ok = is_type ? parse_type_id(p, DeclCtx::TypeId) : parse_constant_expression(p);
    u32 node = is_type ? node_type(p, first) : p->node;
    nest_end(p, saved);
    eat(p, Tok::Ellipsis);
    // ("alignas(3)" and "alignas(-4)": a number alone that is no alignment.)
    if (ok && is_value) {
        const bool negated = p->toks.data[first].kind == Tok::Minus && first + 1 < p->pos && p->toks.data[first + 1].kind == Tok::Number && p->toks.data[first + 2].kind == Tok::RParen;
        const bool alone = p->toks.data[first].kind == Tok::Number && p->toks.data[first + 1].kind == Tok::RParen;
        if (negated || (alone && !number_is_alignment(pp_spelling(p->pp, &p->arena, p->toks.data[first]), 8192))) {
            const u32 saved_pos = p->pos;
            p->pos = first;
            fail(p, "the requested alignment is not a power of two, or is too large");
            p->pos = saved_pos;
        }
    }
    // Once committed, the tokens are taken whatever happens: the look ahead said they parse.
    if (ok && expect(p, Tok::RParen, "expected ')' after alignas") && node != 0) p->bounds.put(keyword, node);
    return true;
}

// How many arguments an attribute takes, for the ones whose count is fixed (by Attr.td). Names
// without underscores around them; max 255 means any number.
struct AttrArity {
    const char* name;
    u8 min;
    u8 max;
};

static constexpr AttrArity kAttrArity[] = {
    // takes no arguments
    {"align", 1, 1}, {"noreturn", 0, 0}, {"cdecl", 0, 0}, {"fastcall", 0, 0}, {"stdcall", 0, 0}, {"thiscall", 0, 0}, {"vectorcall", 0, 0},
    {"noinline", 0, 0}, {"malloc", 0, 0}, {"nomerge", 0, 0}, {"always_inline", 0, 0}, {"unused", 0, 0}, {"loader_uninitialized", 0, 0},
    {"mig_server_routine", 0, 0}, {"nocf_check", 0, 0}, {"internal_linkage", 0, 0}, {"xray_always_instrument", 0, 0},
    {"xray_never_instrument", 0, 0}, {"flatten", 0, 0}, {"no_speculative_load_hardening", 0, 0}, {"no_split_stack", 0, 0},
    {"speculative_load_hardening", 0, 0}, {"guarded_var", 0, 0}, {"pt_guarded_var", 0, 0}, {"const", 0, 0},
    {"nothrow", 0, 0}, {"used", 0, 0}, {"weak", 0, 0}, {"disable_tail_calls", 0, 0}, {"leaf", 0, 0},
    {"maybe_undef", 0, 0}, {"naked", 0, 0}, {"nodebug", 0, 0}, {"noduplicate", 0, 0}, {"not_tail_called", 0, 0},
    {"returns_twice", 0, 0}, {"standalone_debug", 0, 0}, {"pure", 0, 0}, {"hot", 0, 0}, {"cold", 0, 0}, {"packed", 0, 0},
    {"transparent_union", 0, 0}, {"may_alias", 0, 0}, {"optnone", 0, 0}, {"minsize", 0, 0}, {"no_instrument_function", 0, 0},
    {"no_caller_saved_registers", 0, 0}, {"no_stack_protector", 0, 0}, {"noescape", 0, 0}, {"returns_nonnull", 0, 0},
    {"ms_abi", 0, 0}, {"sysv_abi", 0, 0}, {"fallthrough", 0, 0}, {"musttail", 0, 0}, {"lifetimebound", 0, 0},
    {"maybe_unused", 0, 0}, {"trivial_abi", 0, 0}, {"empty_bases", 0, 0}, {"uninitialized", 0, 0}, {"likely", 0, 0}, {"unlikely", 0, 0}, {"carries_dependency", 0, 0},
    {"os_consumed", 0, 0}, {"os_returns_retained", 0, 0}, {"os_returns_not_retained", 0, 0}, {"os_consumes_this", 0, 0},
    {"selectany", 0, 0},
    // takes at most one (GNU's own "__attribute__((deprecated(message, replacement)))" takes two)
    {"deprecated", 0, 1}, {"nodiscard", 0, 1}, {"unavailable", 0, 1}, {"sentinel", 0, 2}, {"aligned", 0, 1},
    // takes exactly one argument
    {"pcs", 1, 1}, {"alloc_align", 1, 1}, {"cleanup", 1, 1}, {"btf_decl_tag", 1, 1}, {"btf_type_tag", 1, 1},
    {"guarded_by", 1, 1}, {"pt_guarded_by", 1, 1}, {"lock_returned", 1, 1}, {"enforce_tcb", 1, 1},
    {"enforce_tcb_leaf", 1, 1}, {"preferred_type", 1, 1}, {"regparm", 1, 1}, {"tls_model", 1, 1},
    {"enum_extensibility", 1, 1}, {"init_priority", 1, 1}, {"section", 1, 1}, {"alias", 1, 1}, {"visibility", 1, 1},
    {"mode", 1, 1}, {"vector_size", 1, 1}, {"ext_vector_type", 1, 1}, {"format_arg", 1, 1}, {"error", 1, 1},
    {"warning", 1, 1}, {"pass_object_size", 1, 1}, {"pass_dynamic_object_size", 1, 1}, {"min_vector_width", 1, 1},
    {"capability", 1, 1}, {"shared_capability", 1, 1}, {"set_typestate", 1, 1}, {"test_typestate", 1, 1},
    {"acquire_handle", 1, 1},
    // takes at least one
    {"annotate", 1, 255}, {"annotate_type", 1, 255}, {"acquired_after", 1, 255}, {"acquired_before", 1, 255},
    {"alloc_size", 1, 2}, {"assume_aligned", 1, 2}, {"requires_capability", 1, 255},
    {"requires_shared_capability", 1, 255}, {"callable_when", 1, 255}, {"locks_excluded", 1, 255},
    {"exclusive_locks_required", 1, 255}, {"shared_locks_required", 1, 255}, {"no_sanitize", 1, 255},
};
static constexpr auto kAttrArityLengths = name_lengths(kAttrArity);

// Whether every argument of the attribute is a string literal in Attr.td.
static bool attribute_takes_strings(Str name) {
    return str_eq(name, str_lit("alias")) || str_eq(name, str_lit("section")) || str_eq(name, str_lit("visibility")) ||
           str_eq(name, str_lit("tls_model")) || str_eq(name, str_lit("deprecated")) || str_eq(name, str_lit("nodiscard")) || str_eq(name, str_lit("unavailable")) || str_eq(name, str_lit("warning")) || str_eq(name, str_lit("error"));
}

// Whether a number written as an alignment is one: a power of two no larger than `most` (0 is left
// to mean the default). "alignas" and __declspec(align) take 8192, the most an object file for
// Windows can ask for; GNU's "aligned" is let pass to 2^32, which clang refuses for Windows too but takes for other targets.
static bool number_is_alignment(Str digits, u64 most) {
    u64 base = 10;
    u64 i = 0;
    if (digits.len > 1 && digits.data[0] == '0') {
        char second = digits.data[1];
        base = second == 'x' || second == 'X' ? 16 : second == 'b' || second == 'B' ? 2 : 8;
        i = base == 8 ? 1 : 2;
    }
    u64 value = 0;
    for (; i < digits.len; ++i) {
        char c = digits.data[i];
        if (c == '\'') continue;
        u64 digit = c >= '0' && c <= '9' ? u64(c - '0') : c >= 'a' && c <= 'f' ? u64(c - 'a' + 10) : c >= 'A' && c <= 'F' ? u64(c - 'A' + 10) : base;
        if (digit >= base) break;  // (the suffix)
        if (value <= most) value = value * base + digit;
    }
    return value <= most && (value & (value - 1)) == 0;
}

static bool is_underscored(Str s) { return s.len > 4 && s.data[0] == '_' && s.data[1] == '_' && s.data[s.len - 1] == '_' && s.data[s.len - 2] == '_'; }

// Whether clang may know the attribute at `name_tok` of a "[[ ]]": one of a vendor's scope it has, or one of the
// standard's. (Of a scope it has, every name is taken as known. clang-cl ignores "no_unique_address", and says so.)
static bool attribute_is_known(Parser* p, bool scoped, u32 name_tok, Str name) {
    static const char* const kScopes[] = {"gnu", "__gnu__", "clang", "_Clang", "__clang__", "msvc", "gsl", "omp", "riscv", "sycl", "intel", "vk", "hlsl"};
    static const char* const kStandard[] = {"noreturn", "_Noreturn", "carries_dependency", "deprecated", "fallthrough", "likely", "unlikely", "maybe_unused", "nodiscard",
                                            "assume", "indeterminate"};
    if (scoped) {
        const Str scope = pp_spelling(p->pp, &p->arena, p->toks.data[name_tok - 2]);
        for (const char* known : kScopes) {
            if (str_eq(scope, str_from_cstr(known))) return true;
        }
        return false;
    }
    if (name.len > 4 && name.data[0] == '_' && name.data[1] == '_') name = Str{name.data + 2, name.len - 4};
    for (const char* known : kStandard) {
        if (str_eq(name, str_from_cstr(known))) return true;
    }
    return false;
}

// Every name clang 20 has an "__attribute__" of on x86_64 Windows (what __has_attribute says yes to), in order.
static const char* const kGnuAttributes[] = {
    "NSObject", "__const", "aarch64_sve_pcs", "aarch64_vector_pcs", "abi_tag", "acquire_capability", "acquire_handle", "acquire_shared_capability", "acquired_after",
    "acquired_before", "address_space", "alias", "align_value", "aligned", "alloc_align", "alloc_size", "allocating", "always_destroy", "always_inline",
    "amdgpu_flat_work_group_size", "amdgpu_kernel", "amdgpu_max_num_work_groups", "amdgpu_num_sgpr", "amdgpu_num_vgpr", "amdgpu_waves_per_eu", "analyzer_noreturn",
    "annotate", "argument_with_type_tag", "arm_sve_vector_bits", "artificial", "assert_capability", "assert_exclusive_lock", "assert_shared_capability",
    "assert_shared_lock", "assume", "assume_aligned", "availability", "available_only_in_default_eval_method", "blocking", "blocks", "bounded", "btf_decl_tag",
    "btf_type_tag", "callable_when", "callback", "called_once", "capability", "carries_dependency", "cdecl", "cf_audited_transfer", "cf_consumed",
    "cf_returns_not_retained", "cf_returns_retained", "cf_unknown_transfer", "cfi_canonical_jump_table", "clang_builtin_alias", "cleanup", "clspv_libclc_builtin",
    "code_align", "cold", "common", "const", "constant", "constructor", "consumable", "consumable_auto_cast_state", "consumable_set_state_on_read", "convergent",
    "coro_await_elidable", "coro_await_elidable_argument", "coro_disable_lifetimebound", "coro_lifetimebound", "coro_only_destroy_when_complete", "coro_return_type",
    "coro_wrapper", "counted_by", "counted_by_or_null", "cpu_dispatch", "cpu_specific", "cudart_builtin", "deprecated", "destructor", "device", "device_builtin",
    "device_builtin_surface_type", "device_builtin_texture_type", "diagnose_as_builtin", "diagnose_if", "disable_sanitizer_instrumentation", "disable_tail_calls",
    "dllexport", "dllimport", "enable_if", "enforce_read_only_placement", "enforce_tcb", "enforce_tcb_leaf", "enum_extensibility", "error",
    "exclude_from_explicit_instantiation", "exclusive_lock_function", "exclusive_locks_required", "exclusive_trylock_function", "ext_vector_type",
    "external_source_symbol", "fallthrough", "fastcall", "flag_enum", "flatten", "force_align_arg_pointer", "format", "format_arg", "function_return", "global",
    "gnu_inline", "grid_constant", "guard", "guarded_by", "guarded_var", "host", "hot", "ibaction", "iboutlet", "iboutletcollection", "init_priority", "intel_ocl_bicc",
    "intel_reqd_sub_group_size", "internal_linkage", "launch_bounds", "leaf", "lifetime_capture_by", "lifetimebound", "loader_uninitialized", "lock_returned", "lockable",
    "locks_excluded", "lto_visibility_public", "m68k_rtd", "malloc", "managed", "matrix_type", "may_alias", "maybe_undef", "mig_server_routine", "min_vector_width",
    "minsize", "mode", "ms_abi", "ms_struct", "musttail", "naked", "neon_polyvector_type", "neon_vector_type", "no_address_safety_analysis", "no_builtin",
    "no_caller_saved_registers", "no_destroy", "no_instrument_function", "no_profile_instrument_function", "no_randomize_layout", "no_sanitize", "no_sanitize_address",
    "no_sanitize_memory", "no_sanitize_thread", "no_specializations", "no_speculative_load_hardening", "no_split_stack", "no_stack_protector",
    "no_thread_safety_analysis", "nocf_check", "nocommon", "noconvergent", "nodebug", "noderef", "noduplicate", "noescape", "noinline", "nomerge", "nonallocating",
    "nonblocking", "nonnull", "noreturn", "nosvm", "not_tail_called", "nothrow", "nouwtable", "ns_consumed", "ns_consumes_self", "ns_error_domain",
    "ns_returns_autoreleased", "ns_returns_not_retained", "ns_returns_retained", "nv_weak", "objc_arc_weak_reference_unavailable", "objc_boxable", "objc_bridge",
    "objc_bridge_mutable", "objc_bridge_related", "objc_class_stub", "objc_designated_initializer", "objc_direct", "objc_direct_members", "objc_exception",
    "objc_externally_retained", "objc_gc", "objc_independent_class", "objc_method_family", "objc_non_runtime_protocol", "objc_nonlazy_class", "objc_ownership",
    "objc_precise_lifetime", "objc_protocol_requires_explicit_implementation", "objc_requires_property_definitions", "objc_requires_super", "objc_returns_inner_pointer",
    "objc_root_class", "objc_runtime_name", "objc_runtime_visible", "objc_subclassing_restricted", "opencl_constant", "opencl_generic", "opencl_global",
    "opencl_global_device", "opencl_global_host", "opencl_local", "opencl_private", "opencl_unroll_hint", "optnone", "os_consumed", "os_consumes_this",
    "os_returns_not_retained", "os_returns_retained", "os_returns_retained_on_non_zero", "os_returns_retained_on_zero", "overloadable", "ownership_holds",
    "ownership_returns", "ownership_takes", "packed", "param_typestate", "pascal", "pass_dynamic_object_size", "pass_object_size", "patchable_function_entry", "pcs",
    "pointer_with_type_tag", "preferred_name", "preferred_type", "preserve_all", "preserve_most", "preserve_none", "pt_guarded_by", "pt_guarded_var",
    "ptrauth_vtable_pointer", "pure", "randomize_layout", "regcall", "regparm", "reinitializes", "release_capability", "release_generic_capability", "release_handle",
    "release_shared_capability", "reqd_work_group_size", "require_constant_initialization", "require_explicit_initialization", "requires_capability",
    "requires_shared_capability", "retain", "return_typestate", "returns_nonnull", "returns_twice", "riscv_rvv_vector_bits", "scoped_lockable", "section", "selectany",
    "sentinel", "set_typestate", "shared", "shared_capability", "shared_lock_function", "shared_locks_required", "shared_trylock_function", "sized_by",
    "sized_by_or_null", "speculative_load_hardening", "standalone_debug", "stdcall", "suppress", "swift_async", "swift_async_context", "swift_async_error",
    "swift_async_name", "swift_attr", "swift_bridge", "swift_bridged_typedef", "swift_context", "swift_error", "swift_error_result", "swift_indirect_result",
    "swift_name", "swift_newtype", "swift_objc_members", "swift_private", "swift_wrapper", "swiftasynccall", "swiftcall", "sycl_kernel", "sycl_kernel_entry_point",
    "sycl_special_class", "sysv_abi", "target", "target_clones", "test_typestate", "thiscall", "tls_model", "transparent_union", "trivial_abi", "try_acquire_capability",
    "try_acquire_shared_capability", "type_tag_for_datatype", "type_visibility", "unavailable", "uninitialized", "unlock_function", "unsafe_buffer_usage", "unused",
    "use_handle", "used", "using_if_exists", "vec_type_hint", "vecreturn", "vector_size", "vectorcall", "visibility", "warn_unused", "warn_unused_result", "warning",
    "weak", "weak_import", "weakref", "work_group_size_hint", "xray_always_instrument", "xray_log_args", "xray_never_instrument", "zero_call_used_regs",
};

static bool gnu_attribute_is_known(Parser* p, u32 ident, Str name) {
    u32* const seen = &p->known_gnu_attributes[ident & 63];
    if (*seen == ident && ident != 0) return true;
    if (is_underscored(name)) name = Str{name.data + 2, name.len - 4};
    u32 low = 0, high = static_cast<u32>(sizeof(kGnuAttributes) / sizeof(kGnuAttributes[0]));
    while (low < high) {
        const u32 middle = (low + high) / 2;
        const Str known = str_from_cstr(kGnuAttributes[middle]);
        const int order = std::memcmp(known.data, name.data, min_of<u64>(known.len, name.len));
        if (order == 0 && known.len == name.len) {
            *seen = ident;
            return true;
        }
        if (order < 0 || (order == 0 && known.len < name.len)) low = middle + 1;
        else high = middle;
    }
    return false;
}

// The tokens [first, last) are an attribute list ("a, gnu::b(1, 2)", the inside of [[ ]] or of
// __attribute__(( ))): reports one whose argument count is not what the attribute takes. Only
// names this knows are looked at, and only in the spellings clang gives them.
static void check_attribute_list(Parser* p, u32 first, u32 last, bool brackets, bool gnu = false) {
    if (p->tentative != 0) return;
    u32 i = first;
    while (i < last) {
        u32 name_tok = i;
        bool scoped = false;
        bool known_scope = false;
        PpToken t = p->toks.data[i];
        if (t.kind == Tok::Comma) {
            ++i;
            continue;
        }
        // ("__attribute__((&unused))": an item of the list begins with its name.)
        if (!(t.kind == Tok::Identifier)) {
            if (t.kind == Tok::Amp || t.kind == Tok::Star || t.kind == Tok::Exclaim || t.kind == Tok::Minus) {
                const u32 saved = p->pos;
                p->pos = i;
                fail(p, "expected an attribute's name");
                p->pos = saved;
            }
            return;
        }
        Str name = pp_spelling(p->pp, &p->arena, t);
        if (brackets && str_eq(name, str_lit("using"))) return;
        if (i + 2 < last && p->toks.data[i + 1].kind == Tok::ColonColon && p->toks.data[i + 2].kind == Tok::Identifier) {
            Str scope = pp_spelling(p->pp, &p->arena, t);
            known_scope = str_eq(scope, str_lit("gnu")) || str_eq(scope, str_lit("clang")) || str_eq(scope, str_lit("__gnu__")) ||
                          str_eq(scope, str_lit("__clang__")) || str_eq(scope, str_lit("msvc"));
            scoped = true;
            i += 2;
            name_tok = i;
            name = pp_spelling(p->pp, &p->arena, p->toks.data[i]);
        }
        if (gnu ? kw_of(t) == Kw::none && !gnu_attribute_is_known(p, p->toks.data[name_tok].ident, name) : brackets && !p->lang_c && !attribute_is_known(p, scoped, name_tok, name)) {
            bool noted = false;
            for (u32 k = 0; k < p->unknown_attribute_count && !noted; ++k) noted = p->unknown_attributes[k] == name_tok;
            if (!noted && p->unknown_attribute_count < 64) p->unknown_attributes[p->unknown_attribute_count++] = name_tok;
        }
        ++i;
        u32 count = 0;
        bool has_args = false;
        u32 not_string = 0;  // the first argument that does not start with a string literal, parentheses aside
        u32 first_argument = 0;  // the first token of the first argument, parentheses aside
        bool judged = false;
        if (i < last && p->toks.data[i].kind == Tok::LParen) {
            has_args = true;
            u32 depth = 0;
            bool any = false;
            for (; i < last; ++i) {
                Tok k = p->toks.data[i].kind;
                if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) {
                    if (++depth == 1) continue;
                } else if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) {
                    if (--depth == 0) {
                        ++i;
                        break;
                    }
                } else if (k == Tok::Comma && depth == 1) {
                    ++count;
                    any = false;
                    judged = false;
                    continue;
                }
                if (!judged && k != Tok::LParen) {
                    judged = true;
                    if (first_argument == 0) first_argument = i;
                    if (not_string == 0 && (k < Tok::StringLiteral || k > Tok::Utf32StringLiteral)) not_string = i;
                }
                any = true;
            }
            if (any) ++count;
        }
        if (is_underscored(name)) {
            name.data += 2;
            name.len -= 4;
        }
        // Unscoped inside [[ ]] are the standard attributes only.
        bool standard = str_eq(name, str_lit("noreturn")) || str_eq(name, str_lit("fallthrough")) || str_eq(name, str_lit("maybe_unused")) ||
                        str_eq(name, str_lit("likely")) || str_eq(name, str_lit("unlikely")) || str_eq(name, str_lit("carries_dependency")) ||
                        str_eq(name, str_lit("deprecated")) || str_eq(name, str_lit("nodiscard"));
        // (GNU's takes what to write instead as a second argument; MSVC's "__declspec" does not.)
        bool replacement = !brackets && str_eq(name, str_lit("deprecated")) && !(first >= 2 && kw_of(p->toks.data[first - 2]) == Kw::declspec);
        if (brackets && !scoped && count > 1 && str_eq(name, str_lit("assume"))) {
            const u32 saved = p->pos;
            p->pos = name_tok;
            fail(p, "use of this expression in an 'assume' attribute requires parentheses");
            p->pos = saved;
        }
        // ("aligned("s")", "aligned(1.5)", "aligned({})": an alignment is a whole number.)
        if ((scoped ? known_scope : !brackets) && count == 1 && first_argument != 0 && str_eq(name, str_lit("aligned"))) {
            const PpToken& value = p->toks.data[first_argument];
            const bool alone = p->toks.data[first_argument + 1].kind == Tok::RParen;
            bool wrong = value.kind == Tok::LBrace || (alone && value.kind >= Tok::StringLiteral && value.kind <= Tok::Utf32StringLiteral);
            if (alone && value.kind == Tok::Number) {
                const Str written = pp_spelling(p->pp, &p->arena, value);
                for (u32 c = 0; c < written.len; ++c) wrong = wrong || written.data[c] == '.';
            }
            if (wrong) {
                const u32 saved = p->pos;
                p->pos = first_argument;
                fail(p, "'aligned' attribute requires integer constant");
                p->pos = saved;
            }
        }
        if (scoped ? known_scope : (!brackets || standard)) {
            for (u32 at = 0; at < sizeof(kAttrArity) / sizeof(kAttrArity[0]); ++at) {
                const AttrArity& a = kAttrArity[at];
                if (!str_eq(name, Str{a.name, kAttrArityLengths.of[at]})) continue;
                u32 saved = p->pos;
                if (count < a.min || count > a.max + (replacement ? 1u : 0u)) {
                    p->pos = name_tok;
                    fail(p, has_args || a.min == 0 ? "attribute has the wrong number of arguments" : "attribute needs arguments");
                } else if (not_string != 0 && (attribute_takes_strings(name) || (str_eq(name, str_lit("annotate")) && not_string == first_argument))) {
                    p->pos = not_string;
                    fail(p, "the argument of this attribute must be a string literal");
                }
                if ((str_eq(name, str_lit("aligned")) || (!brackets && str_eq(name, str_lit("align")))) && count == 1 && not_string != 0 && p->toks.data[not_string].kind == Tok::Number &&
                    p->toks.data[not_string + 1].kind == Tok::RParen && p->toks.data[not_string - 1].kind == Tok::LParen && p->toks.data[not_string - 2].kind == Tok::Identifier && !number_is_alignment(pp_spelling(p->pp, &p->arena, p->toks.data[not_string]), str_eq(name, str_lit("align")) ? 8192 : 0x100000000ull)) {
                    p->pos = not_string;
                    fail(p, "the requested alignment is not a power of two, or is too large");
                }
                p->pos = saved;
                break;
            }
        }
        // ("[[omp.directive]]", "[[gnu->noipa]]": after an item's name and arguments comes the next.)
        if (brackets && i < last && (p->toks.data[i].kind == Tok::Period || p->toks.data[i].kind == Tok::Arrow)) {
            const u32 saved = p->pos;
            p->pos = i;
            fail(p, "expected ','");
            p->pos = saved;
        }
        // Skip to the next item: past a pack "..." and the comma.
        while (i < last && p->toks.data[i].kind != Tok::Comma) ++i;
        if (i < last) ++i;
    }
}

static void parse_aligned_operands(Parser* p, u32 first, u32 last);

// Whether the token names GNU's attributes, "gnu" of "[[gnu::packed]]".
static bool is_gnu_scope(Parser* p, u32 tok) {
    if (p->toks.data[tok].kind != Tok::Identifier) return false;
    Str name = pp_spelling(p->pp, &p->arena, p->toks.data[tok]);
    return str_eq(name, str_lit("gnu")) || str_eq(name, str_lit("__gnu__"));
}

// "[[gnu::aligned(16), gnu::packed]]" at [start, end) is made into "__attribute__((aligned(16), , packed))", which means the
// same and is what everything after this looks for; a "," takes the place of each token that is left over (an empty item is
// allowed). The names of other kinds in such a list are written so as well, "[[deprecated, gnu::packed]]". False, with nothing
// changed, for a list that has none of GNU's names or one of msvc's, and for one after a type's name
// ("int [[gnu::aligned(16)]] x"), which is of the type and not of what is declared.
static bool gnu_brackets_to_attribute(Parser* p, u32 start, u32 end) {
    PpToken* t = p->toks.data;
    if (p->tentative != 0 || end < start + 7 || end >= p->toks.count) return false;
    const bool with_using = kw_of(t[start + 2]) == Kw::using_ && is_gnu_scope(p, start + 3) && t[start + 4].kind == Tok::Colon;
    u32 first_gnu = with_using ? start + 3 : 0;
    u32 depth = 0;
    for (u32 i = start + 2; i < end - 2 && !with_using; ++i) {
        Tok k = t[i].kind;
        if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++depth;
        else if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --depth;
        else if (k == Tok::ColonColon && depth == 0) {
            if (is_gnu_scope(p, i - 1)) {
                if (first_gnu == 0) first_gnu = i - 1;
            } else if (!str_eq(pp_spelling(p->pp, &p->arena, t[i - 1]), str_lit("clang"))) {
                return false;
            }
        }
    }
    if (first_gnu == 0) return false;
    const PpToken after = t[end];
    bool names_next = after.kind == Tok::Star || after.kind == Tok::Amp || after.kind == Tok::AmpAmp || (after.kind == Tok::Identifier && after.reserved == 0);
    if (names_next && start > 0) {
        Kw k = kw_of(t[start - 1]);
        Tok before = t[start - 1].kind;
        bool class_key = k == Kw::struct_ || k == Kw::class_ || k == Kw::union_ || k == Kw::enum_ || k == Kw::else_ || k == Kw::do_;
        if ((before == Tok::Identifier && !class_key) || before == Tok::Star || before == Tok::Amp || before == Tok::AmpAmp) return false;
    }
    depth = 0;
    for (u32 i = start + 2; i < end - 2; ++i) {
        Tok k = t[i].kind;
        if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++depth;
        else if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --depth;
        else if (depth == 0 && (k == Tok::ColonColon || k == Tok::Colon)) t[i - 1].kind = t[i].kind = Tok::Comma;
    }
    if (with_using) t[start + 2].kind = Tok::Comma;
    // (One more token stands before the first item than two brackets are: what was GNU's first scope makes room for it.)
    for (u32 i = first_gnu; i > start + 2; --i) t[i] = t[i - 1];
    t[start].kind = Tok::Identifier;
    t[start].reserved = static_cast<u8>(Kw::attribute);
    t[start + 1].kind = Tok::LParen;
    t[start + 2].kind = Tok::LParen;
    t[end - 2].kind = Tok::RParen;
    t[end - 1].kind = Tok::RParen;
    return true;
}

// Notes a "property(get=..., put=...)" among the tokens [first, end) of a __declspec's parentheses.
// Or, alone in them, a word that is of classes only.
static void note_property_clause(Parser* p, u32 first, u32 end) {
    if (first + 3 == end) {
        const PpToken& word = p->toks.data[first + 1];
        if (word.kind == Tok::Identifier && (word.flags & kPpFileLoc) &&
            (word.ident == p->keywords->words[kWord_novtable] || word.ident == p->keywords->words[kWord_empty_bases])) p->class_only_declspecs.push(first + 1);
        return;
    }
    for (u32 i = first + 1; i + 1 < end; ++i) {
        const PpToken& t = p->toks.data[i];
        if (t.kind == Tok::Identifier && t.ident == p->keywords->words[kWord_property] && p->toks.data[i + 1].kind == Tok::LParen) {
            p->property_clause = i;
            p->has_properties = 1;
        }
    }
}

// Notes whether "likely" or "unlikely" is an item of the "[[ ]]" list in the tokens [start, end).
static void note_likelihood(Parser* p, u32 start, u32 end, u32* seen) {
    for (u32 i = start + 2; i + 2 < end; ++i) {
        const PpToken& t = p->toks.data[i];
        const Tok before = p->toks.data[i - 1].kind;
        const Tok after = p->toks.data[i + 1].kind;
        if (t.kind != Tok::Identifier || (before != Tok::LSquare && before != Tok::Comma) || (after != Tok::RSquare && after != Tok::Comma)) continue;
        Str name = pp_spelling(p->pp, &p->arena, t);
        if (str_eq(name, str_lit("likely"))) *seen |= 1;
        if (str_eq(name, str_lit("unlikely"))) *seen |= 2;
    }
}

bool skip_attributes_here(Parser* p) {
    bool any = false;
    u32 likelihood = 0;
    for (;;) {
        if (at(p, Tok::LSquare) && peek(p).kind == Tok::LSquare) {
            u32 start = p->pos;
            if (!skip_balanced(p)) return any;
            if (p->pos >= start + 4 && is_ident(p->toks.data[start + 2]) && p->toks.data[start + 3].kind == Tok::LParen) p->odd_forms.push(start);
            if (p->pos >= start + 4) check_attribute_list(p, start + 2, p->pos - 2, true);
            // ("[[...]]" has no attribute to expand, and "[[gnu::aligned(alignof(double)]])" closes a bracket that another opened.)
            if (p->tentative == 0 && p->pos >= start + 4) {
                Tok open[32] = {};
                u32 depth = 0;
                bool crossed = p->toks.data[start + 2].kind == Tok::Ellipsis;
                for (u32 i = start; i < p->pos && !crossed; ++i) {
                    const Tok k = p->toks.data[i].kind;
                    if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) {
                        if (depth == 32) break;
                        open[depth++] = k;
                    } else if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) {
                        const Tok wanted = k == Tok::RParen ? Tok::LParen : k == Tok::RSquare ? Tok::LSquare : Tok::LBrace;
                        crossed = depth == 0 || open[--depth] != wanted;
                    }
                }
                if (crossed) {
                    const u32 saved = p->pos;
                    p->pos = start;
                    fail(p, "the brackets of this attribute list do not match, or it names no attribute");
                    p->pos = saved;
                }
            }
            if (p->tentative == 0 && likelihood != 3) {
                note_likelihood(p, start, p->pos, &likelihood);
                if (likelihood == 3) {
                    const u32 saved = p->pos;
                    p->pos = start;
                    fail(p, "'likely' and 'unlikely' cannot both be written on one statement");
                    p->pos = saved;
                }
            }
            if (gnu_brackets_to_attribute(p, start, p->pos)) parse_aligned_operands(p, start + 3, p->pos - 2);
        } else if (at_kw(p, Kw::alignas_) && parse_alignas(p)) {
            // parsed
        } else if (at_kw(p, Kw::declspec) || at_kw(p, Kw::attribute) || at_kw(p, Kw::alignas_)) {
            bool gnu = at_kw(p, Kw::attribute);
            bool declspec = at_kw(p, Kw::declspec);
            // ("int f alignas;": "alignas" is written with what it aligns to.)
            if (at_kw(p, Kw::alignas_) && peek(p).kind != Tok::LParen && p->tentative == 0) fail(p, "expected '(' after 'alignas'");  // (and read on)
            bump(p);
            u32 start = p->pos;
            if (!at(p, Tok::LParen) || !skip_balanced(p)) return any;
            if (gnu && p->pos >= start + 4) parse_aligned_operands(p, start + 2, p->pos - 2);
            if (gnu && p->pos >= start + 4 && p->toks.data[start + 1].kind == Tok::LParen) check_attribute_list(p, start + 2, p->pos - 2, false, true);
            if (declspec && p->pos >= start + 3) parse_aligned_operands(p, start + 1, p->pos - 1);
            if (declspec) note_property_clause(p, start, p->pos);
            // (__declspec(empty_bases(1)): the names in it are read as an attribute list, without the second pair of parentheses.)
            if (declspec && p->pos >= start + 3) check_attribute_list(p, start + 1, p->pos - 1, false);
        } else {
            return any;
        }
        any = true;
    }
}

// GNU's aligned(operand) among the tokens [first, last) of an __attribute__ list, or __declspec's align(operand), when its operand
// is not a number ("aligned(__alignof(T) * 2)"): parsed as alignas's is and kept in
// Parser::bounds under the "aligned" token, so that its names are found and semantic analysis can
// evaluate it. An operand this cannot parse is only stepped over.
static void parse_aligned_operands(Parser* p, u32 first, u32 last) {
    if (p->tentative != 0) return;
    for (u32 i = first; i + 3 < last; ++i) {
        if (p->toks.data[i].kind != Tok::Identifier || p->toks.data[i + 1].kind != Tok::LParen) continue;
        Str name = pp_spelling(p->pp, &p->arena, p->toks.data[i]);
        // (The size of a vector too, "ext_vector_type(N)" of an alias template. A name alone is the
        // template's parameter or a constant.)
        bool vector = str_eq(name, str_lit("vector_size")) || str_eq(name, str_lit("__vector_size__")) || str_eq(name, str_lit("ext_vector_type")) || str_eq(name, str_lit("__ext_vector_type__"));
        if (!vector && !str_eq(name, str_lit("align")) && !str_eq(name, str_lit("aligned")) && !str_eq(name, str_lit("__aligned__"))) continue;
        if (p->toks.data[i + 3].kind == Tok::RParen && p->toks.data[i + 2].kind != Tok::Identifier) continue;  // (a number alone: read from its token)
        u32 saved_pos = p->pos;
        p->pos = i + 2;
        Mark mark = look_begin(p);
        bool is_value = parse_constant_expression(p) && at(p, Tok::RParen);
        look_end(p, mark);
        if (is_value) {
            u32 saved = nest_begin(p);
            p->node = 0;
            bool ok = parse_constant_expression(p);
            u32 node = p->node;
            nest_end(p, saved);
            if (ok && node != 0) p->bounds.put(i, node);
        }
        p->pos = saved_pos;
    }
}

// ---- scopes ---------------------------------------------------------------------------------

u32 scope_push(Parser* p, ScopeKind kind, u32 owner) {
    Scope s = {};
    s.kind = kind;
    s.parent = p->scope;
    s.owner = owner;
    if (kind == ScopeKind::TemplateParams || (p->scope != 0 && (p->scopes.data[p->scope].flags & kScopeTemplated))) {
        s.flags |= kScopeTemplated;
    }
    p->scope = p->scopes.push(s);
    ++p->stats.scopes;
    return p->scope;
}

void scope_pop(Parser* p) { p->scope = p->scopes.data[p->scope].parent; }

bool tokens_depend(Parser* p, u32 first, u32 last) {
    for (u32 t = first; t < last && t < p->tok_ref.count; ++t) {
        u32 decl = p->tok_ref.data[t];
        if (decl == 0) continue;
        const Decl& d = p->decls.data[decl];
        if (d.kind == DeclKind::TemplateTypeParam || d.kind == DeclKind::TemplateValueParam || d.kind == DeclKind::TemplateTemplateParam ||
            ((d.kind == DeclKind::Typedef || d.kind == DeclKind::UsingDecl) && (d.flags & kDeclDependent))) {
            return true;
        }
    }
    return false;
}

void scope_link(Parser* p, u32 from, u32 to, bool dependent, bool is_virtual) {
    if (from == 0 || to == 0 || from == to) return;
    for (u32 l = p->scopes.data[from].first_link; l != 0; l = p->links.data[l].next) {
        if (p->links.data[l].scope == to) return;
    }
    if (p->scopes.data[from].kind == ScopeKind::Class && p->scopes.data[to].kind == ScopeKind::Class && (p->scopes.data[to].reserved & kScopeUnseenBase)) {
        p->scopes.data[from].reserved |= kScopeUnseenBase;
        if (!dependent) p->scopes.data[from].reserved |= kScopeUnseenMember;
    }
    ScopeLink link = {to, p->scopes.data[from].first_link, p->pos, dependent ? 1u : 0u, is_virtual ? 1u : 0u};
    p->scopes.data[from].first_link = p->links.push(link);
    if (p->scopes.data[from].kind == ScopeKind::Class && (link.next != 0 || (p->scopes.data[to].flags & kScopeSeveralBases))) p->scopes.data[from].flags |= kScopeSeveralBases;
    if (p->scopes.data[from].kind == ScopeKind::Class && (is_virtual || (p->scopes.data[to].flags & kScopeVirtualBase))) p->scopes.data[from].flags |= kScopeVirtualBase;
}

u32 scope_for_declaration(const Parser* p, u32 scope) {
    while (scope != 0 && p->scopes.data[scope].kind == ScopeKind::TemplateParams) scope = p->scopes.data[scope].parent;
    return scope;
}

bool scope_is_local(const Parser* p, u32 scope) {
    scope = scope_for_declaration(p, scope);
    ScopeKind kind = p->scopes.data[scope].kind;
    return kind == ScopeKind::Function || kind == ScopeKind::Block;
}

bool scope_is_templated(const Parser* p, u32 scope) { return (p->scopes.data[scope].flags & kScopeTemplated) != 0; }

u32 scope_class(const Parser* p, u32 scope) {
    scope = scope_for_declaration(p, scope);
    return p->scopes.data[scope].kind == ScopeKind::Class ? scope : 0;
}

// ---- nodes ----------------------------------------------------------------------------------

u32 node_new(Parser* p, NodeKind kind, u32 tok) {
    if (p->tentative != 0) return 0;
    Node n = {};
    n.kind = kind;
    n.tok = tok;
    u32 id = static_cast<u32>(p->nodes.count);
    p->nodes.push(n);
    return id;
}

void node_add(Parser* p, u32 parent, u32 child) {
    if (parent == 0 || child == 0) return;
    Node* to = &p->nodes.data[parent];
    // (Already the last: a statement that failed and was skipped leaves the one before it as the node.)
    if (to->last == child) return;
    if (to->last != 0) {
        p->nodes.data[to->last].next = child;
    } else {
        to->first = child;
    }
    u32 last = child;
    while (p->nodes.data[last].next != 0) last = p->nodes.data[last].next;
    to->last = last;
}

u32 node_wrap(Parser* p, NodeKind kind, u32 tok, u32 child) {
    u32 id = node_new(p, kind, tok);
    node_add(p, id, child);
    return id;
}

// ---- declarations ---------------------------------------------------------------------------

// A variable, member, function or enumerator hides a class or enumeration of its name in the same scope, whichever is declared
// first, [basic.scope.hiding]/2: "uint16_t Type; enum Type { ... };". The last of those that `latest` starts with, which a class
// or enumeration declared now goes behind, or 0.
static u32 last_value_named(const Parser* p, u32 latest, u32 scope) {
    u32 last = 0;
    for (u32 x = latest; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        // (Or a using-declaration of one.)
        u32 of = x;
        for (u32 through = 0; through < 32 && of != 0 && p->decls.data[of].kind == DeclKind::UsingDecl; ++through) of = p->decls.data[of].target;
        const DeclKind kind = of != 0 ? p->decls.data[of].kind : DeclKind::UsingDecl;
        const bool value = kind == DeclKind::Var || kind == DeclKind::Field || kind == DeclKind::Enumerator || kind == DeclKind::Function;
        if (!value || d.scope != scope || (d.flags & kDeclFriend)) break;
        last = x;
    }
    return last;
}

static u32 add_decl(Parser* p, DeclKind kind, u32 name, u32 tok, u32 scope, u16 flags, bool enter) {
    if (p->tentative != 0) return 0;
    Decl d = {};
    d.kind = kind;
    d.flags = flags;
    d.name = name;
    d.tok = tok;
    d.scope = scope;
    if (scope_is_local(p, scope)) d.flags |= kDeclLocal;
    if (scope != 0 && p->scopes.data[scope].kind == ScopeKind::Class) d.reserved = static_cast<u8>(d.reserved | ((p->scopes.data[scope].flags & kScopeAccessMask) >> 2));
    if (kind == DeclKind::Function || kind == DeclKind::FunctionTemplate || kind == DeclKind::Var || kind == DeclKind::Field || kind == DeclKind::UsingDecl || kind == DeclKind::Typedef) {
        if (p->c_linkage != 0) d.reserved = static_cast<u8>(d.reserved | kDeclCLinkage);
    }
    u32 id = p->decls.count;
    if (enter && name != 0 && scope != 0) {
        u32* slot = name_slot(p, scope, name);
        u32 last = 0;
        if (!p->lang_c && (kind == DeclKind::Class || kind == DeclKind::Enum)) last = last_value_named(p, *slot, scope);
        if (last != 0) {
            d.prev_named = p->decls.data[last].prev_named;
            p->decls.data[last].prev_named = id;
        } else {
            d.prev_named = *slot;
            *slot = id;
        }
        if (name < kNameSpecial && p->scopes.data[scope].kind == ScopeKind::Class) {
            NameScopes* in = &p->name_scopes.data[name];
            if (kind == DeclKind::Typedef || kind == DeclKind::Class || kind == DeclKind::Enum) {
                in->type_member = 1;
            } else if (kind != DeclKind::UsingDecl && name != p->decls.data[p->scopes.data[scope].owner].name) {
                in->value_member = 1;
            }
        }
    }
    if (p->orphans != nullptr) {
        if (p->orphans->last != 0) {
            p->decls.data[p->orphans->last].next = id;
        } else {
            p->orphans->first = id;
        }
        p->orphans->last = id;
    } else {
        d.parent = p->parent;
        Decl* parent = &p->decls.data[p->parent];
        if (parent->last_child != 0) {
            p->decls.data[parent->last_child].next = id;
        } else {
            parent->first_child = id;
        }
        parent->last_child = id;
    }
    if (kind == DeclKind::Typedef || kind == DeclKind::AliasTemplate) p->typedefs.push(id);
    p->decls.push(d);
    ++p->stats.declarations;
    return id;
}

u32 declare(Parser* p, DeclKind kind, u32 name, u32 tok, u32 scope, u16 flags) {
    // (Its name was looked up when it was read: what it hides is not named there, "[]<int... I>(...) {...}" inside another "I".)
    if (name != 0 && (kind == DeclKind::Param || kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam)) {
        p->tok_ref.data[tok] = 0;
    }
    return add_decl(p, kind, name, tok, scope, flags, true);
}

u32 declare_unnamed(Parser* p, DeclKind kind, u32 name, u32 tok, u32 scope, u16 flags) {
    return add_decl(p, kind, name, tok, scope, flags, false);
}

u32 declare_hidden(Parser* p, DeclKind kind, u32 name, u32 scope, u32 target) {
    Decl d = {};
    d.kind = kind;
    d.flags = kDeclHidden;
    d.name = name;
    d.scope = scope;
    d.target = target;
    u32 id = p->decls.count;
    u32* slot = name_slot(p, scope, name);
    d.prev_named = *slot;
    *slot = id;
    if (kind == DeclKind::Typedef) p->typedefs.push(id);
    p->decls.push(d);
    return id;
}

void give(Parser* p, ChildList* list) {
    if (list->first == 0) return;
    if (p->orphans == nullptr) {
        adopt(p, list, p->parent);
        return;
    }
    if (p->orphans->last != 0) {
        p->decls.data[p->orphans->last].next = list->first;
    } else {
        p->orphans->first = list->first;
    }
    p->orphans->last = list->last;
    *list = {};
}

void adopt(Parser* p, ChildList* list, u32 parent) {
    if (list->first == 0 || parent == 0) {
        *list = {};
        return;
    }
    for (u32 d = list->first; d != 0; d = p->decls.data[d].next) p->decls.data[d].parent = parent;
    Decl* into = &p->decls.data[parent];
    if (into->last_child != 0) {
        p->decls.data[into->last_child].next = list->first;
    } else {
        into->first_child = list->first;
    }
    into->last_child = list->last;
    *list = {};
}

// ---- lookup ---------------------------------------------------------------------------------

u32* name_slot(Parser* p, u32 scope, u32 name) {
    bool added = false;
    u32* slot = p->names.find_or_add((u64{scope} << 32) | name, 0, &added);
    if (added && name < kNameSpecial) {
        if (name >= p->name_scopes.count) {
            u32 more = name + 1 - p->name_scopes.count;
            std::memset(p->name_scopes.push_n(more), 0, sizeof(NameScopes) * more);
        }
        NameScopes* n = &p->name_scopes.data[name];
        if (n->count < 3) n->scopes[n->count] = scope;
        ++n->count;
    }
    return slot;
}

u32 lookup_local(Parser* p, u32 scope, u32 name) {
    if (name < kNameSpecial) {
        if (name >= p->name_scopes.count) return 0;
        const NameScopes& n = p->name_scopes.data[name];
        if (n.count <= 3 && n.scopes[0] != scope && n.scopes[1] != scope && n.scopes[2] != scope) return 0;
    }
    u32* found = p->names.find((u64{scope} << 32) | name);
    if (found == nullptr) return 0;
    // A function first declared as a friend in a class is not found by its name in the
    // namespace, [namespace.memdef]/3, only by the arguments' classes: the namespace's own
    // declaration before it, if any. (ranges::iter_move, the object, beside the views'
    // iterators' "friend iter_move(const _Iterator&)".)
    u32 decl = *found;
    // In C a struct, union or enum is in the tag namespace, apart from the typedefs and variables of the same
    // name: "typedef struct S *S; struct S { ... };" has the typedef for S, not the struct defined after it.
    // (find_tag still reaches the tag from there.)
    if (p->lang_c && (p->decls.data[decl].kind == DeclKind::Class || p->decls.data[decl].kind == DeclKind::Enum)) {
        u32 other = p->decls.data[decl].prev_named;
        for (u32 steps = 0; other != 0 && steps < 64; other = p->decls.data[other].prev_named, ++steps) {
            const Decl& o = p->decls.data[other];
            if (o.scope == scope && o.kind != DeclKind::Class && o.kind != DeclKind::Enum) return other;
        }
    }
    for (u32 steps = 0; decl != 0 && steps < 64; ++steps) {
        const Decl& d = p->decls.data[decl];
        bool friend_function = (d.flags & kDeclFriend) && (d.kind == DeclKind::Function || d.kind == DeclKind::FunctionTemplate || d.kind == DeclKind::ClassTemplate) &&
                               p->scopes.data[scope].kind == ScopeKind::Namespace;
        if (!friend_function) return decl;
        decl = d.prev_named;
        while (decl != 0 && p->decls.data[decl].scope != scope) decl = p->decls.data[decl].prev_named;
    }
    return decl == 0 ? 0 : *found;
}

// Where a name is found in a class that has virtual bases: each class reached that declares it.
struct VirtualHit {
    u32 scope;
    u32 decl;
};
UC_ASSERT_PLAIN_DATA(VirtualHit);

static void collect_members(Parser* p, u32 scope, u32 name, bool inner, VirtualHit (&hits)[16], u32* count, u32 depth) {
    // (A base reached again adds nothing. The first is the class itself, which lookup_linked has marked.)
    if (depth != 0 && p->scopes.data[scope].stamp == p->stamp) return;
    p->scopes.data[scope].stamp = p->stamp;
    if (u32 found = lookup_local(p, scope, name)) {
        if (*count < 16) hits[(*count)++] = VirtualHit{scope, found};
        return;
    }
    const Scope& s = p->scopes.data[scope];
    if (s.flags & kScopeDependentBase) p->lookup_dependent = true;
    for (u32 l = s.first_link; l != 0 && depth < 32; l = p->links.data[l].next) {
        if (!inner && p->lookup_skip_dependent && p->links.data[l].dependent) continue;
        collect_members(p, p->links.data[l].scope, name, true, hits, count, depth + 1);
    }
}

// Whether `base` is a virtual base of the class of scope `from`, direct or not.
static bool virtual_base_of(const Parser* p, u32 from, u32 base, bool through_virtual, u32 depth) {
    for (u32 l = p->scopes.data[from].first_link; l != 0 && depth < 32; l = p->links.data[l].next) {
        const bool passed = through_virtual || p->links.data[l].is_virtual;
        if (passed && p->links.data[l].scope == base) return true;
        if (virtual_base_of(p, p->links.data[l].scope, base, passed, depth + 1)) return true;
    }
    return false;
}

// `name` in the bases of the class of `scope`, which has virtual ones: a name in a virtual base is hidden by one a class derived from
// that base declares, whichever path reaches it first, [class.member.lookup]/6.
static u32 lookup_virtual(Parser* p, u32 scope, u32 name, bool inner) {
    VirtualHit hits[16] = {};
    u32 count = 0;
    collect_members(p, scope, name, inner, hits, &count, 0);
    for (u32 i = 0; i < count; ++i) {
        bool hidden = false;
        for (u32 k = 0; k < count && !hidden; ++k) hidden = k != i && virtual_base_of(p, hits[k].scope, hits[i].scope, false, 0);
        if (!hidden) return hits[i].decl;
    }
    return 0;
}

// `name` in the inline namespaces of the namespace of `scope`, and in theirs: declared there it is that namespace's own, which hides
// what a using-directive brings in, [namespace.qual]/2.
static u32 lookup_inline_namespaces(Parser* p, u32 scope, u32 name, u32 depth) {
    for (u32 l = p->scopes.data[scope].first_link; l != 0 && depth < 32; l = p->links.data[l].next) {
        const u32 linked = p->links.data[l].scope;
        const u32 owner = p->scopes.data[linked].owner;
        if (p->scopes.data[linked].kind != ScopeKind::Namespace || p->scopes.data[linked].parent != scope || owner == 0 || !(p->decls.data[owner].flags & kDeclInline)) continue;
        if (u32 found = lookup_local(p, linked, name)) return found;
        if (u32 found = lookup_inline_namespaces(p, linked, name, depth + 1)) return found;
    }
    return 0;
}

static u32 lookup_linked(Parser* p, u32 scope, u32 name, bool inner = false) {
    Scope* s = &p->scopes.data[scope];
    if (s->stamp == p->stamp) return 0;
    s->stamp = p->stamp;
    if (u32 found = lookup_local(p, scope, name)) return found;
    if (s->flags & kScopeDependentBase) p->lookup_dependent = true;
    if (s->flags & kScopeVirtualBase) return lookup_virtual(p, scope, name, inner);
    if (s->kind == ScopeKind::Namespace && s->first_link != 0) {
        if (u32 found = lookup_inline_namespaces(p, scope, name, 0)) return found;
    }
    for (u32 l = s->first_link; l != 0; l = p->links.data[l].next) {
        // (An unqualified name is not looked up in a base that depends on a template parameter, [temp.dep]/3: a name
        // the enclosing scopes declare is that one. Found nowhere, it is looked up again in the instance.)
        // (Only the bases of the classes the name is written in: the bases of a base are as that base's instance has them.)
        if (!inner && p->lookup_skip_dependent && p->links.data[l].dependent) continue;
        if (u32 found = lookup_linked(p, p->links.data[l].scope, name, true)) return found;
    }
    return 0;
}

// Whether scope `inner` is `outer` or in it.
static bool scope_is_within(const Parser* p, u32 inner, u32 outer) {
    while (inner != 0 && inner != outer) inner = p->scopes.data[inner].parent;
    return inner == outer;
}

// Namespaces whose names an unqualified lookup under way finds further out than the using-directive that names them.
struct DeferredNamespaces {
    u32 scope[32];  // 0 once looked in
    u32 count;
    u32 followed;  // of the first how many the namespaces they name themselves are among these
};
UC_ASSERT_PLAIN_DATA(DeferredNamespaces);

static void defer_namespace(DeferredNamespaces* deferred, u32 scope) {
    for (u32 i = 0; i < deferred->count; ++i) {
        if (deferred->scope[i] == scope) return;
    }
    if (deferred->count < 32) deferred->scope[deferred->count++] = scope;
}

// Adds the namespaces that those in `deferred` name in using-directives: they count as named where the first directive is written,
// [namespace.udir]/4, so some may be declared nearer than the one that names them.
static void follow_deferred(const Parser* p, DeferredNamespaces* deferred) {
    for (; deferred->followed < deferred->count; ++deferred->followed) {
        const u32 from = deferred->scope[deferred->followed];
        for (u32 l = from != 0 ? p->scopes.data[from].first_link : 0; l != 0; l = p->links.data[l].next) {
            const u32 to = p->links.data[l].scope;
            if (p->scopes.data[to].kind == ScopeKind::Namespace && p->scopes.data[to].stamp != p->stamp) defer_namespace(deferred, to);
        }
    }
}

// `name` in namespace `scope` for an unqualified lookup that has come to namespace `level`: in it and in those its inline and
// unnamed namespaces and its using-directives bring in that are inside `level`. A using-directive's other namespaces are as if
// declared in a namespace around `level`, [namespace.udir]/2, and wait in `deferred`: "X" in "struct X; namespace n
// { struct X; namespace o { using namespace ::m; X x; } }" is n's, whatever m has.
static u32 lookup_at_level(Parser* p, u32 scope, u32 level, u32 name, DeferredNamespaces* deferred) {
    if (p->scopes.data[scope].stamp == p->stamp) return 0;
    p->scopes.data[scope].stamp = p->stamp;
    if (u32 found = lookup_local(p, scope, name)) return found;
    if (p->scopes.data[scope].first_link == 0) return 0;
    if (u32 found = lookup_inline_namespaces(p, scope, name, 0)) return found;
    for (u32 l = p->scopes.data[scope].first_link; l != 0; l = p->links.data[l].next) {
        const u32 to = p->links.data[l].scope;
        if (p->scopes.data[to].kind != ScopeKind::Namespace) {
            if (u32 found = lookup_linked(p, to, name)) return found;
        } else if (scope_is_within(p, to, level)) {
            if (u32 found = lookup_at_level(p, to, level, name, deferred)) return found;
        } else {
            defer_namespace(deferred, to);
        }
    }
    return 0;
}

// A template parameter `name` of a template around class scope `scope`, or 0.
static u32 outer_template_param(Parser* p, u32 scope, u32 name) {
    for (u32 around = p->scopes.data[scope].parent; around != 0; around = p->scopes.data[around].parent) {
        if (p->scopes.data[around].kind != ScopeKind::TemplateParams) continue;
        if (u32 found = lookup_local(p, around, name)) return found;
    }
    return 0;
}

u32 lookup_member(Parser* p, u32 scope, u32 name) {
    ++p->stats.lookups;
    ++p->stamp;
    p->lookup_dependent = false;
    p->lookup_skip_dependent = false;
    return lookup_linked(p, scope, name);
}

// C: whether `found` is a struct, a union or an enum, which hides no typedef, variable, function or enumerator of the scopes around:
// "int f(int n) { struct n {...}; return n; }" returns the parameter. The first tag is kept in `tag`, for where nothing else is found.
static bool tag_passed_over(const Parser* p, u32 found, u32* tag) {
    if (!p->lang_c || (p->decls.data[found].kind != DeclKind::Class && p->decls.data[found].kind != DeclKind::Enum)) return false;
    if (*tag == 0) *tag = found;
    return true;
}

u32 lookup_unqualified(Parser* p, u32 name) {
    ++p->stats.lookups;
    ++p->stamp;
    p->lookup_dependent = false;
    p->lookup_skip_dependent = true;
    p->lookup_unseen = 0;
    u32 written_in = 0;
    u32 tag = 0;
    // A using-directive in a block makes the namespace's names as if declared in the nearest
    // namespace around both the function and that namespace, [basic.lookup.unqual], so after the
    // scopes between: the members of the class a member function is of come before them, and so do
    // the names of namespace a::c after "using namespace a::b;" in a function there.
    DeferredNamespaces deferred = {};
    bool in_body = false;  // past a block: in a function's body
    for (u32 scope = p->scope; scope != 0;) {
        Scope* here = &p->scopes.data[scope];
        if ((here->kind == ScopeKind::Block || here->kind == ScopeKind::Function) && here->stamp != p->stamp) {
            in_body |= here->kind == ScopeKind::Block;
            here->stamp = p->stamp;
            if (u32 found = lookup_local(p, scope, name); found != 0 && !tag_passed_over(p, found, &tag)) {
                // (A class or enumeration of a function's outermost block hides no parameter: they are of one scope, [basic.scope.block],
                // and in one scope the variable hides the class: "int f(int n) { struct n {}; return n; }".)
                const DeclKind kind = p->decls.data[found].kind;
                if ((kind == DeclKind::Class || kind == DeclKind::Enum) && here->kind == ScopeKind::Block && here->parent != 0 && p->scopes.data[here->parent].kind == ScopeKind::Function) {
                    if (const u32 parameter = lookup_local(p, here->parent, name); parameter != 0) return parameter;
                }
                return found;
            }
            for (u32 l = here->first_link; l != 0; l = p->links.data[l].next) {
                u32 to = p->links.data[l].scope;
                if (p->scopes.data[to].kind == ScopeKind::Namespace) {
                    defer_namespace(&deferred, to);
                    continue;
                }
                if (u32 found = lookup_linked(p, to, name); found != 0 && !tag_passed_over(p, found, &tag)) return found;
            }
        } else {
            if (here->kind == ScopeKind::Namespace) {
                if (u32 found = lookup_at_level(p, scope, scope, name, &deferred)) return tag != 0 && tag_passed_over(p, found, &tag) ? tag : found;
                follow_deferred(p, &deferred);
                for (u32 i = 0; i < deferred.count; ++i) {
                    if (deferred.scope[i] == 0 || !scope_is_within(p, deferred.scope[i], scope)) continue;
                    if (u32 found = lookup_at_level(p, deferred.scope[i], scope, name, &deferred)) return found;
                    deferred.scope[i] = 0;
                    follow_deferred(p, &deferred);
                }
            // (In C a member is in another name space than the types and variables: "typedef int x; struct S { int x; x z; };".)
            } else if (u32 found = lookup_linked(p, scope, name); found != 0 && !(p->lang_c && p->decls.data[found].kind == DeclKind::Field) && !tag_passed_over(p, found, &tag)) {
                // (A member of a base that depends on the template's parameters is not found
                // where a template parameter of that name is, [temp.local]: "IndexSize" in
                // "template <int IndexSize> class TBufferArchive : public TMemoryWriter<IndexSize>,
                // public TArray<uint8, TSizedDefaultAllocator<IndexSize>>", whose first base
                // has a member IndexSize.)
                if (here->kind == ScopeKind::Class && p->lookup_dependent && p->decls.data[found].scope != scope) {
                    if (u32 param = outer_template_param(p, scope, name)) return param;
                }
                return found;
            }
        }
        const Scope& s = p->scopes.data[scope];
        if (s.kind == ScopeKind::Class && (s.reserved & kScopeUnseenMember) && p->lookup_unseen == 0) p->lookup_unseen = scope;
        // A member defined outside its class: the template parameters written there come next.
        // (But a member of its class hides one that is its class's, [temp.local]/7: "P" in
        // "template <class O, class P> int H<O, P>::F() { return Size<P>(); }" is H's member
        // "using P = ...", Chaos's TBoundingVolumeHierarchy::TPayloadType. Not one of the
        // member's own as a template: the first of them, where there are more than the classes
        // around it that are templates. In its body: its declaration, matched to the one in the
        // class, keeps the parameters.)
        u32 heads = 0;
        for (u32 l = s.lexical; l != 0 && p->scopes.data[l].kind == ScopeKind::TemplateParams; l = p->scopes.data[l].parent) ++heads;
        u32 class_heads = 0;
        u32 cls = s.kind == ScopeKind::Redirect && s.lexical != 0 ? s.parent : 0;
        for (u32 c = cls; c != 0 && p->scopes.data[c].kind == ScopeKind::Class; c = p->scopes.data[c].parent) {
            u32 owner = p->scopes.data[c].owner;
            if (owner != 0 && (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization))) ++class_heads;
        }
        // (Only in a class template that has no partial specializations: "E<A, X>::" leads to
        // the scope of one of them, which may not be the one the definition is for.)
        if (cls != 0 && p->scopes.data[cls].kind == ScopeKind::Class) {
            u32 owner = p->scopes.data[cls].owner;
            if (owner == 0 || (p->decls.data[owner].flags & kDeclSpecialization)) cls = 0;
            for (u32 l = cls != 0 ? p->scopes.data[cls].first_link : 0; l != 0; l = p->links.data[l].next) {
                const Scope& to = p->scopes.data[p->links.data[l].scope];
                if (to.kind == ScopeKind::Class && to.owner != 0 && (p->decls.data[to.owner].flags & kDeclSpecialization) &&
                    p->decls.data[to.owner].name == p->decls.data[owner].name) {
                    cls = 0;
                }
            }
        }
        u32 at_head = 0;
        for (u32 l = s.lexical; l != 0 && p->scopes.data[l].kind == ScopeKind::TemplateParams; l = p->scopes.data[l].parent, ++at_head) {
            u32 found = lookup_local(p, l, name);
            if (found == 0) continue;
            bool members_own = at_head == 0 && heads > class_heads;
            if (!members_own && in_body && cls != 0 && p->scopes.data[cls].kind == ScopeKind::Class) {
                u32 member = lookup_local(p, cls, name);
                DeclKind mk = member != 0 ? p->decls.data[member].kind : DeclKind::None;
                if (member != 0 && mk != DeclKind::TemplateTypeParam && mk != DeclKind::TemplateValueParam && mk != DeclKind::TemplateTemplateParam) return member;
            }
            return found;
        }
        if (s.lexical != 0 && written_in == 0) written_in = s.lexical;
        scope = s.parent;
    }
    for (u32 i = 0; i < deferred.count; ++i) {
        if (deferred.scope[i] == 0) continue;
        if (u32 found = lookup_linked(p, deferred.scope[i], name)) return found;
    }
    // Last, where the qualified name was written: a friend declaration names its own class's
    // members and parameters.
    for (u32 scope = written_in; scope != 0; scope = p->scopes.data[scope].parent) {
        if (u32 found = lookup_linked(p, scope, name)) return found;
    }
    return tag;
}

// The namespace scopes a lookup sees, each with the namespace around the name it counts as declared in.
struct SeenNamespaces {
    u32 scope[32];
    u32 level[32];
    u32 count;
};

static u32 namespace_depth(const Parser* p, u32 scope) {
    u32 depth = 0;
    for (; scope != 0; scope = p->scopes.data[scope].parent) ++depth;
    return depth;
}

// Adds namespace `to`, which a using-directive (or an inline or unnamed namespace) in namespace `from` nominates, and
// those it nominates itself: their names count as declared in the innermost namespace around both, [namespace.udir]/2.
static void see_namespace(const Parser* p, SeenNamespaces* seen, u32 to, u32 from) {
    for (u32 i = 0; i < seen->count; ++i) {
        if (seen->scope[i] == to) return;
    }
    if (seen->count == 32) return;
    u32 a = to;
    u32 b = from;
    u32 da = namespace_depth(p, a);
    u32 db = namespace_depth(p, b);
    for (; da > db; --da) a = p->scopes.data[a].parent;
    for (; db > da; --db) b = p->scopes.data[b].parent;
    while (a != b && a != 0 && b != 0) {
        a = p->scopes.data[a].parent;
        b = p->scopes.data[b].parent;
    }
    seen->scope[seen->count] = to;
    seen->level[seen->count] = a;
    ++seen->count;
    for (u32 l = p->scopes.data[to].first_link; l != 0; l = p->links.data[l].next) {
        const u32 next = p->links.data[l].scope;
        if (p->scopes.data[next].kind == ScopeKind::Namespace) see_namespace(p, seen, next, from);
    }
}

// The namespaces that "N::name" finds `name` in: N and its inline namespaces, or, where none of those declares it, the
// namespaces that using-directives in them nominate, each likewise, [namespace.qual]/2.
static void see_qualified(Parser* p, SeenNamespaces* seen, u32 scope, u32 name, u32 depth) {
    if (depth > 16) return;
    u32 around[16] = {};
    u32 count = 0;
    around[count++] = scope;
    bool any = false;
    for (u32 i = 0; i < count; ++i) {
        if (lookup_local(p, around[i], name) != 0) {
            any = true;
            bool known = false;
            for (u32 k = 0; k < seen->count; ++k) known |= seen->scope[k] == around[i];
            if (!known && seen->count < 32) seen->scope[seen->count++] = around[i];
        }
        for (u32 l = p->scopes.data[around[i]].first_link; l != 0 && count < 16; l = p->links.data[l].next) {
            const u32 to = p->links.data[l].scope;
            const u32 owner = p->scopes.data[to].owner;
            if (p->scopes.data[to].parent == around[i] && owner != 0 && p->decls.data[owner].kind == DeclKind::Namespace && (p->decls.data[owner].flags & kDeclInline)) around[count++] = to;
        }
    }
    if (any) return;
    for (u32 i = 0; i < count; ++i) {
        for (u32 l = p->scopes.data[around[i]].first_link; l != 0; l = p->links.data[l].next) {
            const u32 to = p->links.data[l].scope;
            if (p->scopes.data[to].kind == ScopeKind::Namespace) see_qualified(p, seen, to, name, depth + 1);
        }
    }
}

// What `name` is in namespace `scope`: the class or enum of that name before "::" or after "struct", the namespace where one is meant, else the function, variable or other
// that hides one there, [basic.scope.hiding]/2, a using-declaration's as what it names. 0 if it declares none.
static u32 shown_name(Parser* p, u32 scope, u32 name, NameFilter filter) {
    const bool tag = filter == NameFilter::BeforeScope || filter == NameFilter::Tag;
    const u32 latest = lookup_local(p, scope, name);
    for (u32 d = latest, steps = 0; d != 0 && steps < 64; d = p->decls.data[d].prev_named, ++steps) {
        if (p->decls.data[d].scope != scope || (p->decls.data[d].flags & (kDeclHidden | kDeclFriend))) continue;
        u32 of = d;
        for (u32 through = 0; through < 32 && of != 0 && p->decls.data[of].kind == DeclKind::UsingDecl; ++through) of = p->decls.data[of].target;
        const DeclKind kind = p->decls.data[of].kind;
        if (filter == NameFilter::Namespace) {
            if (kind == DeclKind::Namespace || kind == DeclKind::NamespaceAlias) return d;
            continue;
        }
        if ((kind == DeclKind::Class || kind == DeclKind::Enum || kind == DeclKind::Typedef) == tag) return d;
    }
    return latest;
}

// The member `name` was found to be `found`, of a base (scope `holder`) of the class whose scope is `qualifier`, or of one around
// the current scope: kept if that class's bases declare more than one.
static void note_member_rivals(Parser* p, u32 name, u32 tok, u32 found, u32 holder, u32 qualifier, NameFilter filter) {
    const NameScopes& in = p->name_scopes.data[name];
    if (in.count < 2 || qualifier == holder) return;
    for (u32 scope = qualifier != 0 ? qualifier : p->scope; scope != 0; scope = p->scopes.data[scope].parent) {
        const Scope& s = p->scopes.data[scope];
        if (scope == holder || s.kind == ScopeKind::Namespace) return;
        if (s.kind == ScopeKind::Class && (s.flags & kScopeSeveralBases) && s.owner != 0) {
            VirtualHit hits[16] = {};
            u32 count = 0;
            bool taken = false;
            bool all_types = true;
            const bool dependent = p->lookup_dependent;
            ++p->stamp;
            collect_members(p, scope, name, true, hits, &count, 0);
            p->lookup_dependent = dependent;
            for (u32 i = 0; i < count; ++i) {
                const NameKind kind = classify(p, hits[i].decl);
                taken = taken || hits[i].scope == holder;
                all_types = all_types && (kind == NameKind::Type || kind == NameKind::ClassTemplate);
            }
            if (taken) {
                // (Before "::" only a type counts, which another base's function or variable does not hide.)
                if (count > 1 && (all_types || filter == NameFilter::None)) p->rivals.push(NameRival{tok, found, s.owner, 0});
                return;
            }
        }
        if (qualifier != 0) return;
    }
}

void note_outside_name(Parser* p, u32 name, u32 tok, u32 cls) {
    // (Also while looking ahead, whose reading may be kept: a name kept twice is looked up twice.)
    if (name >= p->name_scopes.count) return;
    const NameScopes& in = p->name_scopes.data[name];
    // (Or one of several classes' name, which each has as a member: declared in more than a scope and that class.)
    if (in.type_member || in.value_member || in.count > 2) p->outside_names.push(OutsideName{tok, cls});
}

void note_name_rivals(Parser* p, u32 name, u32 tok, u32 found, u32 qualifier, NameFilter filter) {
    if (p->lang_c || found == 0 || name >= p->name_scopes.count) return;
    const u32 holder = p->decls.data[found].scope;
    if (p->scopes.data[holder].kind == ScopeKind::Class) return note_member_rivals(p, name, tok, found, holder, qualifier, filter);
    if (p->scopes.data[holder].kind != ScopeKind::Namespace) return;
    // Most names are declared in one namespace.
    const NameScopes& in = p->name_scopes.data[name];
    if (in.count < 2) return;
    if (in.count <= 3) {
        bool other = false;
        for (u32 i = 0; i < in.count; ++i) other |= in.scopes[i] != holder && p->scopes.data[in.scopes[i]].kind == ScopeKind::Namespace;
        if (!other) return;
    }
    SeenNamespaces seen = {};
    if (qualifier != 0) {
        if (p->scopes.data[qualifier].kind != ScopeKind::Namespace) return;
        see_qualified(p, &seen, qualifier, name, 0);
    } else {
        for (u32 scope = p->scope; scope != 0; scope = p->scopes.data[scope].parent) {
            u32 around = scope;
            while (around != 0 && p->scopes.data[around].kind != ScopeKind::Namespace) around = p->scopes.data[around].parent;
            if (around == 0) break;
            if (around == scope) see_namespace(p, &seen, scope, scope);
            for (u32 l = p->scopes.data[scope].first_link; around != scope && l != 0; l = p->links.data[l].next) {
                const u32 to = p->links.data[l].scope;
                if (p->scopes.data[to].kind == ScopeKind::Namespace) see_namespace(p, &seen, to, around);
            }
        }
    }
    // The innermost namespace that a declaration of the name counts as being in, and the others that count there.
    u32 level = 0;
    for (u32 i = 0; i < seen.count; ++i) {
        if (seen.scope[i] == holder) level = seen.level[i];
    }
    const u32 depth = namespace_depth(p, level);
    if (qualifier == 0 && level == 0) return;
    const u32 first = p->rivals.count;
    const u32 one = shown_name(p, holder, name, filter);
    for (u32 i = 0; i < seen.count; ++i) {
        if (seen.scope[i] == holder) continue;
        const u32 other = shown_name(p, seen.scope[i], name, filter);
        if (other == 0 || (p->decls.data[other].flags & (kDeclHidden | kDeclFriend))) continue;
        if (qualifier == 0 && namespace_depth(p, seen.level[i]) > depth) {
            p->rivals.truncate(first);  // (hidden by that one: `found` is not what the name is)
            return;
        }
        if (seen.level[i] != level) continue;
        const NameKind kind = classify(p, other);
        const DeclKind of = p->decls.data[other].kind;
        const bool names_scope = kind == NameKind::Namespace || kind == NameKind::Type || kind == NameKind::ClassTemplate;
        if (filter == NameFilter::BeforeScope && !names_scope) continue;
        if (filter == NameFilter::Namespace && kind != NameKind::Namespace) continue;
        if (filter == NameFilter::Tag && of != DeclKind::Class && of != DeclKind::Enum && of != DeclKind::Typedef && of != DeclKind::UsingDecl) continue;
        p->rivals.push(NameRival{tok, found, one, other});
    }
}

static NameKind classify_one(const Parser* p, const Decl& d) {
    switch (d.kind) {
        case DeclKind::Namespace:
        case DeclKind::NamespaceAlias: return NameKind::Namespace;
        case DeclKind::Typedef:
        case DeclKind::Class:
        case DeclKind::Enum:
        case DeclKind::TemplateTypeParam: return NameKind::Type;
        case DeclKind::ClassTemplate:
        case DeclKind::AliasTemplate:
        case DeclKind::TemplateTemplateParam: return NameKind::ClassTemplate;
        case DeclKind::FunctionTemplate: return NameKind::FuncTemplate;
        case DeclKind::VarTemplate: return NameKind::VarTemplate;
        case DeclKind::Concept: return NameKind::Concept;
        case DeclKind::UsingDecl:
            if (d.flags & kDeclTypename) return NameKind::Type;
            if (d.target == 0) return NameKind::Dependent;
            return classify(p, d.target);
        default: return NameKind::Value;
    }
}

NameKind classify(const Parser* p, u32 decl) {
    if (decl == 0) return NameKind::Unknown;
    // A function or variable hides a class or enum of the same name in the same scope, and an
    // overload set with a template in it is a template name.
    NameKind tag = NameKind::Unknown;
    NameKind other = NameKind::Unknown;
    bool function_template = false;
    u32 steps = 0;
    for (u32 d = decl; d != 0 && steps < 64; d = p->decls.data[d].prev_named, ++steps) {
        const Decl& one = p->decls.data[d];
        NameKind kind = classify_one(p, one);
        // (One a using-declaration brings in too, "using A::X;" beside "void X(int);".)
        u32 of = d;
        for (u32 through = 0; through < 32 && of != 0 && p->decls.data[of].kind == DeclKind::UsingDecl; ++through) of = p->decls.data[of].target;
        const DeclKind named = of != 0 ? p->decls.data[of].kind : DeclKind::UsingDecl;
        if (named == DeclKind::Class || named == DeclKind::Enum) {
            if (tag == NameKind::Unknown) tag = kind;
        } else {
            if (other == NameKind::Unknown) other = kind;
            if (kind == NameKind::FuncTemplate) function_template = true;
            if (kind != NameKind::Value && kind != NameKind::FuncTemplate) break;
        }
    }
    if (other == NameKind::Unknown) return tag;
    if (other == NameKind::Value && function_template) return NameKind::FuncTemplate;
    return other;
}

u32 class_scope_of(Parser* p, u32 decl) {
    const Decl& d = p->decls.data[decl];
    if (d.own_scope != 0) return d.own_scope;
    if (d.flags & kDeclHidden) return d.target != 0 ? class_scope_of(p, d.target) : 0;
    // A declaration without a body: the definition, if there is one by now.
    if (d.name == 0) return 0;
    for (u32 other = lookup_local(p, d.scope, d.name); other != 0; other = p->decls.data[other].prev_named) {
        const Decl& o = p->decls.data[other];
        if (o.kind == DeclKind::Class && o.own_scope != 0) return o.own_scope;
        if (o.kind == DeclKind::ClassTemplate && o.target != 0 && p->decls.data[o.target].own_scope != 0) {
            return p->decls.data[o.target].own_scope;
        }
    }
    return 0;
}

u32 qualifier_names(const Parser* p, u32 name_tok, u32* out, u32 cap) {
    u32 count = 0;
    u32 t = name_tok;
    while (count < cap && t >= 2 && p->toks.data[t - 1].kind == Tok::ColonColon) {
        t -= 2;
        if (p->toks.data[t].kind == Tok::Greater) {
            u32 depth = 0;
            for (;; --t) {
                Tok kind = p->toks.data[t].kind;
                if (kind == Tok::Greater) ++depth;
                if (kind == Tok::Less && --depth == 0) break;
                if (t == 0) return 0;
            }
            if (t == 0) return 0;
            --t;
        }
        if (!is_ident(p->toks.data[t])) break;
        out[count++] = t;
    }
    for (u32 i = 0; i < count / 2; ++i) {
        u32 swap = out[i];
        out[i] = out[count - 1 - i];
        out[count - 1 - i] = swap;
    }
    return count;
}

// The scope of the class template S of "__make_integer_seq<S, T, N>" at `tok`, or a few tokens after it: that is an S<T, 0, 1, ...>.
u32 integer_seq_scope(const Parser* p, u32 tok) {
    const u32 word = p->keywords->words[kWord_make_integer_seq];
    const u32 stop = tok + 8 < p->toks.count ? tok + 8 : p->toks.count;
    while (tok + 1 < stop && !(is_ident(p->toks.data[tok]) && p->toks.data[tok].ident == word && p->toks.data[tok + 1].kind == Tok::Less)) ++tok;
    if (tok + 1 >= stop) return 0;
    u32 last = tok + 2;
    while (last + 1 < p->toks.count && (is_ident(p->toks.data[last]) || p->toks.data[last].kind == Tok::ColonColon) &&
           p->toks.data[last + 1].kind != Tok::Comma)
        ++last;
    const u32 of = is_ident(p->toks.data[last]) ? p->tok_ref.data[last] : 0;
    if (of == 0 || p->decls.data[of].kind != DeclKind::ClassTemplate || p->decls.data[of].target == 0) return 0;
    return p->decls.data[p->decls.data[of].target].own_scope;
}

u32 qualifier_scope(Parser* p, u32 decl, bool* dependent) {
    *dependent = false;
    u32 alias = 0;
    for (u32 steps = 0; decl != 0 && steps < 32; ++steps) {
        const Decl& d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::Namespace: return d.own_scope;
            case DeclKind::Class: {
                u32 scope = class_scope_of(p, decl);
                // A class that is not complete yet inside a template may be completed differently.
                return scope;
            }
            case DeclKind::Enum: {
                // An unscoped enum's enumerators are declared in the scope around it.
                if (!(d.flags & kDeclScoped)) return d.scope;
                if (d.own_scope != 0 || d.name == 0) return d.own_scope;
                // "enum class E : int;": the definition, if there is one by now.
                for (u32 other = lookup_local(p, d.scope, d.name); other != 0; other = p->decls.data[other].prev_named) {
                    const Decl& o = p->decls.data[other];
                    if (o.kind == DeclKind::Enum && o.own_scope != 0) return o.own_scope;
                }
                return 0;
            }
            case DeclKind::Typedef:
                if (d.flags & kDeclDependent) {
                    *dependent = true;
                    return 0;
                }
                decl = d.target;
                continue;
            case DeclKind::AliasTemplate:
                alias = d.tok;
                decl = d.target;
                continue;
            case DeclKind::ClassTemplate:
                if (d.target == 0 && alias != 0 && (d.flags & kDeclHidden)) return integer_seq_scope(p, alias);
                decl = d.target;
                continue;
            case DeclKind::NamespaceAlias:
                decl = d.target;
                continue;
            case DeclKind::UsingDecl:
                if (d.target == 0) {
                    *dependent = true;
                    return 0;
                }
                decl = d.target;
                continue;
            case DeclKind::TemplateTypeParam:
            case DeclKind::TemplateTemplateParam:
                *dependent = true;
                return 0;
            default: return 0;
        }
    }
    return 0;
}

}  // namespace uc
