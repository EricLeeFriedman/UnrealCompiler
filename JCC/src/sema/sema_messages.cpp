// Writes the errors and warnings of a compile for its user (sema_messages.h).
#include "sema/sema_messages.h"

#include <cstdio>
#include <cstring>

#include "parse/parse.h"
#include "parse/parse_internal.h"

namespace uc {

namespace {

constexpr u32 kTabStop = 8;
constexpr u32 kMaxSourceWidth = 160;  // of a line shown: a longer one is cut to what is around the place

struct Writer {
    Array<char> text;
    const MessageOptions* options;
    const Parser* p;
    bool whole_chains;  // each message has all of its #includes, also those the one before has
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
    Pp* pp = w->p->pp;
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
    Pp* pp = w->p->pp;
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
    Pp* pp = w->p->pp;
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
    if (!w->options->no_source && pp_presumed(w->p->pp, loc, &file, &line)) put_source(w, loc, line, length);
}

// Where the message about token `tok` points: at the token, or for one that a macro's body writes at the macro's use.
struct Place {
    u32 loc;
    u32 length;
};

Place place_of(const Parser* p, u32 tok) {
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
        case DiagCode::UnusedLambdaCapture: return "lambda capture '%' is not used";
        case DiagCode::IgnoredQualifiers: return "'%' on the type a function returns has no effect";
        case DiagCode::TypeStorageIgnored: return "'%' has no effect where only a type is declared";
        case DiagCode::VirtualTwice: return "'virtual' is written twice";
        case DiagCode::SwitchNoMatch: return "no case matches the value of this switch";
        case DiagCode::MutableReference: return "'mutable' on a reference is Microsoft's extension";
        case DiagCode::UnusedLocalTypedef: return "unused typedef '%'";
        case DiagCode::UnusedPrivateField: return "private field '%' is not used";
        case DiagCode::CastDropsQualifier: return "cast drops a 'const' or 'volatile' qualifier";
        case DiagCode::ExtraSemiOutside: return "extra ';' outside of a function is incompatible with C++98";
        case DiagCode::ExtraSemiInClass: return "extra ';' inside a class";
        case DiagCode::ExtraSemiAfterFunction: return "extra ';' after member function definition";
        case DiagCode::ExtraSemiStatement: return "empty statement has no effect; remove the ';'";
        case DiagCode::ZeroAsNull: return "zero as null pointer constant";
        case DiagCode::UnknownEscape: return "there is no such escape sequence, so the backslash is dropped";
        case DiagCode::MultiCharacter: return "a character literal with more than one character has a value the compiler chooses";
        case DiagCode::AddressComparedToNull: return "an address is never null, so this comparison always says the same";
        case DiagCode::ReferenceComparedToNull: return "a reference always refers to an object, so its address is never null";
        case DiagCode::ThisComparedToNull: return "'this' is never null, so a compiler may take this comparison to say the same always";
        case DiagCode::OrderedFunctionPointers: return "functions have no order: compare their pointers only with == and !=";
        case DiagCode::NoreturnReturns: return "a function declared never to return, returns";
        case DiagCode::ClassReturnedToC: return "extern \"C\" function returns a class that C code cannot take";
        case DiagCode::DllAttributeDropped: return "'%' is declared again without 'dllimport', so it is no longer only imported";
        case DiagCode::DllAttributeAdded: return "'%' was first declared with no 'dllimport' or 'dllexport', which a later declaration should not add";
        case DiagCode::ConversionNeverUsed: return "this conversion function is never used: the class itself or its base needs none";
        case DiagCode::GlobalConstructor: return "declaration requires a global constructor";
        case DiagCode::GlobalDestructor: return "declaration requires a global destructor";
        case DiagCode::ExitTimeDestructor: return "declaration requires an exit-time destructor";
        case DiagCode::StringConvertedToBool: return "a string literal converted to bool is always true";
        case DiagCode::UnusedConstVariable: return "the variable '%' is never used";
        case DiagCode::UnusedParameter: return "the parameter '%' is never used";
        case DiagCode::UnusedLabel: return "the label '%' is never used";
        case DiagCode::UnusedButSetVariable: return "the variable '%' is given values that are never read";
        case DiagCode::UnusedButSetParameter: return "the parameter '%' is given values that are never read";
        case DiagCode::DeprecatedDeclaration: return "'%' is deprecated";
        case DiagCode::ShadowedLocal: return "'%' hides a local variable or parameter of the same name";
        case DiagCode::ShadowedMember: return "'%' hides a member of the class of the same name";
        case DiagCode::ShadowedGlobal: return "'%' hides a variable of a namespace of the same name";
        case DiagCode::OverloadedVirtual: return "'%' hides a virtual function of a base class of the same name";
        case DiagCode::ReorderCtor: return "'%' is initialized after what is written next here, which the class declares first";
        case DiagCode::LoopConditionNotModified: return "nothing in the loop changes '%', which its condition reads";
        case DiagCode::UninitializedLocal: return "variable '%' is uninitialized when used here: give it a value where it is declared";
        case DiagCode::UninitializedSelf: return "'%' is used within its own initialization, before it has a value";
        case DiagCode::UninitializedMember: return "the member '%' is used before it has a value";
        case DiagCode::DesignatorOutOfOrder: return "the member '%' is named out of the order the class declares it in";
        case DiagCode::BuiltinArgument: return "'%' cannot take these arguments";
        case DiagCode::VexingParse: return "this declares '%' as a function, not a variable";
        case DiagCode::UnknownAttribute: return "the attribute '%' is not known, and is ignored";
        case DiagCode::InfiniteRecursion: return "every way through '%' calls it again";
        case DiagCode::ArrayIndexPast: return "the index is past the end of the array '%'";
        case DiagCode::ArrayIndexBefore: return "the index is before the beginning of the array '%'";
        case DiagCode::UndeclaredIdentifier: return "'%' is not declared";
        case DiagCode::TypeAsValue: return "'%' is a type, and a value is wanted";
        case DiagCode::UnknownTypeName: return "there is no type named '%'";
        case DiagCode::NoMember: return "there is no member named '%'";
        case DiagCode::OverridesNothing: return "'%' says override or final, but no base class has a virtual function of that name with these parameters";
        case DiagCode::NoMatchingFunction: return "no function '%' can take these arguments";
        case DiagCode::AmbiguousCall: return "more than one function '%' fits these arguments equally well";
        case DiagCode::DeletedFunction: return "'%' needs a function that is deleted";
        case DiagCode::MemberNotAccessible: return "'%' is private or protected and not accessible here";
        case DiagCode::ConstexprNotConstant: return "the constexpr variable '%' is not given a constant value";
        case DiagCode::ConstWithoutValue: return "the const variable '%' is declared without a value";
        case DiagCode::MemberInTwoBases: return "a member named '%' is in two base classes of the object's class";
        case DiagCode::DefinesNoMember: return "'%' is defined here, but its class or namespace does not declare it so";
        case DiagCode::FunctionRedefined: return "the function '%' is defined twice with the same type";
        case DiagCode::NeedsCompareHeader: return "operator<=> needs std::strong_ordering: include <compare>";
        case DiagCode::SpaceshipSigns: return "'<=>' of a signed and an unsigned number: convert one of them";
        case DiagCode::ComparisonNotFriend: return "a defaulted comparison has to be a member or a friend of the class";
        case DiagCode::PlaceholderConstraint: return "the type deduced for this 'auto' does not satisfy its concept";
        case DiagCode::FriendDefaultArgument: return "a friend declaration with a default argument has to define the function";
        case DiagCode::VariableRedefined: return "the variable '%' is defined twice";
        case DiagCode::LocalRedefined: return "'%' is declared twice in one block";
        case DiagCode::ClassRedefined: return "'%' is defined twice in one scope";
        case DiagCode::EnumeratorRedefined: return "the enumerator '%' is declared twice in one scope";
        case DiagCode::FunctionConflicting: return "the function '%' is declared again with a different type";
        case DiagCode::VariableConflicting: return "the variable '%' is declared again with a different type";
        case DiagCode::TypedefConflicting: return "the typedef '%' is declared again as another type";
        case DiagCode::MemberRedeclared: return "a member '%', or a function with these parameters, is already declared in the class";
        case DiagCode::MemberInitializerName: return "'%' is no member or base class that can be initialized here";
        case DiagCode::MemberWithoutObject: return "the member function '%' is not static and is called without an object";
        case DiagCode::FieldWithoutObject: return "the member '%' is not static and is named where there is no object";
        case DiagCode::MemberNotCalled: return "the member function '%' is named and not called";
        case DiagCode::NotCaptured: return "'%' is used in a lambda that does not capture it";
        case DiagCode::UndeclaredLabel: return "there is no label '%' in the function";
        case DiagCode::LabelRedefined: return "a label '%' is already in the function";
        case DiagCode::TemplateArgumentsNeeded: return "the class template '%' is named without its template arguments, where nothing deduces them";
        case DiagCode::NoDeductionGuide: return "nothing says what the template arguments of '%' are: no constructor or deduction guide fits";
        case DiagCode::ReferenceWithoutInitializer: return "the reference '%' is declared without an initializer";
        case DiagCode::AutoWithoutInitializer: return "'%' is declared 'auto' and has no initializer to deduce its type from";
        default: return nullptr;
    }
}

const char* note_text(DiagCode code) {
    switch (code) {
        case DiagCode::DeprecatedDeclaration: return "it is marked deprecated here";
        case DiagCode::MismatchedNewDelete: return "it is made here";
        case DiagCode::DeletedFunction: return "it is declared deleted here";
        case DiagCode::MemberNotAccessible: return "it is declared here, not as a public member";
        case DiagCode::OverridesNothing: return "a base class has this function of the same name";
        case DiagCode::MemberOfUndefined: return "the class is declared here, without its members";
        case DiagCode::AssignInConstFunction: return "the function is declared const here";
        case DiagCode::AssignToConstNamed: return "it is declared const here";
        case DiagCode::OverloadedVirtual: return "the hidden function is declared here";
        case DiagCode::ShadowedLocal: case DiagCode::ShadowedMember: case DiagCode::ShadowedGlobal: return "the hidden one is declared here";
        case DiagCode::FunctionRedefined: case DiagCode::VariableRedefined: case DiagCode::LocalRedefined: case DiagCode::ClassRedefined:
        case DiagCode::EnumeratorRedefined: case DiagCode::FunctionConflicting: case DiagCode::VariableConflicting:
        case DiagCode::TypedefConflicting: case DiagCode::MemberRedeclared: return "the first one is here";
        default: return "it is declared here";
    }
}

// The message that "static_assert(condition, "message")" gives, its escapes as they are written there. `at` is the condition's first token.
void put_assert_message(Writer* w, u32 at) {
    const Array<PpToken>& toks = w->p->toks;
    u32 end = at;
    for (u32 depth = 0; end < toks.count && toks.data[end].kind != Tok::Semi; ++end) {
        const Tok kind = toks.data[end].kind;
        if (kind == Tok::LParen) ++depth;
        if (kind == Tok::RParen && depth-- == 0) break;
    }
    u32 first = end;
    while (first > at && toks.data[first - 1].kind == Tok::StringLiteral) --first;
    if (first == end || first <= at || toks.data[first - 1].kind != Tok::Comma) return;
    put(w, str_lit(": "));
    for (u32 i = first; i < end; ++i) {
        const Str text = pp_spelling(w->p->pp, w->text.arena, toks.data[i]);
        const bool plain = text.len >= 2 && text.data[0] == '"' && text.data[text.len - 1] == '"';
        put(w, plain ? Str{text.data + 1, text.len - 2} : text);
    }
}

// Whether `a` becomes `b` by one letter added, left out or changed, or two side by side exchanged.
bool one_letter_off(Str a, Str b) {
    const u64 shorter = a.len < b.len ? a.len : b.len;
    if (shorter < 3 || (a.len > b.len ? a.len - b.len : b.len - a.len) > 1) return false;
    u64 same = 0;
    while (same < shorter && a.data[same] == b.data[same]) ++same;
    u64 tail = 0;
    while (tail < shorter - same && a.data[a.len - 1 - tail] == b.data[b.len - 1 - tail]) ++tail;
    const u64 left_a = a.len - same - tail, left_b = b.len - same - tail;
    if (left_a + left_b == 1) return true;
    if (left_a == 1 && left_b == 1) return true;
    return left_a == 2 && left_b == 2 && a.data[same] == b.data[same + 1] && a.data[same + 1] == b.data[same];
}

// Whether what `decl` declares can still be named at `tok`: no brace around the declaration has closed by then.
bool in_reach(const Parser* p, const Decl& decl, u32 tok) {
    if (decl.tok >= tok) return false;
    const bool param = decl.kind == DeclKind::Param;
    u32 depth = 0;
    bool body = false;
    for (u32 i = decl.tok + 1; i < tok; ++i) {
        const Tok kind = p->toks.data[i].kind;
        if (kind == Tok::LBrace) {
            ++depth;
            body = true;
        } else if (kind == Tok::RBrace) {
            if (depth == 0) return false;
            if (--depth == 0 && param) return false;  // (the end of its function)
        } else if (kind == Tok::Semi && param && !body && depth == 0) {
            return false;  // (of a function only declared)
        }
    }
    return true;
}

bool names_a_type(DeclKind kind) {
    return kind == DeclKind::Class || kind == DeclKind::Enum || kind == DeclKind::Typedef || kind == DeclKind::ClassTemplate || kind == DeclKind::AliasTemplate;
}

bool names_a_value(DeclKind kind) {
    return kind == DeclKind::Var || kind == DeclKind::Param || kind == DeclKind::Function || kind == DeclKind::Enumerator || kind == DeclKind::Field ||
           kind == DeclKind::FunctionTemplate || kind == DeclKind::VarTemplate || kind == DeclKind::Binding;
}

// The name of `decl` if `written` is one letter off it, else an empty one.
Str near_name(const Parser* p, const Decl& decl, Str written) {
    if (decl.name == 0 || decl.name >= kNameSpecial || (decl.flags & (kDeclHidden | kDeclFriend))) return Str{};
    const Str name = strtab_get(&p->pp->session->idents, StrId{decl.name});
    return name.len != 0 && name.data[0] != '_' && one_letter_off(written, name) ? name : Str{};
}

// The class whose member function's body `tok` is in, wherever that is written; 0 for none.
u32 class_of_body(const Parser* p, u32 tok) {
    for (u32 i = p->decls.count - 1; i != 0; --i) {
        const Decl& d = p->decls.data[i];
        if (d.kind != DeclKind::Function || d.tok >= tok || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body) continue;
        u32 depth = 0;
        u32 at = p->nodes.data[d.init].tok;
        for (; at < tok; ++at) {
            const Tok kind = p->toks.data[at].kind;
            if (kind == Tok::LBrace) ++depth;
            else if (kind == Tok::RBrace && (depth == 0 || --depth == 0)) break;
        }
        if (at != tok || depth == 0) continue;
        const Scope& home = p->scopes.data[d.scope];
        if (home.kind == ScopeKind::Class && home.owner != 0 && p->decls.data[home.owner].kind == DeclKind::Class) return home.owner;
    }
    return 0;
}

// The first member of class `cls`, or of its bases, that `written` is one letter off.
Str near_member(const Parser* p, u32 cls_decl, Str written) {
    u32 classes[16] = {cls_decl};
    u32 count = 1;
    for (u32 at = 0; at < count; ++at) {
        const Decl& cls = p->decls.data[classes[at]];
        for (u32 i = cls.first_child; i != 0; i = p->decls.data[i].next) {
            const Str name = near_name(p, p->decls.data[i], written);
            if (name.len != 0 && names_a_value(p->decls.data[i].kind)) return name;
        }
        for (u32 link = p->scopes.data[cls.own_scope].first_link; link != 0 && count < 16; link = p->links.data[link].next) {
            const u32 owner = p->scopes.data[p->links.data[link].scope].owner;
            if (owner != 0 && p->decls.data[owner].kind == DeclKind::Class) classes[count++] = owner;
        }
    }
    return Str{};
}

// The name written one letter off that was probably meant, or an empty one. Looked for only now, when there is an error.
Str meant_name(const Parser* p, const SemaDiag& diag, DiagCode code) {
    const PpToken& tok = p->toks.data[diag.tok];
    const bool member = code == DiagCode::NoMember;
    const bool type = code == DiagCode::UnknownTypeName;
    if (tok.kind != Tok::Identifier || (!member && !type && code != DiagCode::UndeclaredIdentifier) || (member && diag.among == 0)) return Str{};
    // (What "::" qualifies is looked for in one place, which the names around are not.)
    if (!member && diag.tok != 0 && p->toks.data[diag.tok - 1].kind == Tok::ColonColon) return Str{};
    const Str written = strtab_get(&p->pp->session->idents, StrId{tok.ident});
    if (member) return near_member(p, diag.among, written);
    // The one declared last of those that can be named there.
    for (u32 i = p->decls.count - 1; i != 0; --i) {
        const Decl& decl = p->decls.data[i];
        if (decl.kind == DeclKind::Field || !(type ? names_a_type(decl.kind) : names_a_value(decl.kind))) continue;
        const Str name = near_name(p, decl, written);
        if (name.len != 0 && in_reach(p, decl, diag.tok)) return name;
    }
    // A member named with no object, in a member function: the class's, those declared further on too.
    const u32 cls = type ? 0 : class_of_body(p, diag.tok);
    return cls != 0 ? near_member(p, cls, written) : Str{};
}

// kDeclPrivate or kDeclProtected, as the member named at token `tok` is declared; 0 where that is not told.
static u8 access_of_member_at(const Parser* p, u32 tok) {
    for (u32 i = 1; tok != 0 && i < p->decls.count; ++i) {
        const Decl& d = p->decls.data[i];
        const u8 access = d.reserved & kDeclAccessMask;
        if (d.tok == tok && (access == kDeclPrivate || access == kDeclProtected)) return access;
    }
    return 0;
}

void put_text(Writer* w, const SemaDiag& diag) {
    const DiagCode code = static_cast<DiagCode>(diag.code);
    const PpToken& tok = w->p->toks.data[diag.tok];
    // ("operator" alone is the name of none.)
    const char* named = tok.kind == Tok::Identifier && kw_of(tok) != Kw::operator_ ? text_with_name(code) : nullptr;
    const u8 access = code == DiagCode::MemberNotAccessible && named != nullptr ? access_of_member_at(w->p, diag.note) : 0;
    // (The name at the token is not the member's where that is a constructor or destructor of what is made there.)
    const bool other_name = access != 0 && (w->p->toks.data[diag.note].kind != Tok::Identifier || w->p->toks.data[diag.note].ident != tok.ident);
    if (access != 0 && !other_name) named = access == kDeclPrivate ? "'%' is a private member and not accessible here" : "'%' is a protected member and not accessible here";
    if (other_name) named = access == kDeclPrivate ? "a private member is needed here, where it is not accessible" : "a protected member is needed here, where it is not accessible";
    // (A deleted function named where it is called: it is the one that is deleted.)
    if (code == DiagCode::DeletedFunction && named != nullptr && diag.note != 0 && w->p->toks.data[diag.note].kind == Tok::Identifier &&
        w->p->toks.data[diag.note].ident == tok.ident) named = "'%' is deleted";
    // (Which of '.' and '->' is wrong of what, and a value that is returned goes to no variable.)
    if (code == DiagCode::MemberOfNonClass && diag.tok != 0) {
        if (w->p->toks.data[diag.tok - 1].kind == Tok::Period && diag.detail.len > 2 && diag.detail.data[diag.detail.len - 2] == '*')
            named = "this is a pointer, so its members are reached with '->', not '.'";
    }
    if (code == DiagCode::InvalidConversion && diag.tok != 0 && diag.detail.len != 0) {
        const PpToken& before = w->p->toks.data[diag.tok - 1];
        if ((before.kind == Tok::Identifier && kw_of(before) == Kw::return_) || (tok.kind == Tok::Identifier && kw_of(tok) == Kw::return_)) named = "the value cannot be converted to what the function returns";
    }
    // (The class is named, and the member that was wanted of it.)
    if (code == DiagCode::MemberOfUndefined && tok.kind == Tok::Identifier && diag.among != 0 && w->p->decls.data[diag.among].name != 0) {
        put(w, str_lit("'"));
        put(w, strtab_get(&w->p->pp->session->idents, StrId{w->p->decls.data[diag.among].name}));
        put(w, str_lit("' is only declared here, not defined, so '"));
        put(w, strtab_get(&w->p->pp->session->idents, StrId{tok.ident}));
        put(w, str_lit("' cannot be looked up in it (is the header that defines it included?)"));
        return;
    }
    // (The one that was to be changed is named.)
    if ((code == DiagCode::AssignInConstFunction || code == DiagCode::AssignToConstNamed) && diag.among != 0 && w->p->decls.data[diag.among].name != 0 && w->p->decls.data[diag.among].name < kNameSpecial) {
        put(w, str_lit("'"));
        put(w, strtab_get(&w->p->pp->session->idents, StrId{w->p->decls.data[diag.among].name}));
        put(w, code == DiagCode::AssignInConstFunction ? str_lit("' is a member, and a const member function cannot change it") : str_lit("' is declared const, so it cannot be changed"));
        return;
    }
    for (const char* c = named != nullptr ? named : sema_diag_text(code); *c != 0; ++c) {
        if (named != nullptr && *c == '%') put(w, strtab_get(&w->p->pp->session->idents, StrId{tok.ident}));
        else w->text.push(*c);
    }
    if (code == DiagCode::StaticAssertFailed) put_assert_message(w, diag.tok);
    // (Which class the member was looked for in.)
    if (code == DiagCode::NoMember && diag.among != 0 && w->p->decls.data[diag.among].name != 0) {
        put(w, str_lit(" in '"));
        put(w, strtab_get(&w->p->pp->session->idents, StrId{w->p->decls.data[diag.among].name}));
        put(w, str_lit("'"));
    }
    const Str meant = meant_name(w->p, diag, code);
    if (meant.len != 0) {
        put(w, str_lit("; did you mean '"));
        put(w, meant);
        put(w, str_lit("'?"));
    }
    if (diag.detail.len == 0) return;
    put(w, str_lit(": "));
    // (One line, whatever a deprecation's text holds.)
    for (u64 i = 0; i < diag.detail.len; ++i) w->text.push(static_cast<u8>(diag.detail.data[i]) < 0x20 ? ' ' : diag.detail.data[i]);
}


WarningSet pp_warning_bits(u32 which) {
    switch (which) {
        case kPpWarnUndef: return {{kWarnUndef}};
        case kPpWarnMacroRedefined: return {{kWarnMacroRedefined}};
        case kPpWarnExtraTokens: return {{kWarnExtraTokens}};
        case kPpWarnDirective: return {{0, kMoreWarningDirective}};
        case kPpWarnPragmaMessage: return {{0, kMorePragmaMessage}};
        case kPpWarnComment: return {{0, 0, kThirdComment}};
        case kPpWarnInvalidToken: return {{0, 0, kThirdInvalidToken}};
        case kPpWarnBackslashSpace: return {{0, 0, kThirdBackslashSpace}};
        case kPpWarnIgnoredPragma: return {{0, 0, kThirdIgnoredPragmas}};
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
        case kPpWarnComment: return str_lit("comment");
        case kPpWarnInvalidToken: return str_lit("invalid-pp-token");
        case kPpWarnBackslashSpace: return str_lit("backslash-newline-escape");
        case kPpWarnIgnoredPragma: return str_lit("ignored-pragmas");
        default: return Str{};
    }
}

// Whether the warning is told at all: its flag is on. (A few checks report without asking.)
bool is_on(const Sema* s, const SemaDiag& diag) {
    const DiagCode code = static_cast<DiagCode>(diag.code);
    const u64 bit = sema_warning_bit(code);
    const u64 more = sema_more_warning_bit(code);
    const u64 third = sema_third_warning_bit(code);
    return diag.severity == static_cast<u8>(DiagSeverity::Warning) && ((bit == 0 && more == 0 && third == 0) || warnings_any(s->options.warnings, WarningSet{{bit, more, third}}));
}

bool pp_warning_is_error(const Pp* pp, u32 index, const WarningsAsErrors& as) {
    return ((pp->warnings_as_errors >> index) & 1) || sema_warning_is_error(as, pp_warning_bits(pp->warnings.data[index].warning));
}

}  // namespace

u32 sema_warnings_as_errors(const Sema* s, const WarningsAsErrors& given) {
    // (What a "#pragma clang diagnostic error" names counts as an error in the whole file, not from the pragma on.)
    WarningsAsErrors as = given;
    warnings_turn_on(&as.errors, s->p->diag_error);
    const Pp* pp = s->p->pp;
    u32 errors = 0;
    for (u32 i = 0; i < pp->warnings.count; ++i) errors += pp_warning_is_error(pp, i, as);
    for (u32 i = 0; i < s->diags.count; ++i) {
        const DiagCode code = static_cast<DiagCode>(s->diags.data[i].code);
        errors += is_on(s, s->diags.data[i]) && sema_warning_is_error(as, sema_warning_bits(code));
    }
    return errors;
}

namespace {

// The start of a message at `loc`: the #includes that lead there, and its head.
void begin_message(Writer* w, u32 loc, Kind kind) {
    if (w->whole_chains) w->last_include = 0;
    put_include_chain(w, loc);
    put_head(w, loc, kind);
}

void write_pp_error(Writer* w, const PpDiag& diag) {
    begin_message(w, diag.loc, Kind::Error);
    put(w, diag.message);
    put_tail(w, diag.loc, 1, Str{}, false);
}

void write_pp_warning(Writer* w, u32 index) {
    const PpDiag& diag = w->p->pp->warnings.data[index];
    const bool error = pp_warning_is_error(w->p->pp, index, w->options->as_errors);
    begin_message(w, diag.loc, error ? Kind::Error : Kind::Warning);
    put(w, diag.message);
    put_tail(w, diag.loc, diag.length, pp_warning_name(diag.warning), error);
    if (diag.note != 0) {
        put_head(w, diag.note, Kind::Note);
        put(w, str_lit("it was defined here before"));
        put_tail(w, diag.note, diag.length, Str{}, false);
    }
}

// Past the macro that is used at `loc`: past the ")" that closes its arguments, on a later line perhaps, or past its name.
static u32 after_macro_use(const Parser* p, u32 loc, u32 name_length) {
    u32 column = 0;
    if (!pp_column(p->pp, loc, &column) || column == 0) return loc + name_length;
    u32 line = loc - (column - 1);
    u32 i = column - 1 + name_length;
    u32 depth = 0;
    char quote = 0;
    for (u32 lines = 0; lines < 32; ++lines) {
        const Str text = pp_line_text(p->pp, line);
        for (; i < text.len; ++i) {
            const char c = text.data[i];
            if (quote != 0) {
                if (c == '\\') ++i;
                else if (c == quote) quote = 0;
                continue;
            }
            if (depth == 0 && c != '(' && c != ' ' && c != '\t') return loc + name_length;
            if (c == '(') ++depth;
            if (c == ')' && --depth == 0) return line + i + 1;
            if (c == '"' || c == '\'') quote = c;
        }
        // (The next line, whether this one ends in one character or two.)
        u32 next = line + static_cast<u32>(text.len) + 1;
        if (!pp_column(p->pp, next, &column)) break;
        if (column != 1) {
            ++next;
            if (!pp_column(p->pp, next, &column) || column != 1) break;
        }
        line = next;
        i = 0;
    }
    return loc + name_length;
}

// (Where in the macro a message's token is, for one a macro writes.)
void put_macro_note(Writer* w, u32 tok_index, const Place& place) {
    const PpToken& tok = w->p->toks.data[tok_index];
    if (place.loc == tok.loc || tok.loc >= kPpScratchBase) return;
    put_head(w, tok.loc, Kind::Note);
    put(w, str_lit("it is written by a macro here"));
    put_tail(w, tok.loc, tok.length, Str{}, false);
}

void write_parse_error(Writer* w, const ParseDiag& diag) {
    Place place = place_of(w->p, diag.tok);
    // (What is missing after something is told at the end of that, not at what comes next, lines below perhaps.)
    if (strncmp(diag.message, "expected ';' after", 18) == 0 && diag.tok != 0) {
        const PpToken& before = w->p->toks.data[diag.tok - 1];
        const Place use = place_of(w->p, diag.tok - 1);
        if (use.loc == before.loc || use.length != 0) {
            place = {use.loc == before.loc ? before.loc + before.length : after_macro_use(w->p, use.loc, use.length), 1};
            begin_message(w, place.loc, Kind::Error);
            put(w, str_from_cstr(diag.message));
            return put_tail(w, place.loc, place.length, Str{}, false);
        }
    }
    begin_message(w, place.loc, Kind::Error);
    const PpToken& at = w->p->toks.data[diag.tok];
    if (strcmp(diag.message, "a type name that is not declared") == 0 && at.kind == Tok::Identifier) {
        put(w, str_lit("there is no type named '"));
        put(w, strtab_get(&w->p->pp->session->idents, StrId{at.ident}));
        put(w, str_lit("'"));
    } else {
        put(w, str_from_cstr(diag.message));
    }
    put_tail(w, place.loc, place.length, Str{}, false);
    put_macro_note(w, diag.tok, place);
}

// "because 'sizeof(T) > 4' is false", with the tokens as they are written.
static void put_unmet(Writer* w, const UnmetText& unmet) {
    put(w, str_lit("because '"));
    const Array<PpToken>& toks = w->p->toks;
    const u32 end = unmet.end < unmet.first + 24 ? unmet.end : unmet.first + 24;
    for (u32 i = unmet.first; i < end && i < toks.count; ++i) {
        if (i != unmet.first && toks.data[i].loc != toks.data[i - 1].loc + toks.data[i - 1].length) put(w, str_lit(" "));
        put(w, pp_spelling(w->p->pp, w->text.arena, toks.data[i]));
    }
    if (end < unmet.end) put(w, str_lit(" ..."));
    switch (unmet.how) {
        case UnmetPart::NoType: put(w, str_lit("' names no type")); break;
        case UnmetPart::Invalid: put(w, str_lit("' is not valid")); break;
        case UnmetPart::NotMet: put(w, str_lit("' does not give what is required of it")); break;
        case UnmetPart::False:
        case UnmetPart::None: put(w, str_lit("' is false")); break;
    }
}

// The token the message of `code` about `tok` is put at: where clang puts its own. (Asked only of a diagnostic that is
// written, so what it looks at costs code without one nothing.)
static bool told_kind(const Parser* p, u32 tok, Tok kind) { return tok < p->toks.count && p->toks.data[tok].kind == kind; }

// "override" or "final", which are words only there.
static bool told_virt_word(const Parser* p, u32 tok) {
    const Str text = pp_line_text(p->pp, p->toks.data[tok].loc);
    u32 column = 0;
    if (!pp_column(p->pp, p->toks.data[tok].loc, &column) || column == 0 || column - 1 + p->toks.data[tok].length > text.len) return false;
    const Str word = {text.data + column - 1, p->toks.data[tok].length};
    return str_eq(word, str_lit("override")) || str_eq(word, str_lit("final"));
}

// Where the name "a.b", "(h).x" or "N::f" that ends at `tok` starts.
static u32 told_start(const Parser* p, u32 tok) {
    for (u32 steps = 0; steps < 32 && tok >= 2 && (told_kind(p, tok - 1, Tok::ColonColon) || told_kind(p, tok - 1, Tok::Period) || told_kind(p, tok - 1, Tok::Arrow)); ++steps) {
        u32 at = tok - 2;
        if (told_kind(p, at, Tok::RParen) || told_kind(p, at, Tok::RSquare)) {
            for (u32 depth = 0; at > 1; --at) {
                const Tok kind = p->toks.data[at].kind;
                if (kind == Tok::RParen || kind == Tok::RSquare) ++depth;
                if ((kind == Tok::LParen || kind == Tok::LSquare) && --depth == 0) break;
            }
            if (told_kind(p, at - 1, Tok::Identifier)) --at;
        }
        tok = at;
    }
    return tok;
}

// Whether the tokens before `tok`, "T x =", "T* x{" or "T x(", declare the name two before it.
static bool told_initializes(const Parser* p, u32 tok) {
    if (tok < 3 || !(told_kind(p, tok - 1, Tok::Equal) || told_kind(p, tok - 1, Tok::LBrace) || told_kind(p, tok - 1, Tok::LParen)) || !told_kind(p, tok - 2, Tok::Identifier)) return false;
    const Tok before = p->toks.data[tok - 3].kind;
    if (before == Tok::Star || before == Tok::Amp || before == Tok::AmpAmp || before == Tok::Greater) return true;
    if (before != Tok::Identifier) return false;
    const Kw word = kw_of(p->toks.data[tok - 3]);
    return word != Kw::return_ && word != Kw::throw_ && word != Kw::new_ && word != Kw::case_;
}

// The name that "name = ...tok..." initializes, or the start of what "return ...tok..." gives back, where `tok` stands
// inside that and in no brackets of its own, or 0.
static u32 told_initialized_name(const Parser* p, u32 tok) {
    u32 depth = 0;
    for (u32 at = tok - 1, steps = 0; at > 2 && steps < 64; --at, ++steps) {
        const Tok kind = p->toks.data[at].kind;
        if (kind == Tok::RParen || kind == Tok::RSquare || kind == Tok::RBrace) {
            ++depth;
        } else if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
            if (depth == 0) return 0;
            --depth;
        } else if (depth == 0) {
            // ("return c\n ? a : b;" is told where what is returned starts.)
            if (kind == Tok::Identifier && kw_of(p->toks.data[at]) == Kw::return_) return at + 1;
            if (kind == Tok::Semi || kind == Tok::Comma) return 0;
            if (kind != Tok::Equal) continue;
            // (A member's default initializer is told where it is written.)
            if (!told_initializes(p, at + 1)) return 0;
            for (u32 i = 1; i < p->decls.count; ++i) {
                if (p->decls.data[i].tok == at - 1 && p->decls.data[i].kind == DeclKind::Field) return 0;
            }
            return at - 1;
        }
    }
    return 0;
}

static bool told_assigns(const Parser* p, u32 tok) {
    if (tok >= p->toks.count) return false;
    switch (p->toks.data[tok].kind) {
        case Tok::Equal: case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual: case Tok::PercentEqual:
        case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: case Tok::AmpEqual: case Tok::CaretEqual: case Tok::PipeEqual: return true;
        default: return false;
    }
}

// The bracket that opens the list "(a, b" or "{a, b" that `tok` is an item of, or 0.
static u32 told_open(const Parser* p, u32 tok) {
    u32 depth = 0;
    for (u32 at = tok - 1, steps = 0; at > 1 && steps < 256; --at, ++steps) {
        const Tok kind = p->toks.data[at].kind;
        if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) ++depth;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) {
            if (depth == 0) return at;
            --depth;
        }
        if (kind == Tok::Semi) break;
    }
    return 0;
}

static u32 told_token(const Parser* p, DiagCode code, u32 tok) {
    if (tok < 3 || tok + 3 >= p->toks.count) return tok;
    const bool member = told_kind(p, tok - 1, Tok::Period) || told_kind(p, tok - 1, Tok::Arrow);
    const bool named = told_kind(p, tok, Tok::Identifier);
    switch (code) {
        case DiagCode::MemberOfNonClass: return member ? tok - 1 : tok;
        case DiagCode::ObjectNotAllowed:
        case DiagCode::MemberOfFunction: return member ? told_start(p, tok) : tok;
        case DiagCode::NegativeArraySize: return named && told_kind(p, tok + 1, Tok::LSquare) ? tok + 2 : tok;
        case DiagCode::TypeCannotBe:
            if (named && (told_kind(p, tok - 1, Tok::Star) || told_kind(p, tok - 1, Tok::Amp))) return tok - 1;
            return named && told_kind(p, tok + 1, Tok::LSquare) ? tok + 1 : tok;
        case DiagCode::IncompleteType:
            if (named && kw_of(p->toks.data[tok]) == Kw::sizeof_) return tok + 1;
            return named && told_kind(p, tok + 1, Tok::LSquare) ? tok + 1 : tok;
        case DiagCode::AbstractClassObject: return named && told_kind(p, tok + 1, Tok::LSquare) ? tok + 1 : tok;
        case DiagCode::NoRange: return told_kind(p, tok - 1, Tok::Colon) ? tok - 1 : tok;
        case DiagCode::QualifierHasNoMembers: return told_kind(p, tok - 1, Tok::ColonColon) ? told_start(p, tok) : tok;
        case DiagCode::NotConstantExpression:
            if (named && kw_of(p->toks.data[tok]) == Kw::case_) return tok + 1;
            if (told_kind(p, tok, Tok::LParen) && told_kind(p, tok - 1, Tok::Identifier)) return told_start(p, tok - 1);
            return told_kind(p, tok, Tok::Ellipsis) && named == false && told_kind(p, tok - 1, Tok::Identifier) ? tok - 1 : tok;
        case DiagCode::TooManyInitializers: {
            const u32 open = told_open(p, tok);
            // ("A a(o);")
            if (open == tok - 1 && told_initializes(p, tok)) return tok - 2;
            return open > 2 && told_kind(p, open - 1, Tok::Identifier) && (told_kind(p, open - 2, Tok::Colon) || told_kind(p, open - 2, Tok::Comma)) ? open - 1 : tok;
        }
        case DiagCode::DeletedFunction:
        case DiagCode::ConstevalNotConstant:
            if (told_kind(p, tok, Tok::LParen) && told_kind(p, tok - 1, Tok::Identifier)) return told_start(p, tok - 1);
            return named && kw_of(p->toks.data[tok]) == Kw::return_ ? tok + 1 : tok;
        case DiagCode::NotACondition:
            if (told_kind(p, tok + 1, Tok::Question)) return tok + 1;
            if (told_kind(p, tok - 1, Tok::Semi) && told_kind(p, tok - 2, Tok::LParen)) return tok - 3;
            if (told_kind(p, tok, Tok::LParen) && told_kind(p, tok - 1, Tok::Identifier) && !told_kind(p, tok - 2, Tok::LParen)) return told_start(p, tok - 1);
            return told_kind(p, tok - 1, Tok::LParen) && told_kind(p, tok - 2, Tok::Identifier) ? tok - 2 : tok;
        case DiagCode::BaseInTwoPlaces:
        case DiagCode::BaseNotAccessible:
            // ("value(h)", "static_cast<A>(h)" and "T x = h;" are told at h.)
            if (named && told_kind(p, tok + 1, Tok::Less)) {
                for (u32 at = tok + 2, steps = 0; at + 2 < p->toks.count && steps < 64 && !told_kind(p, at, Tok::Semi); ++at, ++steps) {
                    if (told_kind(p, at, Tok::Greater) && told_kind(p, at + 1, Tok::LParen)) return at + 2;
                }
            }
            return named && (told_kind(p, tok + 1, Tok::LParen) || told_kind(p, tok + 1, Tok::Equal)) ? tok + 2 : tok;
        case DiagCode::AmbiguousConversion:
            // (An operator: at what stands after it.)
            if (!named && !told_kind(p, tok, Tok::LParen) && told_kind(p, tok + 1, Tok::Identifier) && (told_kind(p, tok - 1, Tok::Identifier) || told_kind(p, tok - 1, Tok::RParen))) return tok + 1;
            return named && (told_kind(p, tok + 1, Tok::LParen) || told_assigns(p, tok + 1)) ? tok + 2 : tok;
        case DiagCode::InvalidConversion:
        case DiagCode::ClassNotMade:
        case DiagCode::NoMatchingConstructor:
            // ("int (*p)(int) = f;" is told at p.)
            if (told_kind(p, tok - 1, Tok::Equal) && told_kind(p, tok - 2, Tok::RParen) && !told_kind(p, tok + 1, Tok::Less)) {
                for (u32 at = tok - 2, steps = 0; at > 2 && steps < 128 && !told_kind(p, at, Tok::Semi) && !told_kind(p, at, Tok::LBrace); --at, ++steps) {
                    if (told_kind(p, at, Tok::Identifier) && told_kind(p, at - 1, Tok::Star) && told_kind(p, at - 2, Tok::LParen) && told_kind(p, at + 1, Tok::RParen)) return at;
                }
            }
            // ("new int(p)" is told at the type.)
            if (code == DiagCode::InvalidConversion && told_kind(p, tok - 1, Tok::LParen)) {
                for (u32 at = tok - 2, steps = 0; at > 0 && steps < 8 && !told_kind(p, at, Tok::Semi) && !told_kind(p, at, Tok::LParen); --at, ++steps) {
                    if (told_kind(p, at, Tok::Identifier) && kw_of(p->toks.data[at]) == Kw::new_) return at + 1;
                }
            }
            // ("S s = {1, 2};")
            if (code == DiagCode::NoMatchingConstructor && told_kind(p, tok - 1, Tok::LBrace) && told_kind(p, tok - 2, Tok::Equal) && told_kind(p, tok - 3, Tok::Identifier)) return tok - 3;
            // ("B b = s.Make();" is told at b wherever the error's own token stands in what b is made from.)
            if (const u32 name = told_initialized_name(p, tok); name != 0) return name;
            if (!told_initializes(p, tok)) return tok;
            return code == DiagCode::InvalidConversion && told_kind(p, tok - 1, Tok::LBrace) ? tok : tok - 2;
        case DiagCode::NotVirtual: case DiagCode::OverridesNothing:
            for (u32 at = tok, depth = 0; at < tok + 64 && at < p->toks.count; ++at) {
                const Tok kind = p->toks.data[at].kind;
                if (kind == Tok::LParen) ++depth;
                if (kind == Tok::RParen && depth != 0) --depth;
                if (depth != 0) continue;
                if (kind == Tok::Semi || kind == Tok::LBrace) break;
                if (kind == Tok::Equal || (at != tok && kind == Tok::Identifier && told_virt_word(p, at))) return at;
            }
            return tok;
        default: return tok;
    }
}

void write_sema_message(Writer* w, const SemaDiag& diag) {
    const DiagCode code = static_cast<DiagCode>(diag.code);
    const bool is_error = diag.severity == static_cast<u8>(DiagSeverity::Error);
    const bool as_error = !is_error && sema_warning_is_error(w->options->as_errors, sema_warning_bits(code));
    const u32 at = is_error ? told_token(w->p, code, diag.tok) : diag.tok;
    Place place = place_of(w->p, at);
    if (is_error && code == DiagCode::NoLiteralOperator && place.loc == w->p->toks.data[at].loc) {
        // (At the suffix, not at the number before it.)
        const Str text = pp_line_text(w->p->pp, place.loc);
        u32 column = 0;
        for (u32 i = 1; pp_column(w->p->pp, place.loc, &column) && column != 0 && i < place.length && column - 1 + i < text.len; ++i) {
            if (text.data[column - 1 + i] == '_') {
                place = {place.loc + i, place.length - i};
                break;
            }
        }
    }
    begin_message(w, place.loc, is_error || as_error ? Kind::Error : Kind::Warning);
    put_text(w, diag);
    put_tail(w, place.loc, place.length, is_error ? Str{} : sema_warning_name(code), as_error);
    put_macro_note(w, at, place);
    if (diag.note != 0) {
        const Place second = place_of(w->p, diag.note);
        put_head(w, second.loc, Kind::Note);
        const u8 hidden = code == DiagCode::MemberNotAccessible ? access_of_member_at(w->p, diag.note) : 0;
        put(w, str_from_cstr(hidden == kDeclPrivate ? "it is declared private here" : hidden == kDeclProtected ? "it is declared protected here" : note_text(code)));
        put_tail(w, second.loc, second.length, Str{}, false);
    }
    for (u32 k = 0; k < 3 && diag.asked[k] != 0; ++k) {
        // (A template that needs itself asks at one place again and again: told once.)
        if (diag.asked[k] == diag.tok || (k > 0 && diag.asked[k] == diag.asked[k - 1])) continue;
        const Place asked = place_of(w->p, diag.asked[k]);
        put_head(w, asked.loc, Kind::Note);
        put(w, str_lit("asked for here"));
        put_tail(w, asked.loc, asked.length, Str{}, false);
    }
    if (diag.considered[0] == 0 && diag.unmet[0].how != UnmetPart::None) {
        const Place atom = place_of(w->p, diag.unmet[0].first);
        put_head(w, atom.loc, Kind::Note);
        put_unmet(w, diag.unmet[0]);
        put_tail(w, atom.loc, atom.length, Str{}, false);
    }
    for (u32 k = 0; k < 4 && diag.considered[k] != 0; ++k) {
        const Place candidate = place_of(w->p, diag.considered[k]);
        put_head(w, candidate.loc, Kind::Note);
        const u32 number = (diag.considered_why[k] >> 4) & 0xFFF;
        const u32 given = diag.considered_why[k] >> 16;
        if (code == DiagCode::AmbiguousCall) {
            put(w, str_lit("it could be this one"));
            put_tail(w, candidate.loc, candidate.length, Str{}, false);
            continue;
        }
        switch (static_cast<CandidateRefused>(diag.considered_why[k] & 0xF)) {
            case CandidateRefused::Count:
            case CandidateRefused::TooFew:
                if (static_cast<CandidateRefused>(diag.considered_why[k] & 0xF) == CandidateRefused::TooFew) put(w, str_lit("not taken: it needs at least "));
                else put(w, str_lit("not taken: it takes "));
                put_number(w, number);
                if (number == 1) put(w, str_lit(" argument, given "));
                else put(w, str_lit(" arguments, given "));
                put_number(w, given);
                break;
            case CandidateRefused::Argument:
                put(w, str_lit("not taken: argument "));
                put_number(w, number);
                put(w, str_lit(" does not convert to its parameter"));
                if (diag.unfit[k].len != 0) {
                    put(w, str_lit(": "));
                    put(w, diag.unfit[k]);
                }
                break;
            case CandidateRefused::Template:
                if (diag.unmet[k].how == UnmetPart::None) {
                    put(w, str_lit("not taken: its template arguments cannot be deduced, or a requirement of it fails"));
                } else {
                    put(w, str_lit("not taken: "));
                    put_unmet(w, diag.unmet[k]);
                }
                break;
            case CandidateRefused::Other: put(w, str_lit("not taken with these arguments")); break;
            case CandidateRefused::ObjectConst: put(w, str_lit("not taken: the object here is const, and this function is not marked const")); break;
        }
        put_tail(w, candidate.loc, candidate.length, Str{}, false);
    }
}

// Clang says nothing of a variable that is not used in a block with an error, nor of a function not used in a file with one:
// the error may be why, and is the one mistake.
bool unused_beside_error(Sema* s, const SemaDiag& diag) {
    const DiagCode code = static_cast<DiagCode>(diag.code);
    if (code == DiagCode::UnusedFunction) return true;
    if (code != DiagCode::UnusedVariable && code != DiagCode::UnusedButSetVariable) return false;
    const Array<PpToken>& toks = s->p->toks;
    // The braces of the block the variable is in.
    u32 open = diag.tok;
    for (u32 depth = 0; open != 0; --open) {
        const Tok kind = toks.data[open].kind;
        if (kind == Tok::RBrace) ++depth;
        if (kind == Tok::LBrace && depth-- == 0) break;
    }
    u32 close = diag.tok;
    for (u32 depth = 0; close + 1 < toks.count; ++close) {
        const Tok kind = toks.data[close].kind;
        if (kind == Tok::LBrace) ++depth;
        if (kind == Tok::RBrace && depth-- == 0) break;
    }
    for (u32 i = 0; i < s->diags.count; ++i) {
        const SemaDiag& other = s->diags.data[i];
        if (other.severity == static_cast<u8>(DiagSeverity::Error) && other.tok > open && other.tok <= close) return true;
    }
    return false;
}

// Of two errors at one place, the one of the greater is written: these say only that something does not fit.
static u32 says_much(DiagCode code) {
    switch (code) {
        case DiagCode::InvalidConversion:
        case DiagCode::NoMatchingConstructor:
        case DiagCode::NoMatchingFunction:
        case DiagCode::NotACondition:
        case DiagCode::IncompleteType: return 0;
        default: return 1;
    }
}

// Whether an error of `code` says again, about the same line, what one of `other` there says.
static bool said_again_by(DiagCode code, DiagCode other) {
    switch (code) {
        case DiagCode::MemberOfNonClass: return other == DiagCode::ArrowOnObject || other == DiagCode::MemberOfFunction;
        case DiagCode::CastNotAllowed: return other == DiagCode::BaseInTwoPlaces;
        case DiagCode::NotACondition: return other == DiagCode::SwitchNotOnInteger;
        case DiagCode::AmbiguousOperator: return other == DiagCode::AmbiguousConversion;
        case DiagCode::NoMatchingConstructor: return other == DiagCode::TooManyInitializers;
        case DiagCode::StringTooLong: return other == DiagCode::TooManyInitializers;
        default: return false;
    }
}

// Whether the error is in a header, found in an instance that a line of the file compiled asks for: told after the file's own errors, as clang
// does, which instantiates a function template at the end.
bool told_after_the_file(const Pp* pp, const Parser* p, const SemaDiag& diag) {
    const u32 first = diag.asked[2] != 0 ? diag.asked[2] : diag.asked[1] != 0 ? diag.asked[1] : diag.asked[0];
    if (diag.severity != static_cast<u8>(DiagSeverity::Error) || first == 0) return false;
    return pp_included_at(pp, place_of(p, diag.tok).loc) != 0 && pp_included_at(pp, place_of(p, first).loc) == 0;
}

// What `s` found, in the order of the code, whichever check found it: the warnings, and with `errors` the errors.
void write_sema_messages(Writer* w, Sema* s, bool errors) {
    u32* order = push_array<u32>(&s->scratch, s->diags.count);
    u32 count = 0;
    for (u32 i = 0; i < s->diags.count; ++i) {
        const SemaDiag& diag = s->diags.data[i];
        if (diag.severity == static_cast<u8>(DiagSeverity::Error) ? !errors : !is_on(s, diag)) continue;
        if (s->error_count != 0 && unused_beside_error(s, diag)) continue;
        u32 at = count++;
        const bool after = told_after_the_file(w->p->pp, w->p, diag);
        for (; at != 0; --at) {
            const SemaDiag& before = s->diags.data[order[at - 1]];
            const bool before_after = told_after_the_file(w->p->pp, w->p, before);
            if (before_after == after ? before.tok <= diag.tok : after) break;
            order[at] = order[at - 1];
        }
        order[at] = i;
    }
    // (One mistake, one error: of two at one place only one is written, the one that says more.)
    u32* told_at = push_array<u32>(&s->scratch, count);
    for (u32 i = 0; i < count; ++i) {
        const SemaDiag& diag = s->diags.data[order[i]];
        told_at[i] = diag.severity == static_cast<u8>(DiagSeverity::Error) ? told_token(w->p, static_cast<DiagCode>(diag.code), diag.tok) : 0;
    }
    // (An error inside one of the system's headers that a line of the project's own leads to: told once for that line, and the header's own
    // static_assert before what follows from the same mistake. "user_line[i]": the token in the project's file, 0 where this is not so.)
    u32* user_line = push_array_zero<u32>(&s->scratch, count);
    for (u32 i = 0; i < count; ++i) {
        const SemaDiag& diag = s->diags.data[order[i]];
        const u32 first = diag.asked[2] != 0 ? diag.asked[2] : diag.asked[1] != 0 ? diag.asked[1] : diag.asked[0];
        if (diag.severity != static_cast<u8>(DiagSeverity::Error) || first == 0) continue;
        if (pp_in_system_header(w->p->pp, place_of(w->p, diag.tok).loc) && !pp_in_system_header(w->p->pp, place_of(w->p, first).loc)) user_line[i] = first;
    }
    // (And where one is told with its line of the project's, the errors of system headers that no such line is known to lead to are
    // taken to follow from it: a system header is not wrong by itself.)
    bool led_to = false;
    for (u32 i = 0; i < count; ++i) led_to = led_to || user_line[i] != 0;
    for (u32 i = 0; i < count; ++i) {
        bool said = led_to && user_line[i] == 0 && told_at[i] != 0 && pp_in_system_header(w->p->pp, place_of(w->p, s->diags.data[order[i]].tok).loc);
        const bool asserts = s->diags.data[order[i]].code == static_cast<u16>(DiagCode::StaticAssertFailed);
        for (u32 j = 0; j < count && user_line[i] != 0 && !said; ++j) {
            if (j == i || user_line[j] != user_line[i]) continue;
            const bool other = s->diags.data[order[j]].code == static_cast<u16>(DiagCode::StaticAssertFailed);
            said = other == asserts ? order[j] < order[i] : other;
        }
        for (u32 j = 0; j < count && told_at[i] != 0 && !said; ++j) {
            if (j == i || told_at[j] == 0) continue;
            if (said_again_by(static_cast<DiagCode>(s->diags.data[order[i]].code), static_cast<DiagCode>(s->diags.data[order[j]].code)) &&
                pp_line_text(w->p->pp, place_of(w->p, told_at[i]).loc).data == pp_line_text(w->p->pp, place_of(w->p, told_at[j]).loc).data) said = true;
            if (said || told_at[j] != told_at[i]) continue;
            // (One that says again what this one says is left out itself.)
            if (said_again_by(static_cast<DiagCode>(s->diags.data[order[j]].code), static_cast<DiagCode>(s->diags.data[order[i]].code))) continue;
            const u32 mine = says_much(static_cast<DiagCode>(s->diags.data[order[i]].code));
            const u32 other = says_much(static_cast<DiagCode>(s->diags.data[order[j]].code));
            said = other > mine || (other == mine && j < i);
        }
        if (said) continue;
        SemaDiag told = s->diags.data[order[i]];
        // ("The first one is here" of a third of a name is not the second, which is itself refused: the one the second names.)
        for (u32 j = i; j-- > 0 && told.note != 0;) {
            const SemaDiag& before = s->diags.data[order[j]];
            if (before.code == told.code && before.tok == told.note && before.note != 0 && before.note < before.tok) told.note = before.note;
        }
        write_sema_message(w, told);
    }
}

// The options with what the file's own pragmas make errors: in the whole file, not from the pragma on.
MessageOptions with_pragmas(const Parser* p, const MessageOptions& given) {
    MessageOptions options = given;
    warnings_turn_on(&options.as_errors.errors, p->diag_error);
    return options;
}

}  // namespace

Str sema_write_warnings(Sema* s, Arena* arena, const MessageOptions& options) {
    const Pp* pp = s->p->pp;
    if (pp->warnings.count == 0 && s->diags.count == 0) return Str{};
    Writer w = {};
    w.text.init(arena, 4096);
    w.options = &options;
    w.p = s->p;
    for (u32 i = 0; i < pp->warnings.count; ++i) write_pp_warning(&w, i);
    write_sema_messages(&w, s, false);
    if (pp->warning_count > pp->warnings.count || s->diags.count - s->error_count >= kMaxWarnings)
        put(&w, str_lit("note: there may be more warnings than are shown for this file\n"));
    return Str{w.text.data, w.text.count};
}

Str sema_write_messages(const Parser* p, Sema* s, Arena* arena, const MessageOptions& given) {
    const MessageOptions options = with_pragmas(p, given);
    Writer w = {};
    w.text.init(arena, 4096);
    w.options = &options;
    w.p = p;
    w.whole_chains = true;
    for (const PpDiag& diag : p->pp->diags) write_pp_error(&w, diag);
    for (u32 i = 0; i < p->pp->warnings.count; ++i) write_pp_warning(&w, i);
    for (const ParseDiag& diag : p->diags) write_parse_error(&w, diag);
    if (s != nullptr) write_sema_messages(&w, s, true);
    return Str{w.text.data, w.text.count};
}

Str sema_warning_name(DiagCode code) {
    switch (code) {
        case DiagCode::UnusedVariable: return str_lit("unused-variable");
        case DiagCode::UnusedLambdaCapture: return str_lit("unused-lambda-capture");
        case DiagCode::IgnoredQualifiers: return str_lit("ignored-qualifiers");
        case DiagCode::VirtualTwice: return str_lit("duplicate-decl-specifier");
        case DiagCode::MutableReference: return str_lit("microsoft-mutable-reference");
        case DiagCode::SwitchNoMatch: return str_lit("switch");
        case DiagCode::UnusedLocalTypedef: return str_lit("unused-local-typedef");
        case DiagCode::UnusedPrivateField: return str_lit("unused-private-field");
        case DiagCode::UnusedConstVariable: return str_lit("unused-const-variable");
        case DiagCode::CastDropsQualifier: return str_lit("cast-qual");
        case DiagCode::ExtraSemiOutside: return str_lit("c++98-compat-extra-semi");
        case DiagCode::ExtraSemiInClass: case DiagCode::ExtraSemiAfterFunction: return str_lit("extra-semi");
        case DiagCode::ExtraSemiStatement: return str_lit("extra-semi-stmt");
        case DiagCode::StringConvertedToBool: return str_lit("string-conversion");
        case DiagCode::GlobalConstructor: case DiagCode::GlobalDestructor: return str_lit("global-constructors");
        case DiagCode::ExitTimeDestructor: return str_lit("exit-time-destructors");
        case DiagCode::ZeroAsNull: return str_lit("zero-as-null-pointer-constant");
        case DiagCode::UnknownEscape: return str_lit("unknown-escape-sequence");
        case DiagCode::MultiCharacter: return str_lit("multichar");
        case DiagCode::AddressComparedToNull: return str_lit("tautological-pointer-compare");
        case DiagCode::ReferenceComparedToNull: return str_lit("tautological-undefined-compare");
        case DiagCode::ThisComparedToNull: return str_lit("tautological-undefined-compare");
        case DiagCode::OrderedFunctionPointers: return str_lit("ordered-compare-function-pointers");
        case DiagCode::NoreturnReturns: return str_lit("invalid-noreturn");
        case DiagCode::ClassReturnedToC: return str_lit("return-type-c-linkage");
        case DiagCode::DllAttributeDropped: return str_lit("inconsistent-dllimport");
        case DiagCode::DllAttributeAdded: return str_lit("dll-attribute-on-redeclaration");
        case DiagCode::ConversionNeverUsed: return str_lit("class-conversion");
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
        case DiagCode::BufferOverflow: return str_lit("fortify-source");
        case DiagCode::EnumCompare: return str_lit("deprecated-enum-compare");
        case DiagCode::AnonEnumConversion: return str_lit("deprecated-anon-enum-enum-conversion");
        case DiagCode::EnumEnumConversion: return str_lit("deprecated-enum-enum-conversion");
        case DiagCode::EnumCompareConditional: return str_lit("deprecated-enum-compare-conditional");
        case DiagCode::EnumFloatConversion: return str_lit("deprecated-enum-float-conversion");
        case DiagCode::OutOfRangeCompare: return str_lit("tautological-constant-out-of-range-compare");
        case DiagCode::NullToNonnull: case DiagCode::NullReturned: return str_lit("nonnull");
        case DiagCode::UnusedFunction: return str_lit("unused-function");
        case DiagCode::PointerIntegerCompare: return str_lit("pointer-integer-compare");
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
        case DiagCode::ConstantOverflow: return str_lit("integer-overflow");
        case DiagCode::MismatchedNewDelete: return str_lit("mismatched-new-delete");
        case DiagCode::RangeLoopConstruct: return str_lit("range-loop-construct");
        case DiagCode::OverloadedVirtual: return str_lit("overloaded-virtual");
        case DiagCode::ZeroDivisor: return str_lit("division-by-zero");
        case DiagCode::ShiftPastWidth: return str_lit("shift-count-overflow");
        case DiagCode::ShiftCountNegative: return str_lit("shift-count-negative");
        case DiagCode::StringPlusInt: return str_lit("string-plus-int");
        case DiagCode::StringPlusChar: return str_lit("string-plus-char");
        case DiagCode::MissingPrototype: return str_lit("missing-prototypes");
        case DiagCode::ShadowedField: return str_lit("shadow-field");
        case DiagCode::ArrayCompare: return str_lit("array-compare");
        case DiagCode::FloatTooLarge: return str_lit("literal-range");
        case DiagCode::FloatTooSmall: return str_lit("literal-range");
        case DiagCode::FloatNeverEqual: return str_lit("literal-range");
        case DiagCode::FloatAlwaysUnequal: return str_lit("literal-range");
        case DiagCode::FreeNotHeap: return str_lit("free-nonheap-object");
        case DiagCode::BitCompareFalse: return str_lit("tautological-bitwise-compare");
        case DiagCode::BitCompareTrue: return str_lit("tautological-bitwise-compare");
        case DiagCode::BitOrAlwaysTrue: return str_lit("tautological-bitwise-compare");
        case DiagCode::OverlapTrue: return str_lit("tautological-overlap-compare");
        case DiagCode::OverlapFalse: return str_lit("tautological-overlap-compare");
        case DiagCode::ArrayParameter: return str_lit("array-parameter");
        case DiagCode::ClassOnlyAttribute: return str_lit("ignored-attributes");
        case DiagCode::EmptyBody: return str_lit("empty-body");
        case DiagCode::UnreachableCode: return str_lit("unreachable-code");
        case DiagCode::UnreachableJump: return str_lit("unreachable-code-aggressive");
        case DiagCode::LogicalNotParentheses: return str_lit("logical-not-parentheses");
        case DiagCode::BitwiseParentheses: return str_lit("bitwise-op-parentheses");
        case DiagCode::ShiftParentheses: return str_lit("shift-op-parentheses");
        case DiagCode::ShiftBesideComparison: return str_lit("overloaded-shift-op-parentheses");
        case DiagCode::LogicalAndInOr: return str_lit("logical-op-parentheses");
        case DiagCode::ConditionalPrecedence: return str_lit("parentheses");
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
        case DiagCode::UninitializedSelf: case DiagCode::UninitializedMember: case DiagCode::UninitializedLocal: return str_lit("uninitialized");
        case DiagCode::CharSubscript: return str_lit("char-subscripts");
        case DiagCode::BoolNegatedBitwise: return str_lit("bool-operation");
        case DiagCode::DeleteIncomplete: return str_lit("delete-incomplete");
        case DiagCode::DeprecatedCopy: return str_lit("deprecated-copy");
        case DiagCode::DeprecatedDeclaration: return str_lit("deprecated-declarations");
        case DiagCode::SelfComparison: case DiagCode::ArrayComparison: return str_lit("tautological-compare");
        case DiagCode::VexingParse: return str_lit("vexing-parse");
        case DiagCode::MismatchedTags: return str_lit("mismatched-tags");
        case DiagCode::DefaultedDeleted: return str_lit("defaulted-function-deleted");
        case DiagCode::BuiltinArgument: return str_lit("builtin-argument");
        case DiagCode::ArrayTooLarge: return str_lit("array-too-large");
        case DiagCode::CStorageAtFileScope: return str_lit("storage-at-file-scope");
        case DiagCode::CAtomicType: return str_lit("atomic-type");
        case DiagCode::DesignatorOutOfOrder: return str_lit("reorder-init-list");
        case DiagCode::AddressAlwaysTrue: return str_lit("pointer-bool-conversion");
        case DiagCode::ReferenceAlwaysTrue: case DiagCode::ThisAlwaysTrue: return str_lit("undefined-bool-conversion");
        case DiagCode::LoopConditionNotModified: case DiagCode::LoopSteppedTwice: return str_lit("for-loop-analysis");
        case DiagCode::ConstantChanged: return str_lit("constant-conversion");
        case DiagCode::LiteralChanged: return str_lit("literal-conversion");
        case DiagCode::ConstantNotExact: return str_lit("implicit-const-int-float-conversion");
        case DiagCode::FloatPrecision: return str_lit("implicit-float-conversion");
        case DiagCode::FloatToInteger: return str_lit("float-conversion");
        case DiagCode::VariableArrayExtension: return str_lit("vla-cxx-extension");
        case DiagCode::LibraryRedeclared: return str_lit("incompatible-library-redeclaration");
        case DiagCode::IntegerPrecision: return str_lit("implicit-int-conversion");
        case DiagCode::SignConversion: return str_lit("sign-conversion");
        case DiagCode::OldStyleCast: return str_lit("old-style-cast");
        case DiagCode::MisleadingIndentation: return str_lit("misleading-indentation");
        case DiagCode::SuggestOverride: return str_lit("suggest-override");
        case DiagCode::SuggestDestructorOverride: return str_lit("suggest-destructor-override");
        case DiagCode::InconsistentDestructorOverride: return str_lit("inconsistent-missing-destructor-override");
        case DiagCode::FloatEqual: return str_lit("float-equal");
        case DiagCode::SwitchEnum: return str_lit("switch-enum");
        case DiagCode::SwitchDefault: return str_lit("switch-default");
        case DiagCode::CoveredSwitchDefault: return str_lit("covered-switch-default");
        case DiagCode::NonVirtualDestructor: return str_lit("non-virtual-dtor");
        case DiagCode::Shorten64: return str_lit("shorten-64-to-32");
        case DiagCode::IntToFloat: return str_lit("implicit-int-float-conversion");
        case DiagCode::LogicalOfConstant: return str_lit("constant-logical-operand");
        case DiagCode::MainReturnType: return str_lit("main-return-type");
        case DiagCode::WritableString: return str_lit("writable-strings");
        case DiagCode::CommaSubscript: return str_lit("deprecated-comma-subscript");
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
        case DiagCode::NothingDeclared: case DiagCode::DeclaresNothing: case DiagCode::TypedefNoName: case DiagCode::TypeStorageIgnored: return str_lit("missing-declarations");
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
