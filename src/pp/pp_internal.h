// Shared between the preprocessor's own source files. Not for other components.
#pragma once

#include "pp/pp.h"

namespace uc {

// The next token from the context stack, with directives run. `expand` turns macro expansion
// on. At the end of a directive's line it returns Tok::Eod without moving, again and again;
// at the end of an argument being expanded, Tok::ArgEnd.
void pp_lex(Pp* pp, PpToken* out, bool expand);

// Records an error. `detail`, if not empty, is appended after ": ".
void pp_error(Pp* pp, u32 loc, const char* message, Str detail = {});

// -Wundef: `ident` is no macro and is evaluated as 0 in the "#if" at pp->condition_loc.
void pp_warn_undef(Pp* pp, u32 ident);

// The warning `which` (a kPpWarn bit) at `loc`, unless it is off or `loc` is in a system header.
void pp_warn(Pp* pp, u32 loc, u32 which, const char* before, Str name, const char* after);

inline bool pp_is_macro(const Pp* pp, u32 ident) {
    return ident < pp->macro_of.count && pp->macro_of.data[ident] != 0;
}

// A pointer to the text at `loc`. The bytes up to the end of the token there are readable.
const char* pp_loc_text(const Pp* pp, u32 loc);

// Evaluates the rest of the current directive line as an #if condition (pp_expr.cpp).
bool pp_eval_condition(Pp* pp);

// Evaluates the tokens up to the next Eod as an integer constant expression, as #if does: false
// (with an error given) if it is not one. `*negative`: the value is signed and below zero.
bool pp_eval_integer(Pp* pp, u64* value, bool* negative);

// Reads a header name from the token stream: "name", <name>, or macros that expand to one.
// Returns false if there is none.
bool pp_read_header_name(Pp* pp, Str* name, bool* angled);

// True if `name` names a file an #include at the current position would find.
bool pp_include_exists(Pp* pp, Str name, bool angled, bool next);

// What clang answers for `__has_feature(name)` and its relatives; `builtin` is the PpName of
// the built-in asked. Returns false, with *value 0, for a name the tables do not hold
// (pp_features.cpp).
bool pp_feature_lookup(u32 builtin, Str name, bool lang_c, i64* value);

}  // namespace uc
