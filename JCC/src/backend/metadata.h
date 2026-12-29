// Reading the metadata nodes that describe a program to a debugger. The module keeps each as the line it
// was written as (Module::metadata), such as
//
//     !4 = distinct !DISubprogram(name: "f", scope: !51, file: !50, line: 3, unit: !0)
//
// because most of a module's nodes are never asked for, and each kind has other fields. A node is named by
// its number plus one, and 0 is no node.
#pragma once

#include "backend/ir.h"

namespace uc::be {

// The node that `text` starts with the name of ("!51"), or 0 ("null", or anything else).
u32 md_ref(Str text);
// The node's line; empty when there is none.
inline Str md_line(const Module* m, u32 node) { return node && node <= m->metadata.count ? m->metadata.data[node - 1] : Str{}; }
// The word after the exclamation mark: DISubprogram.
Str md_kind(Str line);

struct MdField {
    Str name;
    Str value;  // as written; of a string, what is between its quotes
};
UC_ASSERT_PLAIN_DATA(MdField);
// Steps through the fields of a node. `at` starts at 0; false after the last one.
bool md_next(Str line, u64* at, MdField* field);
// One field's value; empty when the node does not have it.
Str md_field(Str line, Str name);
u32 md_u32(Str value);
// Whether a value made of names joined by | (`DIFlagPublic | DIFlagThunk`) has this one.
bool md_has_flag(Str value, Str flag);

// What a hexadecimal digit stands for, or -1.
inline int hex_digit(char c) { return c >= '0' && c <= '9' ? c - '0' : c >= 'a' && c <= 'f' ? c - 'a' + 10 : c >= 'A' && c <= 'F' ? c - 'A' + 10 : -1; }
// The byte at `*at` of what is between the quotes of a string, and steps past it: \xx (hexadecimal) and \\ stand for one byte.
inline char string_byte(Str raw, u64* at) {
    const u64 i = (*at)++;
    const char c = raw.data[i];
    if (c != '\\') return c;
    if (i + 2 < raw.len && hex_digit(raw.data[i + 1]) >= 0 && hex_digit(raw.data[i + 2]) >= 0) {
        *at = i + 3;
        return static_cast<char>(hex_digit(raw.data[i + 1]) * 16 + hex_digit(raw.data[i + 2]));
    }
    if (i + 1 < raw.len && raw.data[i + 1] == '\\') *at = i + 2;
    return c;
}
// The bytes any string of the IR's text stands for, a quoted name or a piece of assembly too, its escapes replaced (on `arena` when it has
// any; else it is `value` itself).
Str md_string(Arena* arena, Str value);

// Whether the line is the module flag `name` with a value other than 0: !1 = !{i32 2, !"CodeView", i32 1}
bool md_is_flag(Str line, Str name);
// The nodes of a list, which is written in place (!{!1, null}) or as a node of its own (!5).
Str md_list(const Module* m, Str value);
// Steps through a list. `at` starts at 0; false after the last one. A null is node 0.
bool md_list_next(Str list, u64* at, u32* node);
// What a DILocation says, but for `site`: `inlined_at` is the node of the call it was inlined at, or 0. `node` is not 0.
DebugLoc md_location(const Module* m, u32 node, u32* inlined_at);
// The function a scope is in, or 0.
u32 md_function_of(const Module* m, u32 scope);

}  // namespace uc::be
