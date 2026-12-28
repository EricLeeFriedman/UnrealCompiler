// Writes the warnings of a compile for its user (sema_messages.h).
#include "sema/sema_messages.h"

#include <cstdio>
#include <cstring>

#include "parse/parse.h"

namespace uc {

namespace {

constexpr u32 kTabStop = 8;
constexpr u32 kMaxSourceWidth = 160;  // of a line shown: a longer one is cut to what is around the place

struct Writer {
    Array<char> text;
    const MessageOptions* options;
    Sema* s;
    u32 last_include;  // the #include whose chain was written last
};
UC_ASSERT_PLAIN_DATA(Writer);

void put(Writer* w, Str text) { w->text.append(text.data, static_cast<u32>(text.len)); }

void put_number(Writer* w, u32 value, u32 width = 0) {
    char digits[16];  // plain-data-ok: snprintf fills it
    const int n = snprintf(digits, sizeof(digits), "%*u", static_cast<int>(width), value);
    put(w, Str{digits, static_cast<u64>(n)});
}

void put_color(Writer* w, const char* code) {
    if (w->options->color) put(w, str_from_cstr(code));
}

constexpr const char* kPlain = "\x1b[0m";
constexpr const char* kBold = "\x1b[1m";
constexpr const char* kWarningColor = "\x1b[0;1;35m";
constexpr const char* kErrorColor = "\x1b[0;1;31m";
constexpr const char* kNoteColor = "\x1b[0;1;36m";
constexpr const char* kCaretColor = "\x1b[0;1;32m";

bool is_separator(char c) { return c == '/' || c == '\\'; }

bool is_absolute(Str path) {
    return (path.len != 0 && is_separator(path.data[0])) || (path.len > 1 && path.data[1] == ':');
}

// The file's name; with absolute_paths from its root on, without "." and "..".
void put_file(Writer* w, Str file) {
    if (!w->options->absolute_paths || (file.len != 0 && file.data[0] == '<')) return put(w, file);
    const u32 start = w->text.count;
    // (Where the first component begins: ".." does not go above it.)
    u32 root = start;
    auto add = [&](Str path) {
        for (u64 i = 0; i < path.len;) {
            u64 end = i;
            while (end < path.len && !is_separator(path.data[end])) ++end;
            const Str part = {path.data + i, end - i};
            const char separator = end < path.len ? path.data[end] : '\0';
            i = end + 1;
            if (str_eq(part, str_lit("."))) continue;
            if (str_eq(part, str_lit("..")) && w->text.count > root) {
                --w->text.count;
                while (w->text.count > root && !is_separator(w->text.data[w->text.count - 1])) --w->text.count;
                continue;
            }
            put(w, part);
            if (separator != '\0') w->text.push(separator);
            if (root == start) root = w->text.count;
        }
    };
    if (!is_absolute(file)) {
        const Str cwd = w->options->cwd;
        add(cwd);
        bool backslashes = false;
        for (u64 i = 0; i < cwd.len; ++i) backslashes = backslashes || cwd.data[i] == '\\';
        if (cwd.len != 0 && !is_separator(cwd.data[cwd.len - 1])) w->text.push(backslashes ? '\\' : '/');
        if (root == start) root = w->text.count;
    }
    add(file);
}

// "In file included from A.cpp:3:", the innermost #include first, unless it was written for the message before.
void put_include_chain(Writer* w, u32 loc) {
    Pp* pp = w->s->p->pp;
    u32 at = pp_included_at(pp, loc);
    if (at == w->last_include) return;
    w->last_include = at;
    for (u32 steps = 0; at != 0 && steps < 200; at = pp_included_at(pp, at), ++steps) {
        Str file = {};
        u32 line = 0;
        if (!pp_presumed(pp, at, &file, &line) || (file.len != 0 && file.data[0] == '<')) return;
        put(w, str_lit("In file included from "));
        put_file(w, file);
        put(w, str_lit(":"));
        put_number(w, line);
        put(w, str_lit(":\n"));
    }
}

// How many columns the character that starts at `text` takes after `column`, and how many bytes it is long.
u32 character_width(const char* text, u64 left, u32 column, u32* bytes) {
    *bytes = 1;
    const u8 c = static_cast<u8>(text[0]);
    if (c == '\t') return kTabStop - column % kTabStop;
    if (c >= 0xC0) {
        while (*bytes < left && *bytes < 4 && (static_cast<u8>(text[*bytes]) & 0xC0) == 0x80) ++*bytes;
    }
    return 1;
}

// The line of the source that `loc` is in, and under it a mark below the `length` bytes there.
void put_source(Writer* w, u32 loc, u32 line, u32 length) {
    Pp* pp = w->s->p->pp;
    const Str text = pp_line_text(pp, loc);
    u32 column = 0;
    if (text.len == 0 || !pp_column(pp, loc, &column)) return;
    const u64 at = column - 1;
    // Of a long line, what is around the place, from the start of a character on.
    u64 from = 0;
    if (text.len > kMaxSourceWidth && at > kMaxSourceWidth / 2) from = at - kMaxSourceWidth / 2;
    while (from != 0 && from < at && (static_cast<u8>(text.data[from]) & 0xC0) == 0x80) ++from;
    char number[16];  // plain-data-ok: snprintf fills it
    const int digits = snprintf(number, sizeof(number), "%5u", line);
    put(w, Str{number, static_cast<u64>(digits)});
    put(w, str_lit(" | "));
    u32 width = 0;
    u32 mark = 0;
    u32 mark_width = 0;
    for (u64 i = from; i < text.len && width < kMaxSourceWidth;) {
        u32 bytes = 0;
        const u32 columns = character_width(text.data + i, text.len - i, width, &bytes);
        if (i <= at) mark = width;
        if (i >= at && i < at + length) mark_width += columns;
        if (text.data[i] == '\t') {
            for (u32 k = 0; k < columns; ++k) w->text.push(' ');
        } else {
            // (No other control character goes to a terminal.)
            put(w, static_cast<u8>(text.data[i]) < 0x20 ? str_lit("?") : Str{text.data + i, bytes});
        }
        width += columns;
        i += bytes;
    }
    if (at >= text.len) mark = width;
    w->text.push('\n');
    for (int k = 0; k < digits; ++k) w->text.push(' ');
    put(w, str_lit(" | "));
    for (u32 k = 0; k < mark; ++k) w->text.push(' ');
    put_color(w, kCaretColor);
    w->text.push('^');
    for (u32 k = 1; k < mark_width; ++k) w->text.push('~');
    put_color(w, kPlain);
    w->text.push('\n');
}

enum class Kind : u8 { Warning, Error, Note };

// "file(line,column): warning: ", up to where the text goes.
void put_head(Writer* w, u32 loc, Kind kind) {
    Pp* pp = w->s->p->pp;
    Str file = str_lit("<unknown>");
    u32 line = 0;
    u32 column = 0;
    put_color(w, kBold);
    if (pp_presumed(pp, loc, &file, &line)) {
        put_file(w, file);
        put(w, str_lit("("));
        put_number(w, line);
        if (!w->options->no_column && pp_column(pp, loc, &column)) {
            put(w, str_lit(","));
            put_number(w, column);
        }
        put(w, str_lit("): "));
    } else {
        put(w, file);
        put(w, str_lit(": "));
    }
    put_color(w, kind == Kind::Warning ? kWarningColor : kind == Kind::Error ? kErrorColor : kNoteColor);
    put(w, kind == Kind::Warning ? str_lit("warning: ") : kind == Kind::Error ? str_lit("error: ") : str_lit("note: "));
    put_color(w, kPlain);
    if (kind != Kind::Note) put_color(w, kBold);
}

void put_tail(Writer* w, u32 loc, u32 length, Str flag, bool by_werror) {
    if (flag.len != 0 && !w->options->no_flag) {
        put(w, by_werror ? str_lit(" [-Werror,-W") : str_lit(" [-W"));
        put(w, flag);
        put(w, str_lit("]"));
    }
    put_color(w, kPlain);
    w->text.push('\n');
    Str file = {};
    u32 line = 0;
    if (!w->options->no_source && pp_presumed(w->s->p->pp, loc, &file, &line)) put_source(w, loc, line, length);
}

// Where the message about token `tok` points: at the token, or for one that a macro's body writes at the macro's use.
struct Place {
    u32 loc;
    u32 length;
};

Place place_of(Sema* s, u32 tok) {
    const Parser* p = s->p;
    Place place = {parse_token_error_loc(p, tok), 0};
    const PpToken& t = p->toks.data[tok];
    if (place.loc == t.loc) {
        place.length = t.length;
        return place;
    }
    // (The macro's name.)
    const Str text = pp_line_text(p->pp, place.loc);
    u32 column = 0;
    if (!pp_column(p->pp, place.loc, &column)) return place;
    for (u64 i = column - 1; i < text.len; ++i, ++place.length) {
        const char c = text.data[i];
        if (!(c == '_' || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9'))) break;
    }
    return place;
}

// The text of a warning about a name, whose place in it is "%". Null for those that sema_diag_text says well enough.
const char* text_with_name(DiagCode code) {
    switch (code) {
        case DiagCode::UnusedVariable: return "the variable '%' is never used";
        case DiagCode::UnusedParameter: return "the parameter '%' is never used";
        case DiagCode::UnusedLabel: return "the label '%' is never used";
        case DiagCode::UnusedButSetVariable: return "the variable '%' is given values that are never read";
        case DiagCode::UnusedButSetParameter: return "the parameter '%' is given values that are never read";
        case DiagCode::DeprecatedDeclaration: return "'%' is deprecated";
        case DiagCode::ShadowedLocal: return "'%' hides a local variable or parameter of the same name";
        case DiagCode::ShadowedMember: return "'%' hides a member of the class of the same name";
        case DiagCode::ShadowedGlobal: return "'%' hides a variable of a namespace of the same name";
        case DiagCode::OverloadedVirtual: return "'%' hides a virtual function of a base class of the same name";
        case DiagCode::ReorderCtor: return "'%' is initialized before what is written ahead of it here: members are initialized in the order the class declares them";
        case DiagCode::UninitializedSelf: return "'%' is used within its own initialization, before it has a value";
        case DiagCode::UninitializedMember: return "the member '%' is used before it has a value";
        case DiagCode::DesignatorOutOfOrder: return "the member '%' is named out of the order the class declares it in";
        case DiagCode::VexingParse: return "this declares '%' as a function, not a variable";
        case DiagCode::UnknownAttribute: return "the attribute '%' is not known, and is ignored";
        case DiagCode::InfiniteRecursion: return "every way through '%' calls it again";
        case DiagCode::ArrayIndexPast: return "the index is past the end of the array '%'";
        case DiagCode::ArrayIndexBefore: return "the index is before the beginning of the array '%'";
        default: return nullptr;
    }
}

const char* note_text(DiagCode code) {
    switch (code) {
        case DiagCode::DeprecatedDeclaration: return "it is marked deprecated here";
        case DiagCode::MismatchedNewDelete: return "it is made here";
        case DiagCode::OverloadedVirtual: return "the hidden function is declared here";
        case DiagCode::ShadowedLocal: case DiagCode::ShadowedMember: case DiagCode::ShadowedGlobal: return "the hidden one is declared here";
        default: return "it is declared here";
    }
}

void put_text(Writer* w, const SemaDiag& diag) {
    Sema* s = w->s;
    const DiagCode code = static_cast<DiagCode>(diag.code);
    const PpToken& tok = s->p->toks.data[diag.tok];
    const char* named = tok.kind == Tok::Identifier ? text_with_name(code) : nullptr;
    for (const char* c = named != nullptr ? named : sema_diag_text(code); *c != 0; ++c) {
        if (named != nullptr && *c == '%') put(w, strtab_get(&s->p->pp->session->idents, StrId{tok.ident}));
        else w->text.push(*c);
    }
    if (diag.detail.len == 0) return;
    put(w, str_lit(": "));
    // (One line, whatever a deprecation's text holds.)
    for (u64 i = 0; i < diag.detail.len; ++i) w->text.push(static_cast<u8>(diag.detail.data[i]) < 0x20 ? ' ' : diag.detail.data[i]);
}

struct PpWarningBits {
    u64 bit;
    u64 more;
};

PpWarningBits pp_warning_bits(u32 which) {
    switch (which) {
        case kPpWarnUndef: return {kWarnUndef, 0};
        case kPpWarnMacroRedefined: return {kWarnMacroRedefined, 0};
        case kPpWarnExtraTokens: return {kWarnExtraTokens, 0};
        case kPpWarnDirective: return {0, kMoreWarningDirective};
        case kPpWarnPragmaMessage: return {0, kMorePragmaMessage};
        default: return {};
    }
}

Str pp_warning_name(u32 which) {
    switch (which) {
        case kPpWarnUndef: return str_lit("undef");
        case kPpWarnMacroRedefined: return str_lit("macro-redefined");
        case kPpWarnExtraTokens: return str_lit("extra-tokens");
        case kPpWarnDirective: return str_lit("#warnings");
        case kPpWarnPragmaMessage: return str_lit("#pragma-messages");
        default: return Str{};
    }
}

// Whether the warning is told at all: its flag is on. (A few checks report without asking.)
bool is_on(const Sema* s, const SemaDiag& diag) {
    const DiagCode code = static_cast<DiagCode>(diag.code);
    const u64 bit = sema_warning_bit(code);
    const u64 more = sema_more_warning_bit(code);
    return diag.severity == static_cast<u8>(DiagSeverity::Warning) && ((bit == 0 && more == 0) || (s->options.warnings & bit) || (s->options.warnings_more & more));
}

bool pp_warning_is_error(const Pp* pp, u32 index, const WarningsAsErrors& as) {
    const PpWarningBits bits = pp_warning_bits(pp->warnings.data[index].warning);
    return ((pp->warnings_as_errors >> index) & 1) || sema_warning_is_error(as, bits.bit, bits.more);
}

}  // namespace

u32 sema_warnings_as_errors(const Sema* s, const WarningsAsErrors& given) {
    // (What a "#pragma clang diagnostic error" names counts as an error in the whole file, not from the pragma on.)
    WarningsAsErrors as = given;
    as.errors |= s->p->diag_error;
    as.errors_more |= s->p->diag_error_more;
    const Pp* pp = s->p->pp;
    u32 errors = 0;
    for (u32 i = 0; i < pp->warnings.count; ++i) errors += pp_warning_is_error(pp, i, as);
    for (u32 i = 0; i < s->diags.count; ++i) {
        const DiagCode code = static_cast<DiagCode>(s->diags.data[i].code);
        errors += is_on(s, s->diags.data[i]) && sema_warning_is_error(as, sema_warning_bit(code), sema_more_warning_bit(code));
    }
    return errors;
}

Str sema_write_warnings(Sema* s, Arena* arena, const MessageOptions& options) {
    const Parser* p = s->p;
    Pp* pp = p->pp;
    if (pp->warnings.count == 0 && s->diags.count == 0) return Str{};
    Writer w = {};
    w.text.init(arena, 4096);
    w.options = &options;
    w.s = s;
    for (u32 i = 0; i < pp->warnings.count; ++i) {
        const PpDiag& diag = pp->warnings.data[i];
        const bool error = pp_warning_is_error(pp, i, options.as_errors);
        put_include_chain(&w, diag.loc);
        put_head(&w, diag.loc, error ? Kind::Error : Kind::Warning);
        put(&w, diag.message);
        put_tail(&w, diag.loc, diag.length, pp_warning_name(diag.warning), error);
        if (diag.note != 0) {
            put_head(&w, diag.note, Kind::Note);
            put(&w, str_lit("it was defined here before"));
            put_tail(&w, diag.note, diag.length, Str{}, false);
        }
    }
    // In the order of the code, whichever check found them.
    u32* order = push_array<u32>(&s->scratch, s->diags.count);
    u32 count = 0;
    for (u32 i = 0; i < s->diags.count; ++i) {
        if (!is_on(s, s->diags.data[i])) continue;
        u32 at = count++;
        for (; at != 0 && s->diags.data[order[at - 1]].tok > s->diags.data[i].tok; --at) order[at] = order[at - 1];
        order[at] = i;
    }
    for (u32 i = 0; i < count; ++i) {
        const SemaDiag& diag = s->diags.data[order[i]];
        const DiagCode code = static_cast<DiagCode>(diag.code);
        const bool error = sema_warning_is_error(options.as_errors, sema_warning_bit(code), sema_more_warning_bit(code));
        const Place place = place_of(s, diag.tok);
        put_include_chain(&w, place.loc);
        put_head(&w, place.loc, error ? Kind::Error : Kind::Warning);
        put_text(&w, diag);
        put_tail(&w, place.loc, place.length, sema_warning_name(code), error);
        // (Where in the macro it is.)
        const PpToken& tok = p->toks.data[diag.tok];
        if (place.loc != tok.loc && tok.loc < kPpScratchBase) {
            put_head(&w, tok.loc, Kind::Note);
            put(&w, str_lit("it is written by a macro here"));
            put_tail(&w, tok.loc, tok.length, Str{}, false);
        }
        if (diag.note != 0) {
            const Place second = place_of(s, diag.note);
            put_head(&w, second.loc, Kind::Note);
            put(&w, str_from_cstr(note_text(code)));
            put_tail(&w, second.loc, second.length, Str{}, false);
        }
    }
    if (pp->warning_count > pp->warnings.count || s->diags.count - s->error_count >= kMaxDiags)
        put(&w, str_lit("note: there may be more warnings than are shown for this file\n"));
    return Str{w.text.data, w.text.count};
}

Str sema_warning_name(DiagCode code) {
    switch (code) {
        case DiagCode::UnusedVariable: return str_lit("unused-variable");
        case DiagCode::UnusedButSetVariable: return str_lit("unused-but-set-variable");
        case DiagCode::UnusedButSetParameter: return str_lit("unused-but-set-parameter");
        case DiagCode::UnusedParameter: return str_lit("unused-parameter");
        case DiagCode::UnusedLabel: return str_lit("unused-label");
        case DiagCode::UnusedExpressionResult: return str_lit("unused-value");
        case DiagCode::UnusedResult: return str_lit("unused-result");
        case DiagCode::UnusedComparison: return str_lit("unused-comparison");
        case DiagCode::SignCompare: return str_lit("sign-compare");
        case DiagCode::FallsOffEnd: return str_lit("return-type");
        case DiagCode::AssignmentAsCondition: case DiagCode::ComparisonChain: case DiagCode::BitwiseBesideComparison: return str_lit("parentheses");
        case DiagCode::UnqualifiedStdCast: return str_lit("unqualified-std-cast-call");
        case DiagCode::SwitchMissesValue: case DiagCode::SwitchValueNotListed: return str_lit("switch");
        case DiagCode::MissingOverride: return str_lit("inconsistent-missing-override");
        case DiagCode::DanglingElse: return str_lit("dangling-else");
        case DiagCode::ReorderCtor: return str_lit("reorder-ctor");
        case DiagCode::DeleteNonVirtualDtor: return str_lit("delete-non-abstract-non-virtual-dtor");
        case DiagCode::DeleteAbstractNonVirtualDtor: return str_lit("delete-abstract-non-virtual-dtor");
        case DiagCode::ShadowedLocal: case DiagCode::ShadowedMember: case DiagCode::ShadowedGlobal: case DiagCode::ShadowedFieldChanged: return str_lit("shadow");
        case DiagCode::ImplicitFallthrough: return str_lit("implicit-fallthrough");
        case DiagCode::BaseInaccessible: return str_lit("inaccessible-base");
        case DiagCode::IgnoredFunctionAttribute: case DiagCode::IgnoredAttribute: return str_lit("ignored-attributes");
        case DiagCode::InfiniteRecursion: return str_lit("infinite-recursion");
        case DiagCode::ReturnStackAddress: return str_lit("return-stack-address");
        case DiagCode::SizeofPointerMemaccess: return str_lit("sizeof-pointer-memaccess");
        case DiagCode::DynamicClassMemaccess: return str_lit("dynamic-class-memaccess");
        case DiagCode::SelfAssign: return str_lit("self-assign");
        case DiagCode::SelfAssignOverloaded: return str_lit("self-assign-overloaded");
        case DiagCode::SelfAssignField: return str_lit("self-assign-field");
        case DiagCode::MismatchedNewDelete: return str_lit("mismatched-new-delete");
        case DiagCode::RangeLoopConstruct: return str_lit("range-loop-construct");
        case DiagCode::OverloadedVirtual: return str_lit("overloaded-virtual");
        case DiagCode::ZeroDivisor: return str_lit("division-by-zero");
        case DiagCode::ShiftPastWidth: return str_lit("shift-count-overflow");
        case DiagCode::ShiftCountNegative: return str_lit("shift-count-negative");
        case DiagCode::StringPlusInt: return str_lit("string-plus-int");
        case DiagCode::EmptyBody: return str_lit("empty-body");
        case DiagCode::UnreachableCode: return str_lit("unreachable-code");
        case DiagCode::UnreachableJump: return str_lit("unreachable-code-aggressive");
        case DiagCode::LogicalNotParentheses: return str_lit("logical-not-parentheses");
        case DiagCode::BitwiseParentheses: return str_lit("bitwise-op-parentheses");
        case DiagCode::ShiftParentheses: return str_lit("shift-op-parentheses");
        case DiagCode::ShiftBesideComparison: return str_lit("overloaded-shift-op-parentheses");
        case DiagCode::LogicalAndInOr: return str_lit("logical-op-parentheses");
        case DiagCode::EqualityParentheses: return str_lit("parentheses-equality");
        case DiagCode::SizeofPointerDiv: return str_lit("sizeof-pointer-div");
        case DiagCode::SizeofArrayDiv: return str_lit("sizeof-array-div");
        case DiagCode::SizeofArrayArgument: return str_lit("sizeof-array-argument");
        case DiagCode::StringCompare: return str_lit("string-compare");
        case DiagCode::SwitchBool: return str_lit("switch-bool");
        case DiagCode::SelfMove: return str_lit("self-move");
        case DiagCode::FormatSecurity: return str_lit("format-security");
        case DiagCode::FormatMissingArguments: return str_lit("format-insufficient-args");
        case DiagCode::FormatExtraArguments: return str_lit("format-extra-args");
        case DiagCode::FormatInvalidSpecifier: return str_lit("format-invalid-specifier");
        case DiagCode::FormatArgumentType: case DiagCode::FormatIncompleteSpecifier: case DiagCode::FormatMeaninglessModifier:
        case DiagCode::FormatStarNotInt: case DiagCode::FormatEmbeddedNul: return str_lit("format");
        case DiagCode::PessimizingMove: return str_lit("pessimizing-move");
        case DiagCode::RedundantMove: return str_lit("redundant-move");
        case DiagCode::BitfieldTruncated: return str_lit("bitfield-constant-conversion");
        case DiagCode::BitfieldTruncatedSingle: return str_lit("single-bit-bitfield-constant-conversion");
        case DiagCode::BitfieldEnumUnsigned: case DiagCode::BitfieldEnumSigned: case DiagCode::BitfieldEnumNarrow: return str_lit("bitfield-enum-conversion");
        case DiagCode::DanglingTemporary: return str_lit("dangling");
        case DiagCode::DanglingParameter: return str_lit("dangling-field");
        case DiagCode::ArrayIndexPast: case DiagCode::ArrayIndexBefore: return str_lit("array-bounds");
        case DiagCode::UninitializedSelf: case DiagCode::UninitializedMember: return str_lit("uninitialized");
        case DiagCode::CharSubscript: return str_lit("char-subscripts");
        case DiagCode::BoolNegatedBitwise: return str_lit("bool-operation");
        case DiagCode::DeleteIncomplete: return str_lit("delete-incomplete");
        case DiagCode::DeprecatedCopy: return str_lit("deprecated-copy");
        case DiagCode::DeprecatedDeclaration: return str_lit("deprecated-declarations");
        case DiagCode::SelfComparison: case DiagCode::ArrayComparison: return str_lit("tautological-compare");
        case DiagCode::VexingParse: return str_lit("vexing-parse");
        case DiagCode::MismatchedTags: return str_lit("mismatched-tags");
        case DiagCode::DefaultedDeleted: return str_lit("defaulted-function-deleted");
        case DiagCode::DesignatorOutOfOrder: return str_lit("reorder-init-list");
        case DiagCode::AddressAlwaysTrue: return str_lit("pointer-bool-conversion");
        case DiagCode::ReferenceAlwaysTrue: case DiagCode::ThisAlwaysTrue: return str_lit("undefined-bool-conversion");
        case DiagCode::LoopConditionNotModified: case DiagCode::LoopSteppedTwice: return str_lit("for-loop-analysis");
        case DiagCode::ConstantChanged: return str_lit("constant-conversion");
        case DiagCode::LiteralChanged: return str_lit("literal-conversion");
        case DiagCode::ConstantNotExact: return str_lit("implicit-const-int-float-conversion");
        case DiagCode::LogicalOfConstant: return str_lit("constant-logical-operand");
        case DiagCode::MainReturnType: return str_lit("main-return-type");
        case DiagCode::UnqualifiedStdCast: return str_lit("unqualified-std-cast-call");
        case DiagCode::SwitchMissesValue: case DiagCode::SwitchValueNotListed: return str_lit("switch");
        case DiagCode::MissingOverride: return str_lit("inconsistent-missing-override");
        case DiagCode::WritableString: return str_lit("writable-strings");
        case DiagCode::MissingFieldInitializer: return str_lit("missing-field-initializers");
        case DiagCode::MissingDesignatedInitializer: return str_lit("missing-designated-field-initializers");
        case DiagCode::MissingBraces: return str_lit("missing-braces");
        case DiagCode::HandlerOfBaseFirst: case DiagCode::ThrowFromNoexcept: return str_lit("exceptions");
        case DiagCode::IntegerToPointer: return str_lit("int-to-pointer-cast");
        case DiagCode::PointerToSmallerInteger: return str_lit("pointer-to-int-cast");
        case DiagCode::UnknownAttribute: return str_lit("unknown-attributes");
        case DiagCode::ExtraQualification: return str_lit("microsoft-extra-qualification");
        case DiagCode::ExtraNamespaceQualification: return str_lit("extra-qualification");
        case DiagCode::BitwiseOfTruths: return str_lit("bitwise-instead-of-logical");
        case DiagCode::UnqualifiedFriend: return str_lit("microsoft-unqualified-friend");
        case DiagCode::ExportedDeclaration: return str_lit("dllexport-explicit-instantiation-decl");
        case DiagCode::InlineReopened: return str_lit("inline-namespace-reopened-noninline");
        case DiagCode::ExternInitialized: return str_lit("extern-initializer");
        case DiagCode::VariableNamedMain: case DiagCode::BoolFromMain: return str_lit("main");
        case DiagCode::UnevaluatedEffect: return str_lit("unevaluated-expression");
        case DiagCode::ReservedLiteralSuffix: return str_lit("user-defined-literals");
        case DiagCode::SpecializationStorage: return str_lit("explicit-specialization-storage-class");
        case DiagCode::VolatileChanged: case DiagCode::VolatileValue: case DiagCode::VolatileParameter: case DiagCode::VolatileResult: return str_lit("deprecated-volatile");
        case DiagCode::NothingDeclared: case DiagCode::DeclaresNothing: case DiagCode::TypedefNoName: return str_lit("missing-declarations");
        case DiagCode::PureVirtualCall: return str_lit("call-to-pure-virtual-from-ctor-dtor");
        case DiagCode::NullDereference: return str_lit("null-dereference");
        case DiagCode::Unsequenced: return str_lit("unsequenced");
        case DiagCode::XorAsPower: return str_lit("xor-used-as-pow");
        case DiagCode::TransposedMemset: return str_lit("memset-transposed-args");
        case DiagCode::AbsoluteValueWrong: return str_lit("absolute-value");
        default: return Str{};
    }
}

}  // namespace uc
