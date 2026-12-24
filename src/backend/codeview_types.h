// The types of a module for a debugger: the records of .debug$T, made from the metadata nodes that
// describe a program (metadata.h).
//
// A record names other records by number, always earlier ones, and a number under 0x1000 is a type that
// needs no record (int, char*). A record that is already there is not written again. The records and their
// order are LLVM's (CodeViewDebug.cpp), so objects of both backends describe a class alike and the linker
// keeps one: a class is written first by its name alone, which is what everything refers to, and whole
// once the types it is met in are done.
#pragma once

#include "backend/ir.h"
#include "base/hash_index.h"

namespace uc::be {

// A metadata node, read once. What the node does not have is 0.
struct TypeNode;

// Two nodes that have a type together: a class's method, or a method's `this`.
struct NodePair {
    u32 node, with;
    u32 type;
};
UC_ASSERT_PLAIN_DATA(NodePair);

// A type a debugger can be asked for by name: a record of its own among the symbols.
struct NamedType {
    Str name;
    u32 node;
};
UC_ASSERT_PLAIN_DATA(NamedType);

// A constant that has no storage: its value is all there is of it.
struct NamedConstant {
    Str name;
    u64 value;  // extended to 64 bits as its type has it; a floating one's bits
    u32 type;
    bool is_signed;
};
UC_ASSERT_PLAIN_DATA(NamedConstant);

struct TypeTable {
    const Module* m;
    Arena* arena;
    TypeNode* nodes;          // by node (its number plus one)
    Array<u8> bytes;          // the records, one after another
    Array<u32> starts;        // by record: where it starts in `bytes`; its number is its place here plus 0x1000
    Array<u64> hashes;        // beside starts, when wanted: what .debug$H has
    HashIndex index;          // by a record's bytes
    Array<NodePair> pairs;
    HashIndex pair_index;
    Array<u32> deferred;      // classes to be written whole; those before next_deferred are done
    u32 next_deferred;
    u32 depth;                // of types being made inside each other
    u32 virtual_base_pointer; // the type of the pointer to a table of virtual bases, once made
    u32 subprogram;           // the function being described
    Array<u32> constants;     // the static members with a value of the classes described
    Array<NamedType> local_names, global_names;  // of `subprogram`, and of no function
    // The record being made, and where in it other records are named.
    Array<u8> record;
    Array<u32> references;
    Array<u8> hash_input;
    bool want_hashes;
};
UC_ASSERT_PLAIN_DATA(TypeTable);

void types_begin(TypeTable* t, const Module* m, Arena* arena);
// Starts on a function: local_names is empty again. 0: on none.
void types_begin_function(TypeTable* t, u32 subprogram);
// A name with the namespaces and classes around it: N::S::f
Str types_qualified_name(TypeTable* t, Str name, u32 scope);
// The constant that TypeTable::constants names at `index`.
NamedConstant types_constant(TypeTable* t, u32 index);
// Whether it is an integer, or a bool, a character, an enum or a pointer.
bool types_is_integer(TypeTable* t, u32 type);
// Whether numbers of the type can be negative.
bool types_is_signed(TypeTable* t, u32 type);
// The number of a function, as its record among the symbols gives it.
u32 types_function(TypeTable* t, u32 subprogram);
// The type of a variable, whole when it is a class; of one that is reached by a pointer, a reference to it.
u32 types_complete(TypeTable* t, u32 type);
u32 types_reference_to(TypeTable* t, u32 type);
// Whether a variable of the type is a class: in a register the debugger looks for its members, not for all of it.
bool types_has_parts(TypeTable* t, u32 type);
// The types the compile unit lists because nothing else names them.
void types_retained(TypeTable* t);
// Where the module was made and from what: the number its record among the symbols gives.
u32 types_build_info(TypeTable* t);

}  // namespace uc::be
