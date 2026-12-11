// LLVM IR for function bodies whose values are numbers and pointers.
//
// What is generated: functions of namespaces that are not templates, with parameters, locals
// and results of integer, bool, enum, floating, pointer and reference type, and local arrays
// of those; the arithmetic, comparison, logical, assignment, increment, cast, conditional,
// comma, subscript and address operators on them; calls of such functions by name; if, while,
// do, for, switch, return, break and continue; string literals of plain characters. Variables
// of namespaces with those types are defined where their initializer is a constant.
//
// Objects of plain classes (nothing virtual, no destructor, copy constructor or assignment
// of their own, in them or in what they hold: their bytes are all there is to them) as
// locals, their fields read and written at the offsets the record layout gives, copied whole
// by assignment. Their constructors are generated and called: the one semantic analysis
// chose for each variable, temporary and member. Member
// functions of classes that are not templates, with "this", and calls of them that are not
// virtual. An object is so many bytes to LLVM: its fields are addressed by offset. An operator
// the program overloads is a call of the function semantic analysis chose for it.
//
// Objects are passed and returned as the Windows x64 convention has it (`param_passing`,
// `result_passing`): one of 1, 2, 4 or 8 bytes as an integer of that size, any other by the
// address of a copy the caller makes; a result through a pointer the caller gives, unless it
// is that small, is an aggregate, and the function is not a member function with "this". An
// expression that is an object is always an address here: a call's result is put in a
// temporary slot of the caller's.
//
// Each expression is generated from its node and the type semantic analysis gave it. The
// conversions the language applies without their being written (the usual arithmetic
// conversions, an argument to its parameter's type, a condition to bool) have no nodes: they
// are worked out here from the two types.
//
// Virtual functions. A call of one goes through the table the object points to, at the slot
// semantic analysis gives the function (sema_vtable_slot). A class with virtual functions and
// one table, no virtual destructor among them, is plain too: its objects are their bytes and
// the pointer to the table, which whatever makes or copies one stores. The module defines the
// table of each class it makes an object of.
//
// Destructors, and copies of a class's own. A class may have a destructor, a copy or move
// constructor and an assignment operator of its own (not a virtual destructor yet). An object
// of such a class is destroyed where its life ends: a variable at the end of its block, or
// when a break, a continue or a return leaves the block; a temporary at the end of the
// expression statement, the condition or the initializer it is made in; a parameter passed by
// value by the function that was called, which is how the Microsoft convention has it. It is
// copied by its copy constructor, or member by member where the class has none of its own.
// Nothing is unwound for exceptions: none are generated. A virtual destructor's slot in the
// class's table holds the function "delete" calls, which the module defines with the table:
// it destroys the object and then, if asked, frees it.
//
// Vectors (GNU vector_size, which is what __m128 and its kind are): values of LLVM's vector
// types, passed and returned as they are, with the arithmetic operators element by element,
// a cast between two of one size as the same bits, and "v[i]" as the element in memory.
//
// The compiler's own functions (builtin_expr): __builtin_expect is its first argument,
// __builtin_is_constant_evaluated is false, and the bit-counting and rotating ones are LLVM's
// intrinsics of the same meaning.
//
// Functions in templates' instances: a function template's specialization, a member of a
// class template's. One is generated when something generated calls it, from the template's
// body typed in the instance, under the name the instance gives it.
//
// Anything else stops the function: `fail` records what it was, and the function is left out.
#include "ir/ir.h"

#include <cstdarg>
#include <cstdio>
#include <cstdlib>
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

// How deep an object's bases and members are followed when it is copied, destroyed, made or
// judged: an Eigen expression holds expressions by value, each with its chain of bases.
enum : u32 { kMaxObjectNesting = 64 };

// The special members a class declares itself, by kSpecial kind: the declaration (the last
// one of a kind), and whether it is "= default" or "= delete". `any_constructor` for any
// constructor at all, a template's included.
struct DeclaredSpecials {
    u32 decl[kSpecialDestructor + 1];
    bool defaulted[kSpecialDestructor + 1];
    bool deleted[kSpecialDestructor + 1];
    bool any_constructor;
    bool callable_empty;  // a constructor that can be called with no arguments
};
UC_ASSERT_PLAIN_DATA(DeclaredSpecials);

static DeclaredSpecials declared_specials(Sema* s, const RecordLayout* layout);

namespace {

// kPair: a pointer to a member function of a class with more than one base, the function's address
// and the adjustment of "this", { ptr, i32 }.
enum : u8 { kNone, kVoid, kBool, kInt, kFloat, kPointer, kVector, kPair };
enum : u32 { kNoLabel = 0xFFFFFFFFu };

// What a type is to the machine. A bool is one bit as a value and a byte in memory.
struct Scalar {
    u8 kind;
    u8 bits;         // kInt and kFloat: 8, 16, 32 or 64; kVector: of one element
    bool is_signed;  // kInt, and a kVector's elements if they are integers
    u8 lanes;        // kVector: how many elements
    bool lane_float; // kVector: the elements are floating
};
UC_ASSERT_PLAIN_DATA(Scalar);

// An operand: a constant or a temporary's name. Of an lvalue it is the address of the object,
// and `type` and `scalar` are the object's.
struct Val {
    Str text;
    QualType type;
    Scalar scalar;
    bool is_lvalue;
    u8 bit_width;   // an lvalue that is a bit-field: how many bits it is, and `text` is the address
    u8 bit_shift;   // of the byte its lowest bit is in, where it is this many bits up
};
UC_ASSERT_PLAIN_DATA(Val);

// A name the module uses: a function called or a variable read. `defined` once the module
// has its definition.
struct Used {
    Str name;
    u32 decl;
    u32 inst;  // the instance the declaration is read in, or 0
    bool is_function;
    bool defined;
    bool by_address;  // a table of virtual functions holds its address
};
UC_ASSERT_PLAIN_DATA(Used);

// A variable a lambda captures: where it is in the closure object, and whether what is there is
// its address (captured by reference) or a copy of it.
struct Capture {
    u32 decl;
    u32 offset;
    QualType type;   // of the variable, without a reference
    bool by_ref;
    bool is_init;    // "[x = init]": the variable is the capture list's own
    bool object;     // a copy that is made by a constructor and ended by a destructor
    u32 element;     // of the enclosing function's parameter pack ("[&Args...]"): which element, + 1; else 0
};
UC_ASSERT_PLAIN_DATA(Capture);

// A lambda the module generates: its closure object is `size` bytes, the captures one after
// another and then the enclosing function's "this" if that has one; its body is the function
// "lambda.<number>", which takes the closure's address first.
struct LambdaInfo {
    u32 node;
    u32 inst;            // the instance its body is typed in, as its closure type has it
    u32 bind;            // and the types of the "auto" parameters around it, as it has them (its b)
    u32 first_capture;   // in Module::captures
    u32 capture_count;
    u32 size;
    u32 align;
    u32 this_offset;     // kNoThis if the enclosing function has no "this"
    u32 number;
    QualType fn_type;    // what it is called as: its result and its parameters
    QualType this_class;
    bool emitted;
    bool generic;        // it has "auto" parameters: no function of its own, one for each call's
                         // types, each an entry after this one with those as its fn_type
    bool remote;         // such a function: generated where it is called, not where it is written
    u32 pack_param;      // it captures the elements of the enclosing function's parameter pack: that
    u32 pack_count;      //   pack, how many elements it has,
    u32 pack_type_at;    //   and where their types are in Sema::type_lists
    bool has_objects;    // a capture is a copy of an object with a constructor or a destructor: the
                         // closure is ended where it was made, and is not copied yet
    bool invoker;        // "lambda.N.invoke", the function it converts to, is defined
    u32 explicit_at;     // the template arguments written for the call it is generated for,
    u32 explicit_count;  //   "f.operator()<T>()": where they are in Sema::type_lists, and how many
};
UC_ASSERT_PLAIN_DATA(LambdaInfo);
inline constexpr u32 kNoThis = ~0u;

// What a call of a closure is a call of, for emit_call.
struct ClosureCall {
    Str name;
    QualType fn_type;
    Str object;        // the closure's address
    bool with_this;    // the result is passed as a member function's of that kind is
    bool pointer;      // not a closure: a call through a pointer to function, which `name` is the value of
    bool member;       // such a call through a pointer to a member function: `object` is the object's address
};

// A function given debug information: its DISubprogram, written once the module is done.
struct DebugFn {
    u32 file;   // in Module::debug_files
    u32 line;
    Str name;   // with its namespaces and classes, as CodeView shows it
    Str linkage;
    u32 decl;   // the function, and the instance it is generated in; 0 for a lambda's
    u32 inst;
};
UC_ASSERT_PLAIN_DATA(DebugFn);

// A parameter or local variable given debug information: a DILocalVariable for its slot.
struct DebugVar {
    u32 decl;      // its declaration; 0 for "this"
    QualType type; // as declared (a reference type for a reference)
    u32 arg;       // a parameter's number, from 1; 0 for a local variable
    u32 line;      // where it is declared, in its function's file; 0 for its function's line
    bool deref;    // the slot holds the address of the object (an object passed by address)
};
UC_ASSERT_PLAIN_DATA(DebugVar);

struct Module {
    Sema* s;
    Arena* out;
    Arena* scratch;
    bool debug;                    // with debug information (IrOptions)
    u32 fail_tok;                  // where the function being generated failed: the token of the
                                   //   expression or statement last come to, for the comment
    u32 prefix_decls;              // the precompiled prefix's declarations, whose exported
    bool pch_object;               //   functions are its object's, which this is (IrOptions)
    Array<Str> debug_files;        // the files the functions with debug information are in
    Array<DebugFn> debug_fns;      // those functions, by the ";dbgfn <index>" line before each one's definition
    Array<DebugVar> debug_vars;    // their parameters and local variables, by a line "  ;var <index>" after each one's slot
    Array<Used> used;
    HashMap<u64, u32> used_index;  // a name's hash to its place in `used`, + 1
    HashMap<u64, u32> string_of_node;  // a string literal's node to its place in `strings`, + 1: one object for it
    Array<Entity> wanted;          // functions that are called and that only this module can define (static,
                                   //   inline, in a template's instance): generated after the rest
    HashMap<u64, u32> is_wanted;   // by instance << 32 | declaration
    Array<Entity> deferred;        // functions that needed the closure of a lambda in a function not generated
                                   //   yet: tried again once the functions wanted are
    bool closure_elsewhere;        // the function being generated failed for want of such a closure
    bool no_deferring;             // the last try: such a failure is final
    Array<Str> strings;            // the bytes of the string literals used, each with its zero: "@.str.<index>"
    Array<u8> string_units;        // for each of them, how many bytes a character is: 1, 2 or 4; or for the
                                   //   bytes of a constant object, 0x80 | its alignment
    Array<QualType> tables;        // the classes whose table of virtual functions the module defines
    Array<QualType> deleters;      // the classes whose destructor for "delete" the module defines
    Array<u64> thunks;             // the deleting destructors with "this" adjusted the module defines: class << 32 | offset
    Array<QualType> specials;      // the special members, given without being declared (or "= default"), of
    Array<u32> special_kinds;      //   classes with virtual bases the module defines (called by name): the
    Array<u32> special_decls;      //   class, the kSpecial kind, and the declaration that is "= default", or 0
    bool uses_delete;
    bool uses_new;                 // "operator new(size_t)", and the three below: the array form, and the two that free
    bool uses_new_array;
    bool uses_delete_array;
    bool uses_delete_array_sized;
    bool uses_new_aligned;         // the forms told the alignment, for a type aligned more than 16
    bool uses_delete_aligned;
    bool uses_memcpy;
    bool uses_memset;
    bool uses_purecall;
    Array<Str> intrinsics;         // the declarations of the LLVM intrinsics called, each once
    Array<LambdaInfo> lambdas;
    Array<Capture> captures;
    Array<u64> static_keys;        // the static local variables defined: (instance << 32) | declaration,
    Array<Str> static_names;       //   each with the name it has in the module ("@" and all)
    Array<Str> static_definitions; //   and its definition's text
    Array<Str> static_guards;      //   and, for one made the first time through, its guard's name; else empty
    Array<u32> static_bits;        //   and for a thread_local one, its bit in that guard; else 0
    Array<Str> static_end_names;   // the static locals to end when the program does: each one's name,
    Array<QualType> static_end_types;  //   and its type
    Array<u32> failed_globals;     // the variables of namespaces whose value is computed when the program
                                   //   starts and could not be: what names them is not generated
    u32 global_inits;              // how many functions there are that llvm.global_ctors runs when the program starts:
    Array<Str> global_init_names;  //   each one's name ("global.init.<n>", or for an inline variable "??__E" and its name),
    Array<Str> global_init_keys;   //   and for an inline variable that variable's name, the comdat that keeps it; else empty
    bool uses_guards;              // _Init_thread_header and its kind
    bool uses_atexit;
    bool uses_tlregdtor;           // __tlregdtor, which ends a thread's thread_local objects with it
};

enum : u32 { kMaxTemps = 2048 };

struct Emit {
    Module* m;
    Sema* s;
    Arena* out;
    Arena* scratch;
    u32 debug_fn;          // the function's DebugFn + 1, or 0 where it has no debug information
    Str debug_file;        //   its file, and the line of what is being generated: a line "  ;loc <line>"
    u32 debug_line;        //   comes before what generates the next line's code
    Typer typer;
    u32 fn;
    u32 inst;              // the instance the function is generated in, or 0
    QualType this_class;   // in a member function that is not static: the class "this" points to; else 0
    Str this_at;           // while a default member initializer is made: the object, which "this" is
                           //   there (this_class its class); empty elsewhere
    QualType result;       // what the function returns
    u32 temps;
    u32 labels;
    u32 block;             // the label of the block being written
    bool terminated;       // the block has its branch or return
    u32 break_to[64];      // by loop or switch, innermost last
    u32 continue_to[64];   // kNoLabel in a switch outside every loop
    u32 loop_depth;
    u32 case_nodes[1024];   // the Case and Default nodes of the switches being generated, innermost last
    u32 case_labels[1024];
    u32 case_count;
    u32 indirect[kMaxCallArgs];  // the parameters whose slot holds the address of the object, not the object
    u32 indirect_count;
    u32 at_tok;            // the token of the expression or statement last come to (Module::fail_tok)
    u32 slot_sizes[4096];  // the temporary slots made so far: "%m<index>", written at the function's start
    u32 slot_aligns[4096]; //   when the body is done
    u32 slot_count;
    Str into;              // set for one call: where its result, an object, is to be made
    Str list_backing;      // set for one std::initializer_list: the static variable it is the value
                           //   of, whose elements then last as long as it does, in a variable of their own
    bool direct;           // set for one call: the function is named with its class ("B::f()"), and is
                           //   the one called whatever the object's own class has in its table
    bool is_constructor;   // the function is a constructor: it returns "this"
    bool is_destructor;    // the function is a destructor: a return goes on to destroy the members
    bool moving;           // an object is being moved member by member: a member's own function that moves is the one called
    bool move_value;       // the object value_into is asked to make next is moved from what it is given
    bool part;             // set for one object made, copied or ended: it is a base's part of a bigger
                           //   object, whose virtual bases are not this one's to make or end
    bool special_body;     // set for one object of a class with virtual bases: it is the special member
                           //   being generated itself, made member by member and not by a call of it
    bool part_call;        // set for one call of a constructor: of a base's part (its last argument 0)
    u32 call_site;         // while a call's default arguments are generated: the call's token, which is
                           //   where "__builtin_LINE()" written in one of them is
    u32 epilogue;          // a destructor: the label where that begins
    u32 scope_ids[64];     // the statements being generated that end what is declared in them, outermost
    u32 scope_clean[64];   //   first: a number each, counted up through the function, and how many
                           //   objects were alive where each began
    u32 scope_nodes[64];   //   and the statement itself
    u32 scope_depth;
    u32 scope_next;
    u32 goto_names[16];    // the labels of the function met so far, where they are or in a goto: the
    u32 goto_labels[16];   //   identifier, the block,
    u32 goto_clean[16];    //   how many objects are alive there (for one not reached yet: at the gotos),
    u32 goto_last[16];     //   which was made last of them (clean_made, 0 for none),
    u32 goto_scope[16];    //   for one reached: the statement it is in,
    bool goto_placed[16];  //   and whether the label itself has been reached
    u32 goto_chain[16][16];        // for a label reached: the statements it is in, outermost first,
    u32 goto_chain_clean[16][16];  //   with the objects alive where each began, and how many
    u32 goto_depth[16];
    u32 goto_count;
    Str clean_at[128];     // the objects alive that have destructors to run, in the order they were made:
    QualType clean_type[128];  //   variables and parameters
    u32 clean_made_as[128];    //   and which of them all each is, counted from 1
    u32 clean_count;
    u32 clean_made;            // how many have been made in the function
    Str temp_at[kMaxTemps];  // the temporaries of the expression being generated that have destructors to run
    QualType temp_type[kMaxTemps];  //   (an initializer of a few hundred elements has a temporary or more in each)
    Str temp_flag[kMaxTemps];  // for one made where it may not be evaluated ("a && f(T())"): a byte that is
                           //   1 while it is made; empty for the others
    u32 temp_count;
    u32 loop_clean[64];    // by loop or switch: how many of clean_at were alive when it began (a break leaves those)
    u32 continue_clean[64];  //   and how many when the loop a continue goes back to began
    u32 conditional;       // > 0: generating something that may not be evaluated, where a temporary
                           //   with a destructor cannot be made yet
    u32 initializers;     // how many constexpr variables' initializers deep what is generated is
    u32 body;              // the function's body, a Compound (or the Body node that holds it)
    u64 fn_start;          // where in `out` the function's text begins, and where its temporaries'
    u64 slots_at;          //   slots go: a lambda's function is written before the one it is in
    u32 captured[64];      // a lambda's function: the variables it captures, whose slot holds the
    u32 captured_count;    //   address of the variable (or of the closure's copy of it)
    const ClosureCall* closure;  // set for one call: it is of a closure, not of a declared function
    u32 guards;                  // how many static locals of the function are made the first time through
    Str thread_guard;            // the thread_local word whose bits say which thread_local locals of
    u32 thread_bits;             //   the function this thread has made, and how many bits are taken
    u32 pack_param;              // the function's parameter pack, if it has one: its declaration,
    u32 pack_first_slot;         //   the number its first element's slot goes by ("%v<n>": past every declaration's),
    u32 pack_count;              //   how many parameters it is in this instance,
    u32 pack_type_at;            //   and where their types are in Sema::type_lists
    bool lambdas_prepared;       // the closures of the lambdas written in the body are laid out
    bool pack_captured;          // a lambda's function: the pack is the enclosing function's, whose elements
                                 //   it captures; each slot holds the address of the element or its copy
    QualType call_type;          // set for one call that no expression stands for: what the call gives,
    const Val* call_given;       //   and its operands, worked out already: the object first if the function
    u32 call_given_count;        //   is a member that takes one, then the arguments
    Str leading;                 // set for one call: its first argument, a size, before those written (operator new)
    u32 try_depth;               // how many try blocks and handlers deep what is generated is
    bool personality;            // the function has been given __CxxFrameHandler3 as its personality
    bool seh_personality;        //   or __C_specific_handler, for "__try"
    bool seh_filter;             // a "__except (filter)"'s function: _exception_info() is its first parameter
    u32 seh_filters;             // how many filters the function's "__except"s have been given
    u32 seh_leave;               // inside a "__try" block: the label "__leave" goes to (0 outside one)
    const char* why;       // not null: the function cannot be generated, and this is what stopped it
};

}  // namespace

// The TypeDescriptor of a type, defined: its name (with the exception tables, below).
Str type_descriptor(Emit* e, QualType type);

namespace {

// ---- text ------------------------------------------------------------------------------------

void put(Arena* a, Str text) {
    if (text.len != 0) std::memcpy(arena_push(a, text.len, 1), text.data, text.len);
}

#if defined(__GNUC__) || defined(__clang__)
__attribute__((format(printf, 2, 3)))
#endif
void putf(Arena* a, const char* format, ...) {
    char buffer[512];  // plain-data-ok: vsnprintf fills it
    va_list args;
    va_start(args, format);
    int n = std::vsnprintf(buffer, sizeof(buffer), format, args);
    va_end(args);
    if (n < 0) return;
    if (static_cast<u64>(n) < sizeof(buffer)) {
        put(a, Str{buffer, static_cast<u64>(n)});
        return;
    }
    // Longer than the buffer (a long mangled name): written in place.
    char* at = static_cast<char*>(arena_push(a, static_cast<u64>(n) + 1, 1));
    va_start(args, format);
    std::vsnprintf(at, static_cast<u64>(n) + 1, format, args);
    va_end(args);
    arena_reset_to(a, arena_pos(a) - 1);  // the terminating zero
}

Val fail(Emit* e, const char* why) {
    if (e->why == nullptr) {
        e->why = why;
        if (e->m != nullptr) e->m->fail_tok = e->at_tok;
    }
    return Val{};
}

Str temp_name(Emit* e) {
    char* text = static_cast<char*>(arena_push(e->scratch, 16, 1));
    int n = std::snprintf(text, 16, "%%t%u", e->temps++);
    return Str{text, static_cast<u64>(n)};
}

Str number_text(Emit* e, u64 value) {
    char* text = static_cast<char*>(arena_push(e->scratch, 24, 1));
    int n = std::snprintf(text, 24, "%llu", static_cast<unsigned long long>(value));
    return Str{text, static_cast<u64>(n)};
}

#define S(str) static_cast<int>((str).len), (str).data

// ---- types -----------------------------------------------------------------------------------

Scalar scalar_of(Sema* s, QualType type) {
    Scalar none = {};
    if (type == 0 || is_unresolved(s, type)) return none;
    const Type c = canonical_type(s, type);
    switch (c.kind) {
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: return Scalar{kPointer, 64, false};
        case TypeKind::MemberPointer: {
            // A pointer to a member function of a class with one line of bases is the
            // function's address; a class with more keeps an adjustment of "this" beside it
            // (kPair). One of a class with a virtual base, 24 bytes, is not generated yet.
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            if (!sema_size_align(s, type, &size, &align, &why)) return none;
            // (A pointer to a data member of a class with no virtual base is the member's offset,
            // a 32-bit number; null is -1.)
            if (canonical_type(s, c.a).kind != TypeKind::Function) return size == 4 ? Scalar{kInt, 32, true} : none;
            if (size == 16) return Scalar{kPair, 128, false};
            if (size != 8) return none;
            return Scalar{kPointer, 64, false};
        }
        case TypeKind::Vector: {
            // So many numbers side by side, which the machine has registers for.
            Scalar element = scalar_of(s, c.a);
            if ((element.kind != kInt && element.kind != kFloat) || element.bits == 0) return none;
            u32 lanes = c.b * 8 / element.bits;
            if (lanes == 0 || lanes > 64 || (lanes & (lanes - 1)) != 0) return none;
            Scalar v = {};
            v.kind = kVector;
            v.bits = element.bits;
            v.is_signed = element.is_signed;
            v.lanes = static_cast<u8>(lanes);
            v.lane_float = element.kind == kFloat;
            return v;
        }
        case TypeKind::Enum: {
            u32 def = tag_definition(s, c.a);
            QualType under = decl_type(s, def != 0 ? def : c.a, c.d);
            if (under == 0 || is_unresolved(s, under) || canonical_type(s, under).kind != TypeKind::Builtin) return none;
            return scalar_of(s, under);
        }
        case TypeKind::Builtin:
            switch (c.builtin) {
                case Builtin::Void: return Scalar{kVoid, 0, false};
                case Builtin::Bool: return Scalar{kBool, 8, false};
                case Builtin::Char:
                case Builtin::SChar: return Scalar{kInt, 8, true};
                case Builtin::UChar:
                case Builtin::Char8: return Scalar{kInt, 8, false};
                case Builtin::Short: return Scalar{kInt, 16, true};
                case Builtin::UShort:
                case Builtin::WChar:
                case Builtin::Char16: return Scalar{kInt, 16, false};
                case Builtin::Int:
                case Builtin::Long: return Scalar{kInt, 32, true};
                case Builtin::UInt:
                case Builtin::ULong:
                case Builtin::Char32: return Scalar{kInt, 32, false};
                case Builtin::LongLong: return Scalar{kInt, 64, true};
                case Builtin::ULongLong: return Scalar{kInt, 64, false};
                case Builtin::Float: return Scalar{kFloat, 32, false};
                case Builtin::Double:
                case Builtin::LongDouble: return Scalar{kFloat, 64, false};  // long double is double here
                case Builtin::NullPtr: return Scalar{kPointer, 64, false};
                default: return none;
            }
        default: return none;
    }
}

// The type of a value in a register.
const char* reg_type(Scalar sc) {
    switch (sc.kind) {
        case kVoid: return "void";
        case kBool: return "i1";
        case kPointer: return "ptr";
        case kPair: return "{ ptr, i32 }";
        case kFloat: return sc.bits == 32 ? "float" : "double";
        case kInt: return sc.bits == 8 ? "i8" : sc.bits == 16 ? "i16" : sc.bits == 32 ? "i32" : "i64";
        case kVector: {
            static const char* const floats[2][7] = {{"<1 x float>", "<2 x float>", "<4 x float>", "<8 x float>", "<16 x float>", "<32 x float>", "<64 x float>"},
                                                     {"<1 x double>", "<2 x double>", "<4 x double>", "<8 x double>", "<16 x double>", "<32 x double>",
                                                      "<64 x double>"}};
            static const char* const ints[4][7] = {{"<1 x i8>", "<2 x i8>", "<4 x i8>", "<8 x i8>", "<16 x i8>", "<32 x i8>", "<64 x i8>"},
                                                   {"<1 x i16>", "<2 x i16>", "<4 x i16>", "<8 x i16>", "<16 x i16>", "<32 x i16>", "<64 x i16>"},
                                                   {"<1 x i32>", "<2 x i32>", "<4 x i32>", "<8 x i32>", "<16 x i32>", "<32 x i32>", "<64 x i32>"},
                                                   {"<1 x i64>", "<2 x i64>", "<4 x i64>", "<8 x i64>", "<16 x i64>", "<32 x i64>", "<64 x i64>"}};
            u32 lanes = 0;
            while ((1u << lanes) < sc.lanes) ++lanes;
            if (lanes > 6) return nullptr;
            if (sc.lane_float) return floats[sc.bits == 64 ? 1 : 0][lanes];
            return ints[sc.bits == 8 ? 0 : sc.bits == 16 ? 1 : sc.bits == 32 ? 2 : 3][lanes];
        }
        default: return nullptr;
    }
}

// The type of a value in memory.
const char* mem_type(Scalar sc) { return sc.kind == kBool ? "i8" : reg_type(sc); }

u32 scalar_align(Scalar sc) {
    // (Where it stands alone a vector is aligned to its size, but a member of a packed class
    // may be anywhere: loads and stores claim nothing about where it is, and LLVM aligns the
    // slots it keeps as it likes.)
    if (sc.kind == kVector) return 1;
    return sc.kind == kPointer || sc.kind == kPair ? 8 : sc.kind == kBool ? 1 : sc.bits / 8u;
}

bool is_reference(Sema* s, QualType type) {
    TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
}

bool plain_class(Sema* s, const RecordLayout* layout, u32 depth);
bool base_layout_place(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset, u32 depth);
bool base_layout_at(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64 offset, u32 depth);
bool part_layout_at(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64 offset);
bool part_layout_place(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset);
const BasePlace* vtordisp_base(Sema* s, const RecordLayout* layout, u64 offset);
enum : u32 { kNoVtordisp, kVtordisp, kVtordispUnknown };
u32 slot_vtordisp(Sema* s, const RecordLayout* layout, u64 offset, const VSlot& slot, i32* vtordisp, i64* adjust);

// Whether objects of this type are plain bytes: a scalar, or an array or a plain class of them.
bool plain_type(Sema* s, QualType type, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > 32) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return !(c.flags & kTypeIncomplete) && plain_type(s, c.a, depth + 1);
    if (c.kind == TypeKind::Record) {
        Why why = Why::None;
        const RecordLayout* layout = sema_type_layout(s, type, &why);
        return layout != nullptr && plain_class(s, layout, depth + 1);
    }
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return false;
    if (c.kind == TypeKind::Closure) {
        // A lambda's closure the generator has laid out: so many bytes, and the objects it
        // holds copies of, copied and ended with it.
        return s->closure_sizes.find(closure_key(c.a, c.d, c.b)) != nullptr;
    }
    Scalar sc = scalar_of(s, type);
    return sc.kind != kNone && sc.kind != kVoid;
}

// Whether `fn`, a constructor or an assignment operator of the class of type `self`, takes
// one of its own class: a copy or a move.
bool takes_own_class(Sema* s, u32 fn, u32 inst, QualType self) {
    QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return true;  // not known: taken for one
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.c == 0) return false;
    QualType first = s->type_lists.data[ft.b];
    const Type fc = canonical_type(s, first);
    QualType named = fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef ? fc.a : first;
    return (canonical(s, named) & ~kQualMask) == (canonical(s, self) & ~kQualMask);
}

// A class the generator handles: tables of virtual functions
// whose functions take "this" where it can be given them, and bases and members that are
// handled too. Its objects are so many bytes in memory. Whether copying one is
// copying the bytes, and whether ending one does anything, bytes_class and needs_destruction
// say.
bool plain_class(Sema* s, const RecordLayout* layout, u32 depth) {
    const Parser* p = s->p;
    // (Found plain before: still plain. One found not plain is asked again, as a closure among
    // its members may be laid out since.)
    u64 key = (u64{layout->inst} << 32) | layout->decl;
    if (s->plain_classes.find(key) != nullptr) return true;
    if (depth > 32) return false;
    if (layout->flags & kLayoutPolymorphic) {
        // Its tables known; and each function in a table that is not at the object's start
        // taking "this" where that table is (one that takes it elsewhere, an override of
        // functions of two bases, would be called through a thunk, which is not made).
        Temp temp = temp_begin(&s->scratch);
        Array<VTableAt> tables = {};
        tables.init(&s->scratch);
        bool ok = sema_vtables(s, layout->decl, layout->inst, &tables) && tables.count != 0;
        for (u32 t = 0; t < tables.count && ok; ++t) {
            Array<VSlot> slots = {};
            slots.init(&s->scratch);
            ok = sema_vtable_at(s, layout->decl, layout->inst, tables.data[t].offset, &slots) && slots.count != 0;
            for (u32 i = 0; i < slots.count && ok && tables.data[t].offset != 0; ++i) {
                const VSlot slot = slots.data[i];
                if (slot.kind != kSlotFunction) continue;
                // (An override from outside a virtual base with a vtordisp: through a vtordisp
                // thunk.)
                i32 vtordisp = 0;
                i64 adjust = 0;
                u32 through = slot_vtordisp(s, layout, tables.data[t].offset, slot, &vtordisp, &adjust);
                ok = through != kVtordispUnknown;
                if (through != kNoVtordisp) continue;
                u64 place = 0;
                u32 index = 0;
                // (The slot's function is its own class's: where it takes "this" is in an
                // object of that class, which is the base this table is from or a class
                // derived from it, at the same place; or, for an override of functions of two
                // bases, before it, which a thunk adjusts.)
                const Parser* pp = s->p;
                u32 owner = pp->decls.data[slot.decl].parent;
                Why owner_why = Why::None;
                const RecordLayout* ol = owner != 0 ? layout_of(s, tag_key(s, owner), slot.inst, &owner_why) : nullptr;
                u64 owner_at = 0;
                ok = ol != nullptr && sema_vtable_place(s, slot.decl, slot.inst, &place, &index) && place <= tables.data[t].offset &&
                     (part_layout_at(s, layout, ol, tables.data[t].offset - place) ||
                      (part_layout_place(s, layout, ol, &owner_at) && owner_at + place < tables.data[t].offset));
            }
        }
        temp_end(temp);
        if (!ok) return false;
    }
    QualType self = type_record(s, tag_key(s, layout->name_decl != 0 ? layout->name_decl : layout->decl), layout->inst);
    for (u32 child = p->decls.data[layout->decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind == DeclKind::FunctionTemplate) {
            // (A template is never a copy constructor; a destructor is never a template.)
            continue;
        }
        if (d.kind == DeclKind::Function) {
            const DeclSyntax* fx = syntax_or_null(s, child);
            bool defaulted = fx != nullptr && (fx->extra & kSyntaxDefaulted) != 0;
            bool deleted = fx != nullptr && (fx->extra & kSyntaxDeleted) != 0;
            // (A destructor and copies of its own are allowed: see bytes_class for a class
            // that has none.)
            (void)defaulted;
            (void)deleted;
            (void)self;
            continue;
        }
        if (d.kind != DeclKind::Field) continue;
        // (A member that is a reference is the address it holds.)
        QualType member = decl_type(s, child, layout->inst);
        bool is_bit_field = false;
        u32 bit_width = field_bit_width(s, child, layout->inst, &is_bit_field);
        if (is_bit_field) {
            // A bit-field: of a whole number or a bool, of a width that is known.
            Scalar bits = member != 0 && !is_unresolved(s, member) ? scalar_of(s, member) : Scalar{};
            if (bit_width == 0 || (bits.kind != kInt && bits.kind != kBool) || (bits.kind == kInt && bit_width > bits.bits)) return false;
        }
        bool reference = member != 0 && !is_unresolved(s, member) && is_reference(s, member);
        if (!reference && member != 0 && !is_unresolved(s, member)) {
            // ("T Ptr[];" last: no bytes of the object's own, its elements after it.)
            const Type mc = canonical_type(s, member);
            if (mc.kind == TypeKind::Array && (mc.flags & kTypeIncomplete)) member = mc.a;
        }
        if (!reference && !plain_type(s, member, depth + 1)) return false;
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        // An unnamed struct or union that is a member: its own members.
        u32 field = s->field_decls.data[layout->first_field + i];
        if (p->decls.data[field].kind != DeclKind::Class) continue;
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, field, layout->inst, &why);
        if (inner == nullptr || !plain_class(s, inner, depth + 1)) return false;
    }
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr || !plain_class(s, inner, depth + 1)) return false;
    }
    s->plain_classes.put(key, 1);
    return true;
}

bool bytes_class(Sema* s, const RecordLayout* layout, u32 depth);

// Whether objects of this type are copied by copying their bytes and ended by doing nothing.
bool bytes_type(Sema* s, QualType type, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > 32) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return bytes_type(s, c.a, depth + 1);
    if (c.kind == TypeKind::Closure) {
        const u64* known = s->closure_sizes.find(closure_key(c.a, c.d, c.b));
        return known == nullptr || !(*known & kClosureHasObjects);
    }
    if (c.kind != TypeKind::Record) return true;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, type, &why);
    return layout != nullptr && bytes_class(s, layout, depth + 1);
}

// A class with no destructor, copy or move constructor or copy assignment of its own (one
// that is "= default" is none), in it or in its bases and members.
bool bytes_class(Sema* s, const RecordLayout* layout, u32 depth) {
    const Parser* p = s->p;
    if (depth > 32) return false;
    // (One with virtual bases is made and copied by its special members, which find them.)
    if (layout->vbase_count != 0) return false;
    const RecordLayout copy = *layout;
    QualType self = type_record(s, tag_key(s, copy.name_decl != 0 ? copy.name_decl : copy.decl), copy.inst);
    for (u32 child = p->decls.data[copy.decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind == DeclKind::Function) {
            const DeclSyntax* fx = syntax_or_null(s, child);
            bool defaulted = fx != nullptr && (fx->extra & kSyntaxDefaulted) != 0;
            bool deleted = fx != nullptr && (fx->extra & kSyntaxDeleted) != 0;
            if (d.name == kNameDestructor && !defaulted) return false;
            bool copies = d.name == kNameConstructor || d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
            if (copies && (!defaulted || deleted) && takes_own_class(s, child, copy.inst, self)) return false;
            continue;
        }
        if (d.kind == DeclKind::Field && !bytes_type(s, decl_type(s, child, copy.inst), depth + 1)) return false;
    }
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr || !bytes_class(s, inner, depth + 1)) return false;
    }
    return true;
}

bool copy_trivial(Sema* s, QualType type, u32 depth);

// Whether a class has a copy constructor that is trivial and not deleted, as clang's Microsoft
// ABI asks of a class passed by value in a register (getRecordArgABI): its own declared
// "= default" in the class, or the implicit one, which a move constructor or move assignment
// of its own deletes; with no virtual function or base, and the same of each base and member.
// (A destructor does not count: a class of 8 bytes or less with one goes in a register too.)
bool copy_trivial_class(Sema* s, const RecordLayout* layout, u32 depth) {
    const Parser* p = s->p;
    if (depth > 32 || (layout->flags & (kLayoutPolymorphic | kLayoutVbptr)) || layout->vbase_count != 0) return false;
    const RecordLayout copy = *layout;
    QualType self = type_record(s, tag_key(s, copy.name_decl != 0 ? copy.name_decl : copy.decl), copy.inst);
    bool copy_declared = false;
    bool copy_defaulted = false;
    bool move_declared = false;
    for (u32 child = p->decls.data[copy.decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind == DeclKind::Field) {
            if (!copy_trivial(s, decl_type(s, child, copy.inst), depth + 1)) return false;
            continue;
        }
        if (d.kind != DeclKind::Function || (d.flags & kDeclFriend)) continue;
        bool constructor = d.name == kNameConstructor;
        if (!constructor && d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal)) continue;
        QualType ft = decl_type(s, child, copy.inst);
        if (ft == 0 || is_unresolved(s, ft)) return false;
        const Type fc = canonical_type(s, ft);
        if (fc.kind != TypeKind::Function || fc.c != 1) continue;
        const Type taken = canonical_type(s, s->type_lists.data[fc.b]);
        if ((taken.kind != TypeKind::LValueRef && taken.kind != TypeKind::RValueRef) || (canonical(s, taken.a) & ~kQualMask) != (canonical(s, self) & ~kQualMask)) continue;
        if (taken.kind == TypeKind::RValueRef) {
            move_declared = true;
            continue;
        }
        if (!constructor) continue;
        copy_declared = true;
        const DeclSyntax* sx = syntax_or_null(s, child);
        if (sx != nullptr && (sx->extra & kSyntaxDefaulted) && !(sx->extra & kSyntaxDeleted)) copy_defaulted = true;
    }
    if (copy_declared ? !copy_defaulted : move_declared) return false;
    for (u32 i = 0; i < copy.field_count; ++i) {
        // An unnamed struct or union that is a member: its own members.
        u32 field = s->field_decls.data[copy.first_field + i];
        if (p->decls.data[field].kind != DeclKind::Class) continue;
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, field, copy.inst, &why);
        if (inner == nullptr || !copy_trivial_class(s, inner, depth + 1)) return false;
    }
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr || !copy_trivial_class(s, inner, depth + 1)) return false;
    }
    return true;
}

// The same of a member's type: a number, a pointer or a reference to an object is copied
// trivially; a reference to something about to end deletes the copy.
bool copy_trivial(Sema* s, QualType type, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > 32) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return copy_trivial(s, c.a, depth + 1);
    if (c.kind == TypeKind::RValueRef) return false;
    if (c.kind == TypeKind::Closure) return bytes_type(s, type, depth + 1);
    if (c.kind != TypeKind::Record) return true;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, type, &why);
    return layout != nullptr && copy_trivial_class(s, layout, depth + 1);
}

// Whether ending an object of this type runs a destructor: its class's own, or a member's or
// a base's.
bool needs_destruction(Sema* s, QualType type, u32 depth) {
    const Parser* p = s->p;
    if (type == 0 || is_unresolved(s, type) || depth > 32) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return needs_destruction(s, c.a, depth + 1);
    if (c.kind == TypeKind::Closure) {
        // (A closure that holds copies of objects: they are ended with it.)
        const u64* known = s->closure_sizes.find(closure_key(c.a, c.d, c.b));
        return known != nullptr && (*known & kClosureHasObjects);
    }
    if (c.kind != TypeKind::Record) return false;
    Why why = Why::None;
    const RecordLayout* found = sema_type_layout(s, type, &why);
    if (found == nullptr) return false;
    const RecordLayout copy = *found;
    for (u32 child = p->decls.data[copy.decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        const DeclSyntax* fx = d.kind == DeclKind::Function ? syntax_or_null(s, child) : nullptr;
        if (d.kind == DeclKind::Function && d.name == kNameDestructor && !(d.flags & kDeclFriend) && !(fx != nullptr && (fx->extra & kSyntaxDefaulted))) return true;
        if (d.kind == DeclKind::Field && needs_destruction(s, decl_type(s, child, copy.inst), depth + 1)) return true;
    }
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner != nullptr && needs_destruction(s, type_record(s, tag_key(s, inner->name_decl != 0 ? inner->name_decl : inner->decl), inner->inst), depth + 1)) return true;
    }
    return false;
}

// The class's own destructor (`name` kNameDestructor), copy constructor or copy assignment:
// the function of that name that takes one of its own class, or for the destructor the one
// declared. 0 if the class has none of its own, or it is "= default" or "= delete".
u32 own_special(Sema* s, const RecordLayout* layout, u32 name, bool moving = false) {
    const Parser* p = s->p;
    QualType self = type_record(s, tag_key(s, layout->name_decl != 0 ? layout->name_decl : layout->decl), layout->inst);
    u32 def = layout->decl;
    u32 inst = layout->inst;
    u32 copy = 0;
    u32 move = 0;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        // ("friend A::A(const B&);" in B is A's.)
        if (d.kind != DeclKind::Function || d.name != name || (d.flags & kDeclFriend)) continue;
        const DeclSyntax* fx = syntax_or_null(s, child);
        if (fx != nullptr && (fx->extra & (kSyntaxDefaulted | kSyntaxDeleted))) continue;
        if (name == kNameDestructor) return child;
        if (!takes_own_class(s, child, inst, self)) continue;
        // The one that takes a reference that is not to something about to end: the copy.
        // (`moving`: the one that takes a reference to something about to end, if the class
        // has one; else the copy does for it.)
        QualType type = decl_type(s, child, inst);
        const Type ft = canonical_type(s, type);
        TypeKind taken = ft.kind == TypeKind::Function && ft.c == 1 ? canonical_type(s, s->type_lists.data[ft.b]).kind : TypeKind::None;
        if (taken == TypeKind::LValueRef) copy = child;
        if (taken == TypeKind::RValueRef) move = child;
    }
    return moving && move != 0 ? move : copy;
}

// The layout of a plain class type, or null.
const RecordLayout* plain_layout(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return nullptr;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, type, &why);
    return layout != nullptr && plain_class(s, layout, 0) ? layout : nullptr;
}

// Where the part of an object of `layout`'s class that is its base `cls` (a definition) begins.
bool base_place(Sema* s, const RecordLayout* layout, u32 cls, u64* offset, u32 depth) {
    if (layout->decl == cls) {
        *offset = 0;
        return true;
    }
    if (depth > 32) return false;
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        u64 within = 0;
        if (inner != nullptr && base_place(s, inner, cls, &within, depth + 1)) {
            *offset = base.offset + within;
            return true;
        }
    }
    return false;
}

// The virtual bases of `layout`'s class in the order clang's CXXRecordDecl::vbases() has them:
// for each direct base, its own virtual bases, then the base itself if it is virtual. Each
// class once, as its layout. False if the bases are not known or there are more than `cap`.
bool collect_vbases(Sema* s, const RecordLayout* layout, const RecordLayout** out, u32* count, u32 cap, u32 depth) {
    if (depth > 32) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, layout->decl, layout->inst, &def, &env, &why)) return false;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        const BaseSpec b = bases[i];
        const RecordLayout* inner = layout_of(s, b.decl, b.inst, &why);
        if (inner == nullptr) return false;
        const RecordLayout* own[16] = {};
        u32 own_count = 0;
        if (inner->vbase_count != 0 && !collect_vbases(s, inner, own, &own_count, 16, depth + 1)) return false;
        if (b.is_virtual) {
            if (own_count == 16) return false;
            own[own_count++] = inner;
        }
        for (u32 k = 0; k < own_count; ++k) {
            bool have = false;
            for (u32 j = 0; j < *count && !have; ++j) have = out[j] == own[k];
            if (have) continue;
            if (*count == cap) return false;
            out[(*count)++] = own[k];
        }
    }
    return true;
}

// The entry of virtual base `vbase` in the vbtable of an object of `layout`'s class, as clang
// numbers them: 0 is the vbptr's own place, then those of the base the vbptr is shared with,
// then the rest in vbases() order. False if that cannot be told.
bool vbtable_index(Sema* s, const RecordLayout* layout, const RecordLayout* vbase, u32* index, u32 depth) {
    if (depth > 32) return false;
    const RecordLayout* order[32] = {};
    u32 count = 0;
    if (layout->shared_vbptr_base.decl != 0) {
        Why why = Why::None;
        const RecordLayout* shared = layout_of(s, layout->shared_vbptr_base.decl, layout->shared_vbptr_base.inst, &why);
        if (shared == nullptr || !collect_vbases(s, shared, order, &count, 32, 0)) return false;
        // (The shared base's own numbering, which this class keeps: worked out the same way.)
        for (u32 i = 0; i < count; ++i) {
            if (order[i] == vbase) return vbtable_index(s, shared, vbase, index, depth + 1);
        }
    }
    const RecordLayout* all[32] = {};
    u32 all_count = 0;
    if (!collect_vbases(s, layout, all, &all_count, 32, 0)) return false;
    u32 next = 1 + count;
    for (u32 i = 0; i < all_count; ++i) {
        bool before = false;
        for (u32 j = 0; j < count && !before; ++j) before = order[j] == all[i];
        if (before) continue;
        if (all[i] == vbase) {
            *index = next;
            return true;
        }
        ++next;
    }
    return false;
}

// Where in an object of `layout`'s class the part of class `cls` (itself or a base, found the
// way base_place finds one) is, when that part is in one of its virtual bases: the virtual
// base, its vbtable entry, and the part's offset within it.
bool vbase_place(Sema* s, const RecordLayout* layout, u32 cls, const RecordLayout* target, const RecordLayout** vbase, u32* index, u64* within) {
    if (layout->vbase_count == 0 || !(layout->flags & kLayoutVbptr)) return false;
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr) continue;
        bool found = target != nullptr ? base_layout_place(s, inner, target, within, 0) : base_place(s, inner, cls, within, 0);
        if (!found) continue;
        *vbase = inner;
        return vbtable_index(s, layout, inner, index, 0);
    }
    return false;
}

// The same for the base that is laid out as `target`: that instance of its template.
// Whether an object of `layout`'s class has a part of `target`'s class (itself or a base)
// `offset` bytes in.
bool base_layout_at(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64 offset, u32 depth) {
    if (layout == target && offset == 0) return true;
    if (depth > 32) return false;
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        if (base.offset > offset) continue;
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner != nullptr && base_layout_at(s, inner, target, offset - base.offset, depth + 1)) return true;
    }
    return false;
}

bool base_layout_place(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset, u32 depth) {
    if (layout == target) {
        *offset = 0;
        return true;
    }
    if (depth > 32) return false;
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        u64 within = 0;
        if (inner != nullptr && base_layout_place(s, inner, target, &within, depth + 1)) {
            *offset = base.offset + within;
            return true;
        }
    }
    return false;
}

// The same in a whole object of `layout`'s class, where it is known: also in one of its virtual
// bases, where the whole object has that.
bool part_layout_at(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64 offset) {
    if (base_layout_at(s, layout, target, offset, 0)) return true;
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner != nullptr && base.offset <= offset && base_layout_at(s, inner, target, offset - base.offset, 0)) return true;
    }
    return false;
}

bool part_layout_place(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset) {
    if (base_layout_place(s, layout, target, offset, 0)) return true;
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        u64 within = 0;
        if (inner != nullptr && base_layout_place(s, inner, target, &within, 0)) {
            *offset = base.offset + within;
            return true;
        }
    }
    return false;
}

// The virtual base with a vtordisp in front of it that the table at `offset` in an object of
// `layout`'s class is in, or null.
const BasePlace* vtordisp_base(Sema* s, const RecordLayout* layout, u64 offset) {
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace* base = &s->bases.data[layout->first_base + i];
        if (!base->vtordisp || offset < base->offset) continue;
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base->decl, base->inst, &why);
        if (inner != nullptr && offset - base->offset < (inner->vbase_count != 0 ? inner->nv_size : inner->size)) return base;
    }
    return nullptr;
}

// Whether the function of `slot`, in the table at `offset` in an object of `layout`'s class, is
// called through a vtordisp thunk: the table is in a virtual base with a vtordisp, and the
// function is an override from outside that base. Then *vtordisp is where the vtordisp is from
// the table, and *adjust what "this" is moved back by after it. An override from another virtual
// base (which would take the vtordisp and that base's place too) is not known.
u32 slot_vtordisp(Sema* s, const RecordLayout* layout, u64 offset, const VSlot& slot, i32* vtordisp, i64* adjust) {
    const BasePlace* vb = vtordisp_base(s, layout, offset);
    if (vb == nullptr) return kNoVtordisp;
    Why why = Why::None;
    const RecordLayout* inner = layout_of(s, vb->decl, vb->inst, &why);
    u32 owner = s->p->decls.data[slot.decl].parent;
    const RecordLayout* ol = owner != 0 ? layout_of(s, tag_key(s, owner), slot.inst, &why) : nullptr;
    u64 owner_at = 0;
    u64 place = 0;
    u32 index = 0;
    if (inner == nullptr || ol == nullptr || !part_layout_place(s, layout, ol, &owner_at) ||
        !sema_vtable_place(s, slot.decl, slot.inst, &place, &index)) {
        return kVtordispUnknown;
    }
    u64 inner_size = inner->vbase_count != 0 ? inner->nv_size : inner->size;
    if (owner_at >= vb->offset && owner_at - vb->offset < inner_size) return kNoVtordisp;
    if (owner_at >= layout->nv_size) return kVtordispUnknown;
    *vtordisp = static_cast<i32>(static_cast<i64>(vb->offset) - static_cast<i64>(offset) - 4);
    *adjust = static_cast<i64>(offset) - static_cast<i64>(owner_at + place);
    return kVtordisp;
}

// The type of an object in memory, written to `a`: a scalar's, an array's of them, or so many
// bytes for a plain class. False if it is none of those.
bool put_object_type(Sema* s, Arena* a, QualType type, u32* align) {
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Record) {
        const RecordLayout* layout = plain_layout(s, type);
        if (layout == nullptr) return false;
        putf(a, "[%u x i8]", layout->size);
        *align = layout->align;
        return true;
    }
    if (c.kind == TypeKind::Array) {
        if (c.flags & kTypeIncomplete) return false;
        putf(a, "[%u x ", c.b);
        if (!put_object_type(s, a, c.a, align)) return false;
        put(a, str_lit("]"));
        return true;
    }
    Scalar sc = scalar_of(s, type);
    if (sc.kind == kNone || sc.kind == kVoid) return false;
    put(a, str_from_cstr(mem_type(sc)));
    *align = scalar_align(sc);
    return true;
}

// ---- blocks ----------------------------------------------------------------------------------

// Begins the block `label`, falling into it from the one before if that has not ended.
void begin_block(Emit* e, u32 label) {
    if (!e->terminated) putf(e->out, "  br label %%L%u\n", label);
    putf(e->out, "L%u:\n", label);
    e->block = label;
    e->terminated = false;
}

// Code after a return or a jump is in a block nothing reaches.
void ensure_block(Emit* e) {
    if (e->terminated) begin_block(e, e->labels++);
}

void branch(Emit* e, u32 label) {
    ensure_block(e);
    putf(e->out, "  br label %%L%u\n", label);
    e->terminated = true;
}

void branch_if(Emit* e, Str condition, u32 yes, u32 no) {
    ensure_block(e);
    putf(e->out, "  br i1 %.*s, label %%L%u, label %%L%u\n", S(condition), yes, no);
    e->terminated = true;
}

// ---- loads, stores and conversions -----------------------------------------------------------

Val constant(Emit* e, QualType type, u64 bits) {
    Val v = {};
    v.type = type;
    v.scalar = scalar_of(e->s, type);
    if (v.scalar.kind == kPointer) {
        if (bits != 0) return fail(e, "a pointer constant that is not null");
        v.text = str_lit("null");
        return v;
    }
    if (v.scalar.kind != kInt && v.scalar.kind != kBool) return fail(e, "a constant of this type");
    if (v.scalar.kind == kBool) {
        v.text = bits != 0 ? str_lit("true") : str_lit("false");
        return v;
    }
    u64 mask = v.scalar.bits == 64 ? ~0ull : (1ull << v.scalar.bits) - 1;
    v.text = number_text(e, bits & mask);
    return v;
}

Val load(Emit* e, Val lvalue) {
    if (e->why != nullptr) return Val{};
    Val v = lvalue;
    v.is_lvalue = false;
    const Type c = canonical_type(e->s, lvalue.type);
    if (c.kind == TypeKind::Array) {
        // An array used as a value is a pointer to its first element: the same address.
        v.type = type_pointer(e->s, c.a);
        v.scalar = Scalar{kPointer, 64, false};
        return v;
    }
    if (c.kind == TypeKind::Function) {
        // A function used as a value is a pointer to it: its address.
        v.type = type_pointer(e->s, canonical(e->s, lvalue.type) & ~kQualMask);
        v.scalar = Scalar{kPointer, 64, false};
        return v;
    }
    if (lvalue.scalar.kind == kNone || lvalue.scalar.kind == kVoid) return fail(e, "a value of this type");
    ensure_block(e);
    if (lvalue.bit_width != 0) {
        // A bit-field: the bytes that hold it, moved down to bit 0, cut to its width and
        // widened to its type as that is signed or not.
        u32 width = lvalue.bit_width;
        u32 held = (lvalue.bit_shift + width + 7u) / 8u * 8u;
        Str text = temp_name(e);
        putf(e->out, "  %.*s = load i%u, ptr %.*s, align 1\n", S(text), held, S(lvalue.text));
        if (lvalue.bit_shift != 0) {
            Str moved = temp_name(e);
            putf(e->out, "  %.*s = lshr i%u %.*s, %u\n", S(moved), held, S(text), static_cast<unsigned>(lvalue.bit_shift));
            text = moved;
        }
        u32 want = lvalue.scalar.kind == kBool ? 1u : lvalue.scalar.bits;
        if (lvalue.scalar.kind == kBool) width = 1;  // (a bool holds 0 or 1 however wide it is declared)
        v.type = lvalue.type & ~kQualMask;
        if (lvalue.scalar.kind == kInt && c.kind == TypeKind::Builtin && (width < 32 || (width == 32 && lvalue.scalar.bits > 32))) {
            // A bit-field narrower than an int is an int as a value, and one as wide in a
            // wider type is an int or an unsigned int by its sign: what semantic analysis
            // types an expression by.
            bool to_signed = width < 32 || lvalue.scalar.is_signed;
            want = 32;
            v.type = type_builtin(e->s, to_signed ? Builtin::Int : Builtin::UInt);
            v.scalar = Scalar{kInt, 32, to_signed};
        }
        if (held != width) {
            Str cut = temp_name(e);
            putf(e->out, "  %.*s = trunc i%u %.*s to i%u\n", S(cut), held, S(text), width);
            text = cut;
        }
        if (width != want) {
            Str wide = temp_name(e);
            putf(e->out, "  %.*s = %s i%u %.*s to i%u\n", S(wide), lvalue.scalar.is_signed ? "sext" : "zext", width, S(text), want);
            text = wide;
        }
        v.text = text;
        v.bit_width = 0;
        v.bit_shift = 0;
        return v;
    }
    Str loaded = temp_name(e);
    putf(e->out, "  %.*s = load %s, ptr %.*s, align %u\n", S(loaded), mem_type(lvalue.scalar), S(lvalue.text), scalar_align(lvalue.scalar));
    if (lvalue.scalar.kind == kBool) {
        Str bit = temp_name(e);
        putf(e->out, "  %.*s = trunc i8 %.*s to i1\n", S(bit), S(loaded));
        loaded = bit;
    }
    v.text = loaded;
    v.type = lvalue.type & ~kQualMask;
    return v;
}

// Stores the value `v`, already of the object's type, at `address`.
void store(Emit* e, Val v, Str address) {
    if (e->why != nullptr) return;
    ensure_block(e);
    Str text = v.text;
    if (v.scalar.kind == kBool) {
        text = temp_name(e);
        putf(e->out, "  %.*s = zext i1 %.*s to i8\n", S(text), S(v.text));
    }
    putf(e->out, "  store %s %.*s, ptr %.*s, align %u\n", mem_type(v.scalar), S(text), S(address), scalar_align(v.scalar));
}

// Stores the value `v`, already of the object's type, in the object `to` is. In a bit-field:
// the bytes that hold it are read, its bits replaced, and the bytes written back.
void store_in(Emit* e, Val v, Val to) {
    if (e->why != nullptr) return;
    if (to.bit_width == 0) {
        store(e, v, to.text);
        return;
    }
    ensure_block(e);
    u32 width = to.bit_width;
    u32 held = (to.bit_shift + width + 7u) / 8u * 8u;
    u32 have = v.scalar.kind == kBool ? 1u : v.scalar.bits;
    Str value = v.text;
    if (have != held) {
        Str sized = temp_name(e);
        putf(e->out, "  %.*s = %s i%u %.*s to i%u\n", S(sized), have < held ? "zext" : "trunc", have, S(v.text), held);
        value = sized;
    }
    u64 mask = width == 64 ? ~0ull : (1ull << width) - 1;
    u64 placed_mask = mask << to.bit_shift;
    if (held < 64) placed_mask &= (1ull << held) - 1;
    Str old = temp_name(e);
    Str kept = temp_name(e);
    Str cut = temp_name(e);
    Str placed = temp_name(e);
    Str joined = temp_name(e);
    putf(e->out, "  %.*s = load i%u, ptr %.*s, align 1\n", S(old), held, S(to.text));
    putf(e->out, "  %.*s = and i%u %.*s, %lld\n", S(kept), held, S(old), static_cast<long long>(~placed_mask));
    putf(e->out, "  %.*s = and i%u %.*s, %lld\n", S(cut), held, S(value), static_cast<long long>(mask));
    putf(e->out, "  %.*s = shl i%u %.*s, %u\n", S(placed), held, S(cut), static_cast<unsigned>(to.bit_shift));
    putf(e->out, "  %.*s = or i%u %.*s, %.*s\n", S(joined), held, S(kept), S(placed));
    putf(e->out, "  store i%u %.*s, ptr %.*s, align 1\n", held, S(joined), S(to.text));
}

// Stores `value` in the member `field` of an object of `layout`'s class: the member is at bit
// `bits` of the object, and `address` is that of the byte the bit is in.
void store_member(Emit* e, Val value, Str address, const RecordLayout* layout, u32 field, u64 bits) {
    Val to = {};
    to.text = address;
    to.is_lvalue = true;
    bool is_bit_field = false;
    u32 width = field_bit_width(e->s, field, layout->inst, &is_bit_field);
    if (is_bit_field) {
        if (width == 0 || (bits % 8) + width > 64) {
            fail(e, "a bit-field of this type");
            return;
        }
        to.bit_width = static_cast<u8>(width);
        to.bit_shift = static_cast<u8>(bits % 8);
    }
    store_in(e, value, to);
}

// An lvalue whose address something will take: a bit-field has none, and is its value.
Val with_address(Emit* e, Val v) { return v.is_lvalue && v.bit_width != 0 ? load(e, v) : v; }

// The value `v` as a value of the machine type `to`. `is_explicit` for a cast that is written,
// which may turn a pointer into an integer or back.
Str to_scalar(Emit* e, Val v, Scalar to, bool is_explicit) {
    if (e->why != nullptr) return Str{};
    Scalar from = v.scalar;
    const char* op = nullptr;
    if (from.kind == kNone || from.kind == kVoid || to.kind == kNone || to.kind == kVoid) {
        fail(e, "a conversion of this type");
        return Str{};
    }
    if (from.kind == kVector || to.kind == kVector) {
        // One vector as another of the same size is the same bits.
        if (from.kind != kVector || to.kind != kVector || from.bits * from.lanes != to.bits * to.lanes) {
            fail(e, "a conversion between a vector and something that is not one of its size");
            return Str{};
        }
        if (from.bits == to.bits && from.lane_float == to.lane_float) return v.text;
        ensure_block(e);
        Str made = temp_name(e);
        putf(e->out, "  %.*s = bitcast %s %.*s to %s\n", S(made), reg_type(from), S(v.text), reg_type(to));
        return made;
    }
    if (from.kind == kPair || to.kind == kPair) {
        // A pointer to a member function and its adjustment: true where the function is not
        // null; made from a null pointer constant, or from the function alone (adjusted by 0).
        ensure_block(e);
        if (from.kind == kPair && to.kind == kPair) return v.text;
        if (from.kind == kPair && to.kind == kBool) {
            Str function = temp_name(e);
            Str made = temp_name(e);
            putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 0\n", S(function), S(v.text));
            putf(e->out, "  %.*s = icmp ne ptr %.*s, null\n", S(made), S(function));
            return made;
        }
        if (to.kind == kPair && (from.kind == kInt || from.kind == kPointer) && (str_eq(v.text, str_lit("0")) || str_eq(v.text, str_lit("null")))) return str_lit("zeroinitializer");
        if (to.kind == kPair && from.kind == kPointer) {
            Str made = temp_name(e);
            putf(e->out, "  %.*s = insertvalue { ptr, i32 } zeroinitializer, ptr %.*s, 0\n", S(made), S(v.text));
            return made;
        }
        fail(e, "a conversion of a pointer to a member function of this kind");
        return Str{};
    }
    ensure_block(e);
    if (to.kind == kBool) {
        if (from.kind == kBool) return v.text;
        Str made = temp_name(e);
        if (from.kind == kFloat) {
            putf(e->out, "  %.*s = fcmp une %s %.*s, 0.0\n", S(made), reg_type(from), S(v.text));
        } else {
            // (A pointer to a data member is null when it is -1: 0 is a first member's offset.)
            bool member = from.kind == kInt && v.type != 0 && !is_unresolved(e->s, v.type) && canonical_type(e->s, v.type).kind == TypeKind::MemberPointer;
            putf(e->out, "  %.*s = icmp ne %s %.*s, %s\n", S(made), reg_type(from), S(v.text), from.kind == kPointer ? "null" : member ? "-1" : "0");
        }
        return made;
    }
    if (to.kind == kPointer) {
        if (from.kind == kPointer) return v.text;
        if (from.kind == kInt && str_eq(v.text, str_lit("0"))) return str_lit("null");  // a null pointer constant
        if (from.kind != kInt || !is_explicit) {
            fail(e, "a conversion to a pointer");
            return Str{};
        }
        Str wide = to_scalar(e, v, Scalar{kInt, 64, from.is_signed}, false);
        Str made = temp_name(e);
        putf(e->out, "  %.*s = inttoptr i64 %.*s to ptr\n", S(made), S(wide));
        return made;
    }
    if (to.kind == kInt) {
        if (from.kind == kInt && from.bits == to.bits) return v.text;
        if (from.kind == kBool) {
            op = "zext";
        } else if (from.kind == kInt) {
            op = from.bits > to.bits ? "trunc" : from.is_signed ? "sext" : "zext";
        } else if (from.kind == kFloat) {
            op = to.is_signed ? "fptosi" : "fptoui";
        } else if (is_explicit) {
            op = "ptrtoint";
            if (to.bits != 64) {
                Str wide = temp_name(e);
                putf(e->out, "  %.*s = ptrtoint ptr %.*s to i64\n", S(wide), S(v.text));
                Str made = temp_name(e);
                putf(e->out, "  %.*s = trunc i64 %.*s to %s\n", S(made), S(wide), reg_type(to));
                return made;
            }
        } else {
            fail(e, "a conversion of a pointer to an integer");
            return Str{};
        }
    } else {
        // To a floating type.
        if (from.kind == kFloat && from.bits == to.bits) return v.text;
        if (from.kind == kFloat) {
            op = from.bits > to.bits ? "fptrunc" : "fpext";
        } else if (from.kind == kBool) {
            op = "uitofp";
        } else if (from.kind == kInt) {
            op = from.is_signed ? "sitofp" : "uitofp";
        } else {
            fail(e, "a conversion of a pointer to a floating type");
            return Str{};
        }
    }
    Str made = temp_name(e);
    putf(e->out, "  %.*s = %s %s %.*s to %s\n", S(made), op, reg_type(from), S(v.text), reg_type(to));
    return made;
}

bool base_place(Sema* s, const RecordLayout* layout, u32 cls, u64* offset, u32 depth);
bool vbase_place(Sema* s, const RecordLayout* layout, u32 cls, const RecordLayout* target, const RecordLayout** vbase, u32* index, u64* within);
Str virtual_base_address(Emit* e, Str object, u32 vbptr_offset, u32 index);
bool base_layout_place(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset, u32 depth);
Str offset_address(Emit* e, Str address, u64 offset);
Str virtual_base_part(Emit* e, Str address, QualType from, QualType to);
bool in_virtual_base(Sema* s, QualType from, QualType to);

// Where, in an object of class `from`, the part that is its base `to` begins; or for a base
// `from` of `to`, the same number with *down set. False if neither is a base of the other.
bool class_offset(Sema* s, QualType from, QualType to, u64* offset, bool* down) {
    Why why = Why::None;
    const RecordLayout* a = sema_type_layout(s, from, &why);
    const RecordLayout* b = sema_type_layout(s, to, &why);
    *down = false;
    if (a == nullptr || b == nullptr) return false;
    // The base that is that very class first: of two bases that are instances of one
    // template, "E<int, 0>" and "E<long, 1>", the one meant.
    if (base_layout_place(s, a, b, offset, 0)) return true;
    if (base_layout_place(s, b, a, offset, 0)) {
        *down = true;
        return true;
    }
    if (base_place(s, a, b->decl, offset, 0)) return true;
    *down = true;
    return base_place(s, b, a->decl, offset, 0);
}

// Whether the expression at `node` is literals and arithmetic on them alone, "96.0f" or
// "1.0f / 255.0f": what it computes is the same wherever and however often it is computed.
bool literal_arithmetic(const Parser* p, u32 node, u32 depth) {
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number:
        case NodeKind::Char:
        case NodeKind::Bool: return true;
        case NodeKind::Paren: return literal_arithmetic(p, n.first, depth + 1);
        case NodeKind::Unary: return (n.op == static_cast<u32>(Tok::Minus) || n.op == static_cast<u32>(Tok::Plus)) && literal_arithmetic(p, n.first, depth + 1);
        case NodeKind::Binary: {
            Tok op = static_cast<Tok>(n.op);
            bool arithmetic = op == Tok::Plus || op == Tok::Minus || op == Tok::Star || op == Tok::Slash;
            return arithmetic && literal_arithmetic(p, n.first, depth + 1) && literal_arithmetic(p, n.last, depth + 1);
        }
        default: return false;
    }
}

// The value of a number or a pointer that is zero-initialized: for a pointer to a data member,
// -1, its null (0 is a first member's offset).
Str zero_text(Sema* s, QualType type, Scalar sc) {
    if (sc.kind == kVector || sc.kind == kPair) return str_lit("zeroinitializer");
    if (sc.kind == kPointer) return str_lit("null");
    if (sc.kind == kFloat) return str_lit("0.0");
    if (sc.kind == kBool) return str_lit("false");
    if (sc.kind == kInt && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::MemberPointer) return str_lit("-1");
    return str_lit("0");
}

Str temp_slot(Emit* e, u32 size, u32 align);

Val convert(Emit* e, Val v, QualType to, bool is_explicit) {
    Sema* s = e->s;
    Val made = {};
    made.type = to;
    made.scalar = scalar_of(s, to);
    if (made.scalar.kind == kVoid) return made;
    if (e->why == nullptr && v.type != 0 && canonical_type(s, to).kind == TypeKind::MemberPointer && made.scalar.kind == kInt) {
        const Type from = canonical_type(s, v.type);
        if (from.kind == TypeKind::Builtin && (from.builtin == Builtin::NullPtr || (v.scalar.kind == kInt && str_eq(v.text, str_lit("0"))))) {
            // A null pointer to a data member is -1: 0 is the offset of a first member. (The
            // integer is a null pointer constant, the only one that converts.)
            made.text = str_lit("-1");
            return made;
        }
        if (from.kind == TypeKind::MemberPointer) {
            // (One of a base as one of a derived class: the offset grows by where the base is.)
            u64 offset = 0;
            bool down = false;
            QualType from_class = canonical(s, from.b) & ~kQualMask;
            QualType to_class = canonical(s, canonical_type(s, to).b) & ~kQualMask;
            if (from_class != to_class && (!class_offset(s, to_class, from_class, &offset, &down) || down || offset != 0)) {
                return fail(e, "a pointer to a data member of a base at another place");
            }
        }
    }
    if (e->why == nullptr && v.type != 0 && canonical_type(s, to).kind == TypeKind::MemberPointer && canonical_type(s, v.type).kind == TypeKind::MemberPointer &&
        canonical_type(s, canonical_type(s, to).a).kind == TypeKind::Function && (made.scalar.kind == kPair || v.scalar.kind == kPair)) {
        // A pointer to a member function of one class as one of another: the adjustment of
        // "this" grows by where a base is in the derived class (and shrinks back, for a cast
        // that says so). Null stays null. Given to a class with one line of bases, the function.
        QualType from_class = canonical(s, canonical_type(s, v.type).b) & ~kQualMask;
        QualType to_class = canonical(s, canonical_type(s, to).b) & ~kQualMask;
        u64 offset = 0;
        bool down = false;
        if (from_class != to_class && !class_offset(s, to_class, from_class, &offset, &down)) return fail(e, "a pointer to a member function of a class that is not a base");
        if (from_class == to_class) offset = 0;
        if (made.scalar.kind == kPointer) {
            // (To a class whose pointers are the function alone: the adjustment is dropped.)
            if (v.scalar.kind != kPair) return fail(e, "a conversion of a pointer to a member function of this kind");
            ensure_block(e);
            made.text = temp_name(e);
            putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 0\n", S(made.text), S(v.text));
            return made;
        }
        if (offset == 0) {
            made.text = to_scalar(e, v, made.scalar, is_explicit);
            return made;
        }
        Str pair = to_scalar(e, v, made.scalar, is_explicit);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Str function = temp_name(e);
        Str adjust = temp_name(e);
        Str moved = temp_name(e);
        Str with = temp_name(e);
        Str is_null = temp_name(e);
        made.text = temp_name(e);
        putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 0\n", S(function), S(pair));
        putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 1\n", S(adjust), S(pair));
        putf(e->out, "  %.*s = %s i32 %.*s, %llu\n", S(moved), down ? "sub" : "add", S(adjust), static_cast<unsigned long long>(offset));
        putf(e->out, "  %.*s = insertvalue { ptr, i32 } %.*s, i32 %.*s, 1\n", S(with), S(pair), S(moved));
        putf(e->out, "  %.*s = icmp eq ptr %.*s, null\n", S(is_null), S(function));
        putf(e->out, "  %.*s = select i1 %.*s, { ptr, i32 } zeroinitializer, { ptr, i32 } %.*s\n", S(made.text), S(is_null), S(with));
        return made;
    }
    if (e->why == nullptr && v.type != 0 && canonical_type(s, v.type).kind == TypeKind::Pointer && canonical_type(s, to).kind == TypeKind::Pointer) {
        // A pointer to an object as a pointer to its base points at the base's part of it
        // (and back, for a cast that says so); a null pointer stays null.
        QualType from_class = canonical(s, canonical_type(s, v.type).a) & ~kQualMask;
        QualType to_class = canonical(s, canonical_type(s, to).a) & ~kQualMask;
        bool classes = canonical_type(s, from_class).kind == TypeKind::Record && canonical_type(s, to_class).kind == TypeKind::Record;
        u64 offset = 0;
        bool down = false;
        if (classes && from_class != to_class && class_offset(s, from_class, to_class, &offset, &down) && offset != 0) {
            if (down && !is_explicit) return fail(e, "a pointer to a base used as a pointer to a derived class");
            ensure_block(e);
            Str is_null = temp_name(e);
            Str moved = temp_name(e);
            made.text = temp_name(e);
            putf(e->out, "  %.*s = icmp eq ptr %.*s, null\n", S(is_null), S(v.text));
            putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %s%llu\n", S(moved), S(v.text), down ? "-" : "", static_cast<unsigned long long>(offset));
            putf(e->out, "  %.*s = select i1 %.*s, ptr null, ptr %.*s\n", S(made.text), S(is_null), S(moved));
            return made;
        }
        if (classes && from_class != to_class && !class_offset(s, from_class, to_class, &offset, &down) && in_virtual_base(s, from_class, to_class)) {
            // To a virtual base: where the object's vbtable says it is. A null pointer stays
            // null, and is not looked into.
            Str slot = temp_slot(e, 8, 8);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str is_null = temp_name(e);
            putf(e->out, "  store ptr null, ptr %.*s, align 8\n", S(slot));
            putf(e->out, "  %.*s = icmp eq ptr %.*s, null\n", S(is_null), S(v.text));
            u32 look = e->labels++;
            u32 done = e->labels++;
            branch_if(e, is_null, done, look);
            begin_block(e, look);
            Str place = virtual_base_part(e, v.text, from_class, to_class);
            if (e->why != nullptr) return Val{};
            if (place.len == 0) return fail(e, "a pointer converted to one to a class it is not derived from");
            ensure_block(e);
            putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(place), S(slot));
            branch(e, done);
            begin_block(e, done);
            made.text = temp_name(e);
            putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(made.text), S(slot));
            return made;
        }
    }
    made.text = to_scalar(e, v, made.scalar, is_explicit);
    return made;
}

// The address a reference to `referred` holds when it is bound to the object `object`: the
// object's, or for a reference to a base class the base's part of it.
Val call_given(Emit* e, u32 node, u32 fn, u32 inst, QualType type, const Val* operands, u32 count, Str into);

Str reference_to(Emit* e, Val object, QualType referred) {
    Sema* s = e->s;
    if (e->why != nullptr) return Str{};
    QualType from = canonical(s, object.type) & ~kQualMask;
    QualType to = canonical(s, referred) & ~kQualMask;
    if (from == to || canonical_type(s, from).kind != TypeKind::Record || canonical_type(s, to).kind != TypeKind::Record) return object.text;
    u64 offset = 0;
    bool down = false;
    if (!class_offset(s, from, to, &offset, &down) || down) {
        // An object of another class whose conversion function gives a reference to one of
        // this class ("TRetainedRef<const FName>" as a "const FName&"): what it returns.
        u32 converter_inst = 0;
        u32 converter = object.is_lvalue ? class_conversion_to(s, from, to, &converter_inst, false) : 0;
        QualType target = converter != 0 ? conversion_target(s, converter, converter_inst) : 0;
        if (target != 0 && is_reference(s, target) && (canonical(s, canonical_type(s, target).a) & ~kQualMask) == to) {
            Val made = call_given(e, 0, converter, converter_inst, target, &object, 1, Str{});
            if (e->why != nullptr) return Str{};
            return made.text;
        }
        if (object.is_lvalue) {
            Str place = virtual_base_part(e, object.text, from, to);
            if (place.len != 0 || e->why != nullptr) return place;
            // (Or a reference to one of a class derived from this one: its part of that.)
            converter = class_conversion_to_base(s, from, to, (canonical(s, object.type) & kQualConst) != 0, &converter_inst);
            target = converter != 0 ? conversion_target(s, converter, converter_inst) : 0;
            if (target != 0) {
                Val made = call_given(e, 0, converter, converter_inst, target, &object, 1, Str{});
                if (e->why != nullptr) return Str{};
                Val held = made;
                held.type = canonical(s, canonical_type(s, target).a);
                held.is_lvalue = true;
                return reference_to(e, held, referred);
            }
        }
        fail(e, "a reference bound to an object of a class that is not derived from its own");
        return Str{};
    }
    return offset_address(e, object.text, offset);
}

// The address of the part of class `to` in the object of class `from` at `address`, when that
// part is in one of its virtual bases: read from the object's vbtable. Empty if it is not.
// Whether the part of class `to` in an object of class `from` is in one of its virtual bases.
bool in_virtual_base(Sema* s, QualType from, QualType to) {
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, from, &why);
    const RecordLayout* target = sema_type_layout(s, to, &why);
    const RecordLayout* vbase = nullptr;
    u32 index = 0;
    u64 within = 0;
    return layout != nullptr && target != nullptr && vbase_place(s, layout, 0, target, &vbase, &index, &within);
}

Str virtual_base_part(Emit* e, Str address, QualType from, QualType to) {
    Sema* s = e->s;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, from, &why);
    const RecordLayout* target = sema_type_layout(s, to, &why);
    const RecordLayout* vbase = nullptr;
    u32 index = 0;
    u64 within = 0;
    if (layout == nullptr || target == nullptr || !vbase_place(s, layout, 0, target, &vbase, &index, &within)) return Str{};
    return offset_address(e, virtual_base_address(e, address, layout->vbptr_offset, index), within);
}

// ---- how values are passed -------------------------------------------------------------------

enum : u8 { kPassBad, kPassVoid, kPassScalar, kPassCoerced, kPassAddress };

// How a parameter or a result travels. kPassScalar: as its own machine type. kPassCoerced: an
// object of 1, 2, 4 or 8 bytes, as an integer of that size. kPassAddress: an object by the
// address of a copy; as a result, through a pointer the caller gives before the arguments.
struct Passing {
    u8 how;
    Scalar scalar;  // kPassScalar: the value's; kPassCoerced: the integer's
    u32 size;       // of an object
    u32 align;
};
UC_ASSERT_PLAIN_DATA(Passing);

// Whether `type` is a pointer to a data member of a class not defined here ("int
// FIncomplete::*", what TObjectPtr's comparisons with NULL take). The MSVC ABI makes it the
// form that fits any class, three 32-bit numbers: 12 bytes, null being {0, 0, -1}.
bool member_data_of_incomplete(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::MemberPointer || canonical_type(s, c.a).kind == TypeKind::Function) return false;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    return canonical_type(s, c.b).kind == TypeKind::Record && !sema_size_align(s, c.b, &size, &align, &why);
}

Passing param_passing(Sema* s, QualType type) {
    Passing pass = {};
    if (type == 0 || is_unresolved(s, type)) return pass;
    if (member_data_of_incomplete(s, type)) {
        // (Of 12 bytes: by the address of a copy.)
        pass.how = kPassAddress;
        pass.size = 12;
        pass.align = 4;
        return pass;
    }
    if (canonical_type(s, type).kind == TypeKind::Record) {
        const RecordLayout* layout = plain_layout(s, type);
        if (layout == nullptr || layout->size == 0) return pass;
        pass.size = layout->size;
        pass.align = layout->align;
        // (In a register where its copy constructor is trivial, whether or not it has a
        // destructor; the callee destroys it either way.)
        bool small = (layout->size == 1 || layout->size == 2 || layout->size == 4 || layout->size == 8) && copy_trivial_class(s, layout, 0);
        layout = plain_layout(s, type);
        pass.how = small ? kPassCoerced : kPassAddress;
        if (small) pass.scalar = Scalar{kInt, static_cast<u8>(layout->size * 8), false};
        return pass;
    }
    pass.scalar = scalar_of(s, type);
    pass.how = pass.scalar.kind == kNone || pass.scalar.kind == kVoid ? kPassBad : kPassScalar;
    if (pass.scalar.kind == kPair) {
        // 16 bytes, passed as an object of that size is: by the address of a copy.
        pass.how = kPassAddress;
        pass.size = 16;
        pass.align = 8;
    }
    return pass;
}

// The same, for a module's function: a lambda's closure given by value is passed as an object
// of plain bytes its size is, which the module knows once the lambda has been come to.
Passing param_passing(const Module* m, Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Closure) return param_passing(s, type);
    const Type c = canonical_type(s, type);
    Passing pass = {};
    // (The lambda's info is by the instance its body is typed in, which for one written in a
    // constructor's member initializer may not be the one its closure type names: then the
    // only info of that lambda.)
    u32 exact = 0;
    u32 by_node = 0;
    u32 nodes = 0;
    for (u32 i = 0; i < m->lambdas.count; ++i) {
        const LambdaInfo& info = m->lambdas.data[i];
        if (info.node != c.a || info.remote) continue;
        if (info.inst == c.d && info.bind == c.b) exact = i + 1;
        by_node = i + 1;
        ++nodes;
    }
    u32 chosen = exact != 0 ? exact : nodes == 1 ? by_node : 0;
    for (u32 i = chosen != 0 ? chosen - 1 : m->lambdas.count; i < m->lambdas.count; ++i) {
        const LambdaInfo& info = m->lambdas.data[i];
        pass.size = info.size;
        pass.align = info.align;
        // (One that holds objects is passed as such a class is: in a register where each
        // object's copy constructor is trivial, else by the address of the caller's copy; the
        // callee ends it either way.)
        bool small = info.size == 1 || info.size == 2 || info.size == 4 || info.size == 8;
        for (u32 k = 0; small && info.has_objects && k < info.capture_count; ++k) {
            const Capture& held = m->captures.data[info.first_capture + k];
            if (held.object && !held.by_ref && !copy_trivial(s, held.type, 0)) small = false;
        }
        pass.how = small ? kPassCoerced : kPassAddress;
        if (small) pass.scalar = Scalar{kInt, static_cast<u8>(info.size * 8), false};
        break;
    }
    return pass;
}

// `with_this`: the function is a member function that is not static, whose object results
// always go through the caller's pointer.
Passing result_passing(Sema* s, QualType type, bool with_this);

// The same, for a module's function: a lambda's closure returned by value ("return (F&&)f;" of
// Projection) comes back in a register only where it captures nothing, as clang's does (its
// captures are members that are not public); else through the caller's pointer.
Passing result_passing(const Module* m, Sema* s, QualType type, bool with_this) {
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Closure) return result_passing(s, type, with_this);
    Passing pass = param_passing(m, s, type);
    if (pass.how != kPassCoerced) return pass;
    const Type c = canonical_type(s, type);
    bool captures = with_this;
    for (u32 i = 0; i < m->lambdas.count && !captures; ++i) {
        const LambdaInfo& info = m->lambdas.data[i];
        if (info.node == c.a && !info.remote) captures = info.capture_count != 0 || info.this_offset != kNoThis || info.pack_count != 0;
    }
    if (captures) {
        pass.how = kPassAddress;
        pass.scalar = Scalar{};
    }
    return pass;
}

// Whether the implicit copy assignment of objects of `type`, as a member, is trivial and not
// deleted (clang's hasSimpleCopyAssignment, which its Microsoft ABI asks of a class returned in
// a register): not a reference or a const object, not a lambda's closure that has a capture,
// and for a class, one whose copy assignment is not declared, or declared "= default", and is
// not taken away by a move, and whose bases and members are such.
bool copy_assignment_simple(Sema* s, QualType type, u32 depth) {
    const Parser* p = s->p;
    if (type == 0 || is_unresolved(s, type) || depth > 32) return false;
    if (qt_quals(canonical(s, type)) & kQualConst) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return copy_assignment_simple(s, c.a, depth + 1);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return false;
    if (c.kind == TypeKind::Closure) {
        // ("[]" alone: its copy assignment is defaulted; any capture, even "[=]", deletes it.)
        u32 open = p->nodes.data[c.a].tok;
        return tok_is(s, open, Tok::LSquare) && tok_is(s, open + 1, Tok::RSquare);
    }
    if (c.kind != TypeKind::Record) return true;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, type, &why);
    if (layout == nullptr) return false;
    QualType self = canonical(s, type) & ~kQualMask;
    u32 scope = p->decls.data[layout->decl].own_scope;
    bool copy_declared = false;
    bool move_declared = false;
    u32 names[2] = {kNameOperatorTok + static_cast<u32>(Tok::Equal), kNameConstructor};
    for (u32 n = 0; n < 2; ++n) {
        const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | names[n]) : nullptr;
        for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope || d.kind != DeclKind::Function) continue;
            QualType ft = decl_type(s, x, layout->inst);
            if (ft == 0 || is_unresolved(s, ft)) return false;
            const Type fc = canonical_type(s, ft);
            if (fc.kind != TypeKind::Function || fc.c == 0) continue;
            const Type first = canonical_type(s, s->type_lists.data[fc.b]);
            bool rref = first.kind == TypeKind::RValueRef;
            QualType named = first.kind == TypeKind::LValueRef || rref ? canonical(s, first.a) & ~kQualMask : canonical(s, s->type_lists.data[fc.b]) & ~kQualMask;
            if (named != self || fc.c != 1) continue;
            if (n == 1) {
                if (rref) move_declared = true;  // (a move constructor takes the copy assignment away)
                continue;
            }
            if (rref) {
                move_declared = true;
                continue;
            }
            copy_declared = true;
            const DeclSyntax* sx = syntax_or_null(s, x);
            if (sx == nullptr || !(sx->extra & kSyntaxDefaulted)) return false;
        }
    }
    if (move_declared && !copy_declared) return false;
    for (u32 child = p->decls.data[layout->decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind != DeclKind::Field) continue;
        if (!copy_assignment_simple(s, decl_type(s, child, layout->inst), depth + 1)) return false;
    }
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        if (!copy_assignment_simple(s, type_record(s, tag_key(s, base.decl), base.inst), depth + 1)) return false;
    }
    return true;
}

Passing result_passing(Sema* s, QualType type, bool with_this) {
    Passing pass = {};
    if (type == 0 || is_unresolved(s, type)) return pass;
    if (canonical_type(s, type).kind != TypeKind::Record) {
        pass.scalar = scalar_of(s, type);
        pass.how = pass.scalar.kind == kNone ? kPassBad : pass.scalar.kind == kVoid ? kPassVoid : kPassScalar;
        if (pass.scalar.kind == kPair) {
            // Returned through the caller's pointer.
            pass.how = kPassAddress;
            pass.size = 16;
            pass.align = 8;
        }
        return pass;
    }
    pass = param_passing(s, type);
    if (pass.how != kPassCoerced) return pass;
    // In a register only if the class is an aggregate as C++14 had it, as clang's Microsoft ABI
    // has it (isTrivialForMSVC): no base, no member that is not public, no constructor the
    // program provides (one "= default" or "= delete" where it is declared is not), no
    // constructor template, and a copy assignment that is simple.
    const RecordLayout* layout = plain_layout(s, type);
    bool aggregate = !with_this && layout->base_count == 0;
    for (u32 child = s->p->decls.data[layout->decl].first_child; child != 0 && aggregate; child = s->p->decls.data[child].next) {
        const Decl& d = s->p->decls.data[child];
        if (d.kind == DeclKind::Field && (d.reserved & kDeclAccessMask) != kDeclPublic) aggregate = false;
        if (d.name != kNameConstructor || (d.flags & kDeclFriend)) continue;
        if (d.kind == DeclKind::FunctionTemplate) aggregate = false;
        if (d.kind != DeclKind::Function) continue;
        const DeclSyntax* sx = syntax_or_null(s, child);
        if (sx == nullptr || !(sx->extra & (kSyntaxDefaulted | kSyntaxDeleted))) aggregate = false;
    }
    if (aggregate) aggregate = copy_assignment_simple(s, canonical(s, type) & ~kQualMask, 0);
    // (And a destructor that does nothing.)
    if (aggregate) aggregate = !needs_destruction(s, type, 0);
    if (!aggregate) {
        pass.how = kPassAddress;
        pass.scalar = Scalar{};
    }
    return pass;
}

// A slot for a temporary of `size` bytes: its name. The slots are written at the function's
// start once the body is done.
Str temp_slot(Emit* e, u32 size, u32 align) {
    if (e->slot_count == 4096) {
        fail(e, "a function with this many temporaries");
        return Str{};
    }
    e->slot_sizes[e->slot_count] = size;
    e->slot_aligns[e->slot_count] = align;
    char* text = static_cast<char*>(arena_push(e->scratch, 16, 1));
    int n = std::snprintf(text, 16, "%%m%u", e->slot_count++);
    return Str{text, static_cast<u64>(n)};
}

// In Emit::slot_aligns: the slot is a byte that is 0 when the function starts.
inline constexpr u32 kSlotZeroed = 0x80000000u;

// The slots temp_slot gave out, put where the function's slots go (Emit::slots_at).
void put_temp_slots(Emit* e) {
    if (e->why != nullptr || e->slot_count == 0) return;
    u64 mark = arena_pos(e->scratch);
    for (u32 i = 0; i < e->slot_count; ++i) {
        putf(e->scratch, "  %%m%u = alloca [%u x i8], align %u\n", i, e->slot_sizes[i], e->slot_aligns[i] & ~kSlotZeroed);
        if (e->slot_aligns[i] & kSlotZeroed) putf(e->scratch, "  store i8 0, ptr %%m%u, align 1\n", i);
    }
    u64 len = arena_pos(e->scratch) - mark;
    u64 tail = arena_pos(e->out) - e->slots_at;
    arena_push(e->out, len, 1);
    std::memmove(e->out->base + e->slots_at + len, e->out->base + e->slots_at, tail);
    std::memcpy(e->out->base + e->slots_at, e->scratch->base + mark, len);
}

// `address` + `offset` bytes.
Str offset_address(Emit* e, Str address, u64 offset) {
    if (offset == 0 || e->why != nullptr) return address;
    ensure_block(e);
    Str made = temp_name(e);
    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %llu\n", S(made), S(address), static_cast<unsigned long long>(offset));
    return made;
}

// The class type a layout is of.
QualType layout_type(Sema* s, const RecordLayout* layout) {
    return type_record(s, tag_key(s, layout->name_decl != 0 ? layout->name_decl : layout->decl), layout->inst);
}

// The mangled name of table `table` of the tables of class `type` (sema_vtables'): "??_7", the
// class, "6B", and where the class has several, the class that brought in the table's pointer;
// then "@". On `out`; empty if a class has no name.
Str table_name(Sema* s, QualType type, const VTableAt* tables, u32 count, u32 table, Arena* out) {
    u64 start = arena_pos(out);
    (void)count;
    if (!sema_mangle_table(s, type, tables[table].path, tables[table].path_len, false, out)) {
        arena_reset_to(out, start);
        return Str{};
    }
    return Str{reinterpret_cast<const char*>(out->base) + start, arena_pos(out) - start};
}

// Stores, in the object of `layout`'s class at `to`, the pointers to the class's tables of
// virtual functions, if it has any; the module then defines the tables.
// Where the pointer to the table `offset` bytes into an object of `layout`'s class is, in the
// object at `object`: one in a virtual base is where the object's vbtable says that base is (the
// object may be a part of a bigger one).
Str table_address(Emit* e, Str object, const RecordLayout* layout, u64 offset) {
    Sema* s = e->s;
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
        if (bl == nullptr || base.offset > offset || offset - base.offset >= (bl->nv_size != 0 ? bl->nv_size : 1)) continue;
        u32 index = 0;
        if (!vbtable_index(s, layout, bl, &index, 0)) {
            fail(e, "a table of virtual functions in a virtual base whose place is not known");
            return Str{};
        }
        return offset_address(e, virtual_base_address(e, object, layout->vbptr_offset, index), offset - base.offset);
    }
    return offset_address(e, object, offset);
}

u32 note_used(Module* m, Str name, u32 decl, u32 inst, bool is_function);

void store_table(Emit* e, Str to, const RecordLayout* layout) {
    Sema* s = e->s;
    if (e->why != nullptr || !(layout->flags & kLayoutPolymorphic)) return;
    QualType type = layout_type(s, layout);
    Array<VTableAt> tables = {};
    tables.init(e->scratch);
    if (!sema_vtables(s, layout->decl, layout->inst, &tables)) {
        fail(e, "a class whose tables of virtual functions are not known");
        return;
    }
    bool listed = false;
    for (u32 i = 0; i < e->m->tables.count; ++i) listed = listed || e->m->tables.data[i] == type;
    if (!listed) e->m->tables.push(type);
    for (u32 t = 0; t < tables.count && e->why == nullptr; ++t) {
        Str name = table_name(s, type, tables.data, tables.count, t, e->scratch);
        if (name.len == 0) {
            fail(e, "a class whose table of virtual functions has no name yet");
            return;
        }
        Str at = table_address(e, to, layout, tables.data[t].offset);
        if (e->why != nullptr) return;
        ensure_block(e);
        putf(e->out, "  store ptr @\"%.*s\", ptr %.*s, align 8\n", S(name), S(at));
    }
    // Then each vtordisp: how far its virtual base is from where the class itself puts it.
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count && e->why == nullptr; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        if (!base.vtordisp) continue;
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        u32 index = 0;
        if (inner == nullptr || !vbtable_index(s, layout, inner, &index, 0)) {
            fail(e, "a virtual base whose place is not known");
            return;
        }
        Str vbptr_at = offset_address(e, to, layout->vbptr_offset);
        ensure_block(e);
        Str vbtable = temp_name(e);
        Str entry = temp_name(e);
        Str value = temp_name(e);
        Str wide = temp_name(e);
        Str where = temp_name(e);
        Str moved = temp_name(e);
        Str narrow = temp_name(e);
        Str vbase_at = temp_name(e);
        Str field = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(vbtable), S(vbptr_at));
        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %u\n", S(entry), S(vbtable), index * 4);
        putf(e->out, "  %.*s = load i32, ptr %.*s, align 4\n", S(value), S(entry));
        putf(e->out, "  %.*s = sext i32 %.*s to i64\n", S(wide), S(value));
        putf(e->out, "  %.*s = add nsw i64 %u, %.*s\n", S(where), layout->vbptr_offset, S(wide));
        putf(e->out, "  %.*s = sub i64 %.*s, %u\n", S(moved), S(where), base.offset);
        putf(e->out, "  %.*s = trunc i64 %.*s to i32\n", S(narrow), S(moved));
        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(vbase_at), S(to), S(where));
        putf(e->out, "  %.*s = getelementptr i8, ptr %.*s, i64 -4\n", S(field), S(vbase_at));
        putf(e->out, "  store i32 %.*s, ptr %.*s, align 4\n", S(narrow), S(field));
    }
}

// ---- virtual bases ---------------------------------------------------------------------------
//
// An object of a class with virtual bases has a vbptr in each part that has virtual bases of
// its own: it points at a vbtable, one for each part of each class, which says where the part's
// virtual bases are from it. The constructor of the whole object (its last argument 1) stores
// the vbptrs and makes the virtual bases, before its bases' constructors (given 0) make the
// rest; its destructor ends the virtual bases after the rest ("??_D").

// A vbptr of an object of a class: where it is, the part whose it is (the outermost there), and
// the class that tells the object's vbtables apart in their names.
struct VbptrAt {
    u64 offset;
    u64 owner_at;
    const RecordLayout* owner;
    Entity named;
};
UC_ASSERT_PLAIN_DATA(VbptrAt);

static bool collect_vbptrs(Sema* s, const RecordLayout* layout, u64 at, Entity named, VbptrAt* out, u32* count, u32 depth) {
    if (depth > 32) return false;
    Entity self = Entity{layout->name_decl != 0 ? layout->name_decl : layout->decl, layout->inst};
    if (layout->flags & kLayoutVbptr) {
        u64 place = at + layout->vbptr_offset;
        bool have = false;
        for (u32 i = 0; i < *count && !have; ++i) have = out[i].offset == place;
        if (!have) {
            if (*count == 32) return false;
            // (Shared with a base: named as that base's is, by the first base on the way.)
            Entity name = named.decl != 0 ? named : layout->shared_vbptr_base.decl != 0 ? layout->shared_vbptr_base : self;
            out[(*count)++] = VbptrAt{place, at, layout, name};
        }
    }
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
        if (bl == nullptr) return false;
        if (bl->vbase_count == 0) continue;
        if (!collect_vbptrs(s, bl, at + base.offset, named.decl != 0 ? named : Entity{base.decl, base.inst}, out, count, depth + 1)) return false;
    }
    return true;
}

// The vbptrs of an object of `layout`'s class, its own parts' and then its virtual bases'.
static bool object_vbptrs(Sema* s, const RecordLayout* layout, VbptrAt* out, u32* count) {
    *count = 0;
    if (!collect_vbptrs(s, layout, 0, Entity{}, out, count, 0)) return false;
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
        if (bl == nullptr) return false;
        if (bl->vbase_count != 0 && !collect_vbptrs(s, bl, base.offset, Entity{base.decl, base.inst}, out, count, 1)) return false;
    }
    return true;
}

// Where virtual base `vbase` is in a whole object of `layout`'s class.
static bool vbase_offset(Sema* s, const RecordLayout* layout, const RecordLayout* vbase, u64* offset) {
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        if (layout_of(s, base.decl, base.inst, &why) == vbase) {
            *offset = base.offset;
            return true;
        }
    }
    return false;
}

// The entry of virtual base `vbase` among the bases of `layout`'s class, or null.
static const BasePlace* vbase_entry(Sema* s, const RecordLayout* layout, const RecordLayout* vbase) {
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace* base = &s->bases.data[layout->first_base + i];
        Why why = Why::None;
        if (layout_of(s, base->decl, base->inst, &why) == vbase) return base;
    }
    return nullptr;
}

// Whether the class of `layout` is abstract: a slot of one of its tables is pure.
bool class_abstract(Sema* s, const RecordLayout* layout) {
    if (!(layout->flags & kLayoutPolymorphic)) return false;
    Temp temp = temp_begin(&s->scratch);
    Array<VTableAt> tables = {};
    tables.init(&s->scratch);
    bool pure = false;
    if (sema_vtables(s, layout->decl, layout->inst, &tables)) {
        for (u32 t = 0; t < tables.count && !pure; ++t) {
            Array<VSlot> slots = {};
            slots.init(&s->scratch);
            if (!sema_vtable_at(s, layout->decl, layout->inst, tables.data[t].offset, &slots)) continue;
            for (u32 i = 0; i < slots.count && !pure; ++i) pure = slots.data[i].kind == kSlotPure;
        }
    }
    temp_end(temp);
    return pure;
}

// Where "this" points in an object of `layout`'s class for its destructor "delete" calls: at the
// first of its tables that has the destructor's slot (at the start, but for a class whose
// destructor overrides a virtual base's).
u64 deleter_shift(Sema* s, const RecordLayout* layout) {
    if (layout->vbase_count == 0 || !(layout->flags & kLayoutPolymorphic)) return 0;
    Temp temp = temp_begin(&s->scratch);
    Array<VTableAt> tables = {};
    tables.init(&s->scratch);
    u64 shift = 0;
    bool found = false;
    if (sema_vtables(s, layout->decl, layout->inst, &tables)) {
        for (u32 t = 0; t < tables.count && !found; ++t) {
            Array<VSlot> slots = {};
            slots.init(&s->scratch);
            if (!sema_vtable_at(s, layout->decl, layout->inst, tables.data[t].offset, &slots)) continue;
            for (u32 i = 0; i < slots.count && !found; ++i) {
                if (slots.data[i].kind != kSlotDestructor) continue;
                shift = tables.data[t].offset;
                found = true;
            }
        }
    }
    temp_end(temp);
    return shift;
}

// Stores, in the whole object of `layout`'s class at `to`, its vbptrs; the vbtables are defined
// in the module (and only that, with `to` empty).
void store_vbptrs(Emit* e, Str to, const RecordLayout* layout) {
    Sema* s = e->s;
    Module* m = e->m;
    if (e->why != nullptr) return;
    VbptrAt vbptrs[32] = {};
    u32 count = 0;
    if (!object_vbptrs(s, layout, vbptrs, &count)) {
        fail(e, "an object with more virtual bases than are followed");
        return;
    }
    QualType type = layout_type(s, layout);
    bool exported = layout->inst == 0 ? sema_declspec(s, layout->decl, str_lit("dllexport")) : sema_exported_base(s, layout->inst);
    Array<VTableAt> names = {};
    names.init(m->scratch);
    if (!sema_vbtables(s, layout->decl, layout->inst, &names)) {
        fail(e, "a class whose vbtables are not known");
        return;
    }
    for (u32 v = 0; v < count && e->why == nullptr; ++v) {
        const VbptrAt at = vbptrs[v];
        const VTableAt* named = nullptr;
        for (u32 k = 0; k < names.count && named == nullptr; ++k) {
            if (names.data[k].offset == at.offset) named = &names.data[k];
        }
        u64 name_at = arena_pos(m->scratch);
        if (named == nullptr || !sema_mangle_table(s, type, named->path, named->path_len, true, m->scratch)) {
            fail(e, "a class whose vbtable has no name yet");
            return;
        }
        Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
        // Its entries: the vbptr's place in its part, back; then each of the part's virtual
        // bases, in the part's own order, from the vbptr.
        const RecordLayout* order[32] = {};
        u32 vbases = 0;
        if (!collect_vbases(s, at.owner, order, &vbases, 32, 0)) {
            fail(e, "an object with more virtual bases than are followed");
            return;
        }
        i64 entries[33] = {};
        entries[0] = -static_cast<i64>(at.offset - at.owner_at);
        for (u32 k = 0; k < vbases; ++k) {
            u32 index = 0;
            u64 where = 0;
            if (!vbtable_index(s, at.owner, order[k], &index, 0) || index > vbases || !vbase_offset(s, layout, order[k], &where)) {
                fail(e, "a virtual base whose place is not known");
                return;
            }
            entries[index] = static_cast<i64>(where) - static_cast<i64>(at.offset);
        }
        u64 text_at = arena_pos(m->scratch);
        putf(m->scratch, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = %s unnamed_addr constant [%u x i32] [", S(name), S(name),
             exported ? "weak_odr dso_local dllexport" : "linkonce_odr dso_local", vbases + 1);
        for (u32 k = 0; k <= vbases; ++k) putf(m->scratch, "%si32 %lld", k != 0 ? ", " : "", static_cast<long long>(entries[k]));
        put(m->scratch, str_lit("], comdat, align 4\n\n"));
        Str text = Str{reinterpret_cast<const char*>(m->scratch->base) + text_at, arena_pos(m->scratch) - text_at};
        u32 used = note_used(m, name, 0, 0, false);
        if (!m->used.data[used].defined) {
            m->used.data[used].defined = true;
            m->static_definitions.push(text);
        }
        if (to.len == 0) continue;  // (defined only)
        Str place = offset_address(e, to, at.offset);
        ensure_block(e);
        putf(e->out, "  store ptr @\"%.*s\", ptr %.*s, align 8\n", S(name), S(place));
    }
}

u32 class_instance(Sema* s, u32 inst);

// How far into an object of its class the "this" of member function `fn` (in `inst`) points:
// for a virtual function whose slot is in the table of a base that is not at the object's start
// (an override of that base's function), that table's place, which is where calls through it
// leave "this"; else 0.
u64 this_shift(Sema* s, u32 fn, u32 inst) {
    u32 declared = member_declaration(s, fn, inst);
    bool unknown = false;
    if ((function_facts(s, declared, class_instance(s, inst), &unknown) & kFactVirtual) == 0 || unknown) return 0;
    if (s->p->decls.data[declared].name == kNameDestructor) {
        // (A virtual destructor that overrides only a virtual base's takes "this" at that base's
        // table, as "delete" does.)
        u32 owner = s->p->decls.data[declared].parent;
        Why why = Why::None;
        const RecordLayout* layout = owner != 0 ? layout_of(s, tag_key(s, owner), class_instance(s, inst), &why) : nullptr;
        return layout != nullptr ? deleter_shift(s, layout) : 0;
    }
    u64 offset = 0;
    u32 index = 0;
    if (!sema_vtable_place(s, declared, class_instance(s, inst), &offset, &index)) return 0;
    return offset;
}

// Copies an object of a plain class, or fills one with zeros (`from` empty). `assign` for an
// assignment, which leaves the object's table as it is: the object may be of a derived class.
// A copy that makes an object gives it its class's own table.
void copy_object(Emit* e, Str to, Str from, QualType type, bool assign, u32 depth);
void copy_closure(Emit* e, Str to, Str from, QualType type);
bool closure_size(Emit* e, QualType type, u32* size, u32* align);
const LambdaInfo* closure_with_objects(const Module* m, Sema* s, QualType type);

void copy_bytes(Emit* e, Str to, Str from, const RecordLayout* layout, bool assign = false) {
    if (e->why != nullptr || layout->size == 0) return;
    if (from.len != 0 && !bytes_class(e->s, layout, 0)) {
        // A class with a copy of its own, or members that have: not its bytes.
        copy_object(e, to, from, layout_type(e->s, layout), assign, 0);
        return;
    }
    ensure_block(e);
    if (from.len != 0) {
        e->m->uses_memcpy = true;
        Str kept = {};
        if (assign && (layout->flags & kLayoutPolymorphic)) {
            kept = temp_name(e);
            putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(kept), S(to));
        }
        putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %u, i1 false)\n", layout->align, S(to), layout->align,
             S(from), layout->size);
        if (kept.len != 0) {
            putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(kept), S(to));
        } else {
            store_table(e, to, layout);
        }
    } else {
        e->m->uses_memset = true;
        putf(e->out, "  call void @llvm.memset.p0.i64(ptr align %u %.*s, i8 0, i64 %u, i1 false)\n", layout->align, S(to), layout->size);
    }
}

const char* linkage_of(Sema* s, u32 decl, u32 inst, bool is_function, bool* comdat);
// Whether the function `definition`, in `inst`, is generated only where it is used: one that
// other object files may define too. (And a function template's instance the program
// specializes itself, which is found only from a use of the instance.)
// Whether `fn` is a destructor or a default constructor declared "= default" outside its class
// ("X::~X() = default;"): a function the class would have had anyway, defined there, with
// nothing for its body. It is generated as one with an empty body is.
bool defaulted_outside(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function || d.init != 0 || (d.name != kNameDestructor && d.name != kNameConstructor)) return false;
    const Scope& scope = p->scopes.data[d.scope];
    if (scope.kind != ScopeKind::Class || d.parent == scope.owner || (d.flags & kDeclFriend)) return false;
    const DeclSyntax* fx = syntax_or_null(s, fn);
    if (fx == nullptr || !(fx->extra & kSyntaxDefaulted)) return false;
    if (d.name == kNameDestructor) return true;
    QualType type = decl_type(s, fn, 0);
    return type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Function && canonical_type(s, type).c == 0;
}

// Whether the condition at `node` is "std::is_constant_evaluated()" or
// "__builtin_is_constant_evaluated()", in parentheses or after "!" (*negated) or not.
static bool constant_evaluated_test(Sema* s, u32 node, bool* negated) {
    const Parser* p = s->p;
    *negated = false;
    for (u32 steps = 0; steps < 8 && node != 0; ++steps) {
        const Node& n = p->nodes.data[node];
        if (n.kind == NodeKind::Paren) {
            node = n.first;
            continue;
        }
        if (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Exclaim) {
            *negated = !*negated;
            node = n.first;
            continue;
        }
        break;
    }
    if (node == 0) return false;
    const Node& call = p->nodes.data[node];
    if (call.kind != NodeKind::Call || call.first == 0 || p->nodes.data[call.first].next != 0) return false;
    const Node& callee = p->nodes.data[call.first];
    if (callee.kind != NodeKind::Name) return false;
    const PpToken& name = tok_at(s, callee.tok);
    if (name.kind != Tok::Identifier) return false;
    Str text = ident_text(s, name.ident);
    return str_eq(text, str_lit("is_constant_evaluated")) || str_eq(text, str_lit("__builtin_is_constant_evaluated"));
}

static void compare_members(Emit* e, const RecordLayout& layout, Str self, Str other, u32 unequal);

// Which function "= default" gives a body that is generated as written out: 1 for an
// operator== ("bool operator==(const X&) const = default;", the bases then the members compared
// in order), 2 for a copy or move assignment (the bases and members assigned in order); 0 for
// any other.
u32 defaulted_special(Sema* s, u32 fn) {
    const Decl& d = s->p->decls.data[fn];
    if (d.kind != DeclKind::Function || (d.init != 0 && s->p->nodes.data[d.init].kind == NodeKind::Body)) return 0;
    bool equality = d.name == kNameOperatorTok + static_cast<u32>(Tok::EqualEqual);
    bool assignment = d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && s->p->scopes.data[d.scope].kind == ScopeKind::Class;
    if (!equality && !assignment) return 0;
    const DeclSyntax* fx = syntax_or_null(s, fn);
    if (fx == nullptr || !(fx->extra & kSyntaxDefaulted) || (fx->extra & kSyntaxDeleted)) return 0;
    return equality ? 1 : 2;
}

// Whether `fn` has a body to generate: one written, or one "= default" outside its class gives
// it, or a defaulted operator== or assignment (defaulted_special).
bool has_body(Sema* s, u32 fn) {
    const Decl& d = s->p->decls.data[fn];
    return (d.init != 0 && s->p->nodes.data[d.init].kind == NodeKind::Body) || defaulted_outside(s, fn) || defaulted_special(s, fn) != 0;
}

bool on_demand(Sema* s, u32 definition, u32 inst, bool* comdat) {
    const char* linkage = linkage_of(s, definition, inst, true, comdat);
    if (linkage[0] != 'd' && linkage[0] != 'w') return true;
    if (inst != 0 && linkage[0] == 'w') return true;  // (an exported class's base's member: see emit_exported_bases)
    return inst != 0 && ((s->p->decls.data[definition].flags & kDeclSpecialization) != 0 || specialized_member_inst(s, definition) == inst);
}
u32 note_used(Module* m, Str name, u32 decl, u32 inst, bool is_function);
Val load(Emit* e, Val lvalue);
void store(Emit* e, Val v, Str address);

const Scope& home_scope(const Parser* p, u32 fn);

// Whether `fn` (in `inst`) is a constructor of a class with virtual bases: one that takes, last,
// whether it makes the whole object (1) or a base's part of one (0), which does not make the
// virtual bases.
bool constructor_takes_flag(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    if (p->decls.data[fn].name != kNameConstructor) return false;
    u32 owner = home_scope(p, fn).owner;
    if (owner == 0 || p->decls.data[owner].kind != DeclKind::Class) return false;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, tag_key(s, owner), class_instance(s, inst), &why);
    return layout != nullptr && layout->vbase_count != 0;
}

// A call of a class's own destructor, copy constructor or copy assignment, `fn`, for the
// object at `object`, with the object at `other` for the two that take one.
void special_call(Emit* e, u32 fn, u32 inst, Str object, Str other) {
    Sema* s = e->s;
    const Parser* p = s->p;
    bool part = e->part_call;
    e->part_call = false;
    if (e->why != nullptr) return;
    u64 start = arena_pos(e->scratch);
    if (!sema_mangle(s, fn, inst, e->scratch)) {
        fail(e, "a destructor or a copy with no mangled name yet");
        return;
    }
    Str name = Str{reinterpret_cast<const char*>(e->scratch->base) + start, arena_pos(e->scratch) - start};
    note_used(e->m, name, fn, inst, true);
    u32 definition = definition_of(s, fn, inst);
    bool comdat = false;
    if (has_body(s, definition) && on_demand(s, definition, inst, &comdat)) {
        bool added = false;
        e->m->is_wanted.find_or_add((u64{inst} << 32) | definition, 1, &added);
        if (added) e->m->wanted.push(Entity{definition, inst});
    }
    ensure_block(e);
    bool is_destructor = p->decls.data[fn].name == kNameDestructor;
    if (is_destructor) {
        Str at = offset_address(e, object, this_shift(s, fn, inst));
        ensure_block(e);
        putf(e->out, "  call void @\"%.*s\"(ptr %.*s)\n", S(name), S(at));
    } else {
        Str ignored = temp_name(e);
        putf(e->out, "  %.*s = call ptr @\"%.*s\"(ptr %.*s, ptr %.*s", S(ignored), S(name), S(object), S(other));
        if (constructor_takes_flag(s, fn, inst)) putf(e->out, ", i32 %d", part ? 0 : 1);
        put(e->out, str_lit(")\n"));
    }
}

// A call of the special member `kind` (a constructor that is the default, a copy or a move, or
// an assignment that copies or moves) of class `type`, which has virtual bases, for the object at
// `to` (with the one at `from` for those that take one): the class's own by its name, or the one
// it is given, which the module then defines. A constructor of a base's part (`part`) is told
// so by its last argument.
void call_special(Emit* e, QualType type, u32 kind, Str to, Str from, bool part) {
    Sema* s = e->s;
    Module* m = e->m;
    if (e->why != nullptr) return;
    const RecordLayout* found = plain_layout(s, type);
    if (found == nullptr) {
        fail(e, "an object of a class that is not plain");
        return;
    }
    const RecordLayout layout = *found;
    bool assign = kind == kSpecialCopyAssign || kind == kSpecialMoveAssign;
    bool moving = kind == kSpecialMove || kind == kSpecialMoveAssign;
    if (kind != kSpecialDefault) {
        u32 own = own_special(s, &layout, assign ? kNameOperatorTok + static_cast<u32>(Tok::Equal) : u32{kNameConstructor}, moving);
        if (own != 0) {
            e->part_call = part;
            special_call(e, own, layout.inst, to, from);
            return;
        }
    }
    DeclaredSpecials declared = declared_specials(s, &layout);
    if (moving) {
        // (A class that declares a copy, an assignment or a destructor is given no move: its
        // copy does.)
        bool any = declared.decl[kSpecialCopy] != 0 || declared.decl[kSpecialCopyAssign] != 0 || declared.decl[kSpecialMoveAssign] != 0 ||
                   declared.decl[kSpecialDestructor] != 0 || declared.decl[kSpecialMove] != 0;
        if (any && declared.decl[kind] == 0) kind = assign ? kSpecialCopyAssign : kSpecialCopy;
    }
    u32 decl = declared.defaulted[kind] ? declared.decl[kind] : 0;
    QualType self = canonical(s, type) & ~kQualMask;
    u64 name_at = arena_pos(m->scratch);
    bool named = decl != 0 ? sema_mangle(s, decl, 0, m->scratch) : sema_mangle_special(s, self, kind, false, m->scratch);
    if (!named) {
        fail(e, "a special member with no mangled name yet");
        return;
    }
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    note_used(m, name, decl, 0, true);
    bool listed = false;
    for (u32 i = 0; i < m->specials.count && !listed; ++i) listed = m->specials.data[i] == self && m->special_kinds.data[i] == kind;
    if (!listed) {
        m->specials.push(self);
        m->special_kinds.push(kind);
        m->special_decls.push(decl);
    }
    ensure_block(e);
    Str ignored = temp_name(e);
    putf(e->out, "  %.*s = call ptr @\"%.*s\"(ptr %.*s", S(ignored), S(name), S(to));
    if (kind != kSpecialDefault) putf(e->out, ", ptr %.*s", S(from));
    if (!assign) putf(e->out, ", i32 %d", part ? 0 : 1);
    put(e->out, str_lit(")\n"));
}

// Ends the object of `type` at `address`: its class's destructor, or with none of its own
// its members' and its bases', last made first.
void destroy_object(Emit* e, Str address, QualType type, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    bool part = e->part;
    e->part = false;
    if (e->why != nullptr) return;
    if (const LambdaInfo* held = closure_with_objects(e->m, s, type)) {
        // A closure: the objects it holds copies of, last captured first.
        const LambdaInfo info = *held;
        for (u32 i = info.capture_count; i-- > 0 && e->why == nullptr;) {
            const Capture c = e->m->captures.data[info.first_capture + i];
            if (c.object) destroy_object(e, offset_address(e, address, c.offset), c.type & ~kQualMask, depth + 1);
        }
        return;
    }
    if (!needs_destruction(s, type, 0)) return;
    if (canonical_type(s, type).kind == TypeKind::Array && depth <= 16) {
        // An array: its elements, last first.
        const Type array = canonical_type(s, type);
        QualType element = canonical(s, array.a) & ~kQualMask;
        u64 element_size = 0;
        u32 element_align = 0;
        Why size_why = Why::None;
        if (array.b == 0 || (array.flags & kTypeIncomplete) || !sema_size_align(s, element, &element_size, &element_align, &size_why) || element_size == 0) {
            fail(e, "an array of objects with destructors whose size is not known");
            return;
        }
        if (array.b <= 4) {
            for (u32 i = array.b; i-- > 0 && e->why == nullptr;) destroy_object(e, offset_address(e, address, u64{i} * element_size), element, depth + 1);
            return;
        }
        // (A longer one in a loop, its index counting down.)
        Str index = temp_slot(e, 8, 8);
        if (e->why != nullptr) return;
        ensure_block(e);
        putf(e->out, "  store i64 %u, ptr %.*s, align 8\n", array.b, S(index));
        u32 head = e->labels++;
        u32 body = e->labels++;
        u32 done = e->labels++;
        branch(e, head);
        begin_block(e, head);
        Str at = temp_name(e);
        Str more = temp_name(e);
        putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(at), S(index));
        putf(e->out, "  %.*s = icmp ne i64 %.*s, 0\n", S(more), S(at));
        branch_if(e, more, body, done);
        begin_block(e, body);
        Str next = temp_name(e);
        Str bytes = temp_name(e);
        Str place = temp_name(e);
        putf(e->out, "  %.*s = sub i64 %.*s, 1\n", S(next), S(at));
        putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(next), S(index));
        putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(next), static_cast<unsigned long long>(element_size));
        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(place), S(address), S(bytes));
        destroy_object(e, place, element, depth + 1);
        ensure_block(e);
        branch(e, head);
        begin_block(e, done);
        return;
    }
    if (canonical_type(s, type).kind != TypeKind::Record || depth > kMaxObjectNesting) {
        fail(e, "an object with a destructor of this type");
        return;
    }
    Why why = Why::None;
    const RecordLayout* found = sema_type_layout(s, type, &why);
    if (found == nullptr) {
        fail(e, "an object to destroy whose class is not laid out");
        return;
    }
    const RecordLayout layout = *found;
    u32 own = own_special(s, &layout, kNameDestructor);
    if (own != 0) {
        special_call(e, own, layout.inst, address, Str{});
    } else {
        for (u32 i = layout.field_count; i-- > 0 && e->why == nullptr;) {
            u32 field = s->field_decls.data[layout.first_field + i];
            if (p->decls.data[field].kind != DeclKind::Field) continue;
            QualType field_type = decl_type(s, field, layout.inst);
            if (!needs_destruction(s, field_type, 0)) continue;
            destroy_object(e, offset_address(e, address, s->field_offsets.data[layout.first_field + i] / 8), field_type & ~kQualMask, depth + 1);
        }
        for (u32 i = layout.base_count - layout.vbase_count; i-- > 0 && e->why == nullptr;) {
            const BasePlace base = s->bases.data[layout.first_base + i];
            const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
            if (bl == nullptr) continue;
            e->part = true;
            destroy_object(e, offset_address(e, address, base.offset), layout_type(s, bl), depth + 1);
        }
    }
    // The whole object's virtual bases, last made first, after the rest (as "??_D" ends them):
    // a part's are not its own to end.
    if (part || layout.vbase_count == 0) return;
    const RecordLayout* order[32] = {};
    u32 vbases = 0;
    if (!collect_vbases(s, &layout, order, &vbases, 32, 0)) {
        fail(e, "an object with more virtual bases than are followed");
        return;
    }
    for (u32 i = vbases; i-- > 0 && e->why == nullptr;) {
        u64 offset = 0;
        if (!vbase_offset(s, &layout, order[i], &offset)) {
            fail(e, "a virtual base whose place is not known");
            return;
        }
        e->part = true;
        destroy_object(e, offset_address(e, address, offset), layout_type(s, order[i]), depth + 1);
    }
}

// Copies the object of `type` at `from` to `to` where that is not copying bytes: by the
// class's own copy constructor (or, for `assign`, its copy assignment), or with none of its
// own, base by base and member by member.
// Copies the closure of `type` at `from` to `to` (or moves it, with Emit::moving): the bytes
// of what it captures, and each copy of an object by that object's constructor.
void copy_closure(Emit* e, Str to, Str from, QualType type) {
    Sema* s = e->s;
    if (e->why != nullptr) return;
    const LambdaInfo* held = closure_with_objects(e->m, s, type);
    u32 size = 0;
    u32 align = 1;
    if (held == nullptr) {
        if (!closure_size(e, type, &size, &align)) return;
        ensure_block(e);
        e->m->uses_memcpy = true;
        putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %u, i1 false)\n", align, S(to), align, S(from), size);
        return;
    }
    const LambdaInfo info = *held;
    u32 at = 0;
    for (u32 i = 0; i <= info.capture_count && e->why == nullptr; ++i) {
        // The bytes up to the next copy of an object (or the closure's end), then that copy.
        const Capture c = i < info.capture_count ? e->m->captures.data[info.first_capture + i] : Capture{};
        if (i < info.capture_count && !c.object) continue;
        u32 until = i < info.capture_count ? c.offset : info.size;
        if (until > at) {
            // (Each address made before the next, as they are written: the order of a call's
            // arguments is not.)
            Str a = offset_address(e, to, at);
            Str b = offset_address(e, from, at);
            ensure_block(e);
            e->m->uses_memcpy = true;
            putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %.*s, ptr align 1 %.*s, i64 %u, i1 false)\n", S(a), S(b), until - at);
        }
        if (i == info.capture_count) break;
        u64 bytes = 0;
        u32 object_align = 0;
        Why why = Why::None;
        bool inner_closure = canonical_type(s, c.type).kind == TypeKind::Closure;
        u32 closure_bytes = 0;
        if (inner_closure ? !closure_size(e, c.type, &closure_bytes, &object_align) : !sema_size_align(s, c.type, &bytes, &object_align, &why)) {
            fail(e, "a closure that holds a copy of an object whose size is not known");
            return;
        }
        if (inner_closure) bytes = closure_bytes;
        Str a = offset_address(e, to, c.offset);
        Str b = offset_address(e, from, c.offset);
        if (inner_closure) {
            copy_closure(e, a, b, c.type & ~kQualMask);  // (a closure it holds, which holds objects)
        } else {
            copy_object(e, a, b, c.type & ~kQualMask, false, 1);
        }
        at = c.offset + static_cast<u32>(bytes);
    }
}

void copy_object(Emit* e, Str to, Str from, QualType type, bool assign, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    bool part = e->part;
    bool body = e->special_body;
    e->part = false;
    e->special_body = false;
    if (e->why != nullptr) return;
    const RecordLayout* found = plain_layout(s, type);
    if (found == nullptr || depth > kMaxObjectNesting) {
        fail(e, "a copy of an object of a class that is not plain");
        return;
    }
    const RecordLayout layout = *found;
    if (layout.vbase_count != 0 && !body) {
        // (A class with virtual bases: by its special member, which finds them.)
        u32 kind = assign ? (e->moving ? kSpecialMoveAssign : kSpecialCopyAssign) : (e->moving ? kSpecialMove : kSpecialCopy);
        call_special(e, type, kind, to, from, part);
        return;
    }
    if (bytes_class(s, &layout, 0)) {
        copy_bytes(e, to, from, plain_layout(s, type), assign);
        return;
    }
    u32 own = own_special(s, &layout, assign ? kNameOperatorTok + static_cast<u32>(Tok::Equal) : u32{kNameConstructor}, e->moving);
    if (own != 0) {
        special_call(e, own, layout.inst, to, from);
        return;
    }
    if (layout.flags & kLayoutUnion) {
        // A union with no copy of its own: its bytes, as the implicit one that the language
        // gives one copyable at all copies them.
        ensure_block(e);
        e->m->uses_memcpy = true;
        putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %u, i1 false)\n", layout.align, S(to), layout.align, S(from), layout.size);
        return;
    }
    Why why = Why::None;
    if (assign && layout.vbase_count != 0) {
        // With virtual bases, an assignment assigns the bases it names, in order: a virtual
        // one where each object's vbtable says it is.
        u32 def = 0;
        u32 env = 0;
        const BaseSpec* specs = nullptr;
        u32 count = 0;
        if (!class_pattern(s, layout.decl, layout.inst, &def, &env, &why) || !class_bases(s, def, env, &specs, &count, &why)) {
            fail(e, "a class whose bases are not known");
            return;
        }
        for (u32 i = 0; i < count && e->why == nullptr; ++i) {
            const BaseSpec spec = specs[i];
            const RecordLayout* bl = layout_of(s, spec.decl, spec.inst, &why);
            if (bl == nullptr) {
                fail(e, "a base whose layout is not known");
                return;
            }
            QualType base_type = layout_type(s, bl);
            Str a = {};
            Str b = {};
            if (spec.is_virtual) {
                u32 index = 0;
                if (!vbtable_index(s, &layout, bl, &index, 0)) {
                    fail(e, "a virtual base whose place is not known");
                    return;
                }
                a = virtual_base_address(e, to, layout.vbptr_offset, index);
                b = virtual_base_address(e, from, layout.vbptr_offset, index);
            } else {
                u64 offset = 0;
                if (!base_layout_place(s, &layout, bl, &offset, 0)) {
                    fail(e, "a base whose place is not known");
                    return;
                }
                a = offset_address(e, to, offset);
                b = offset_address(e, from, offset);
            }
            e->part = true;
            copy_object(e, a, b, base_type, assign, depth + 1);
        }
    } else {
        // (A copy constructor's virtual bases are made by the whole object's: see emit_special.)
        for (u32 i = 0; i + layout.vbase_count < layout.base_count && e->why == nullptr; ++i) {
            const BasePlace base = s->bases.data[layout.first_base + i];
            const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
            if (bl == nullptr) {
                fail(e, "a base whose layout is not known");
                return;
            }
            Str a = offset_address(e, to, base.offset);
            Str b = offset_address(e, from, base.offset);
            e->part = true;
            copy_object(e, a, b, layout_type(s, bl), assign, depth + 1);
        }
    }
    if (!assign) store_table(e, to, plain_layout(s, type));
    for (u32 i = 0; i < layout.field_count && e->why == nullptr; ++i) {
        u32 field = s->field_decls.data[layout.first_field + i];
        u64 offset = s->field_offsets.data[layout.first_field + i] / 8;
        Str a = offset_address(e, to, offset);
        Str b = offset_address(e, from, offset);
        QualType field_type = p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout.inst) : type_record(s, tag_key(s, field), layout.inst);
        if (field_type == 0 || is_unresolved(s, field_type)) {
            fail(e, "a member with no type");
            return;
        }
        TypeKind kind = canonical_type(s, field_type).kind;
        if (kind == TypeKind::Record) {
            copy_object(e, a, b, field_type & ~kQualMask, assign, depth + 1);
        } else if (kind == TypeKind::Closure) {
            // (A closure has no assignment of its own, but one that captures nothing.)
            if (assign && closure_with_objects(e->m, s, field_type) != nullptr) {
                fail(e, "an assignment of a closure that holds objects");
                return;
            }
            copy_closure(e, a, b, field_type & ~kQualMask);
        } else if (kind == TypeKind::Array) {
            u64 size = 0;
            u32 align = 0;
            if (!sema_size_align(s, field_type, &size, &align, &why)) {
                fail(e, "a copy of an array whose size is not known");
                return;
            }
            if (!bytes_type(s, field_type, 0)) {
                // An array of objects copied each by its own: element by element, in order.
                QualType element = canonical_type(s, field_type).a & ~kQualMask;
                u64 count = canonical_type(s, field_type).b;
                // (An array of arrays: all their elements, one after another.)
                for (u32 steps = 0; steps < 8 && canonical_type(s, element).kind == TypeKind::Array; ++steps) {
                    count *= canonical_type(s, element).b;
                    element = canonical_type(s, element).a & ~kQualMask;
                }
                u64 each = count != 0 ? size / count : 0;
                if (canonical_type(s, element).kind != TypeKind::Record || count == 0) {
                    fail(e, "a copy of an array of objects that are not plain bytes");
                    return;
                }
                if (count > 8) {
                    // (Many: a loop over them.)
                    Str index = temp_slot(e, 8, 8);
                    if (e->why != nullptr) return;
                    ensure_block(e);
                    putf(e->out, "  store i64 0, ptr %.*s, align 8\n", S(index));
                    u32 head = e->labels++;
                    u32 each_block = e->labels++;
                    u32 done = e->labels++;
                    branch(e, head);
                    begin_block(e, head);
                    Str at = temp_name(e);
                    Str more = temp_name(e);
                    putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(at), S(index));
                    putf(e->out, "  %.*s = icmp ult i64 %.*s, %llu\n", S(more), S(at), static_cast<unsigned long long>(count));
                    branch_if(e, more, each_block, done);
                    begin_block(e, each_block);
                    Str bytes = temp_name(e);
                    Str ea = temp_name(e);
                    Str eb = temp_name(e);
                    putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(at), static_cast<unsigned long long>(each));
                    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(ea), S(a), S(bytes));
                    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(eb), S(b), S(bytes));
                    copy_object(e, ea, eb, element, assign, depth + 1);
                    if (e->why != nullptr) return;
                    ensure_block(e);
                    Str next = temp_name(e);
                    Str again = temp_name(e);
                    putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(again), S(index));
                    putf(e->out, "  %.*s = add i64 %.*s, 1\n", S(next), S(again));
                    putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(next), S(index));
                    branch(e, head);
                    begin_block(e, done);
                    continue;
                }
                for (u64 k = 0; k < count && e->why == nullptr; ++k) {
                    Str ea = offset_address(e, a, k * each);
                    Str eb = offset_address(e, b, k * each);
                    copy_object(e, ea, eb, element, assign, depth + 1);
                }
                continue;
            }
            ensure_block(e);
            e->m->uses_memcpy = true;
            putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %llu, i1 false)\n", align, S(a), align, S(b),
                 static_cast<unsigned long long>(size));
        } else {
            Val source = {};
            source.text = b;
            source.type = field_type;
            source.scalar = scalar_of(s, field_type);
            source.is_lvalue = true;
            bool is_bit_field = false;
            u32 width = p->decls.data[field].kind == DeclKind::Field ? field_bit_width(s, field, layout.inst, &is_bit_field) : 0;
            if (!is_bit_field) {
                store(e, load(e, source), a);
                continue;
            }
            // A bit-field: its bits alone, since the bytes around them are other members'.
            u64 bits = s->field_offsets.data[layout.first_field + i];
            if (width == 0 || (bits % 8) + width > 64) {
                fail(e, "a bit-field of this type");
                return;
            }
            source.bit_width = static_cast<u8>(width);
            source.bit_shift = static_cast<u8>(bits % 8);
            Val target = source;
            target.text = a;
            store_in(e, load(e, source), target);
        }
    }
}


// The lambda whose closure `type` is, if the module has come to it and its closure holds copies
// of objects that are ended with it; else null.
const LambdaInfo* closure_with_objects(const Module* m, Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return nullptr;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Closure) return nullptr;
    for (u32 i = 0; i < m->lambdas.count; ++i) {
        const LambdaInfo& info = m->lambdas.data[i];
        if (info.node == c.a && info.inst == c.d && info.bind == c.b) return info.has_objects ? &info : nullptr;
    }
    return nullptr;
}

// Notes that the variable or parameter of `type` at `address` is alive and is to be destroyed
// when its block is left.
void push_clean(Emit* e, Str address, QualType type) {
    if (e->why != nullptr || (!needs_destruction(e->s, type, 0) && closure_with_objects(e->m, e->s, type) == nullptr)) return;
    if (e->clean_count == 128) {
        fail(e, "this many objects with destructors alive at once");
        return;
    }
    e->clean_at[e->clean_count] = address;
    e->clean_made_as[e->clean_count] = ++e->clean_made;
    e->clean_type[e->clean_count++] = type;
}

// Notes that the temporary of `type` at `address` is to be destroyed when the expression is done.
void push_temp(Emit* e, Str address, QualType type) {
    if (e->why != nullptr || (!needs_destruction(e->s, type, 0) && closure_with_objects(e->m, e->s, type) == nullptr)) return;
    if (e->temp_count == kMaxTemps) {
        fail(e, "this many temporaries with destructors in one expression");
        return;
    }
    Str flag = {};
    if (e->conditional != 0) {
        // Made where it may not be evaluated: a byte, 0 when the function starts, says
        // whether it was, and the expression's end destroys it only then.
        flag = temp_slot(e, 1, 1);
        if (e->why != nullptr) return;
        e->slot_aligns[e->slot_count - 1] |= kSlotZeroed;
        ensure_block(e);
        putf(e->out, "  store i8 1, ptr %.*s, align 1\n", S(flag));
    }
    e->temp_at[e->temp_count] = address;
    e->temp_flag[e->temp_count] = flag;
    e->temp_type[e->temp_count++] = type;
}

// The end of an expression that is not part of another: its temporaries are destroyed, last
// made first.
void flush_temps(Emit* e) {
    while (e->temp_count != 0 && e->why == nullptr) {
        --e->temp_count;
        if (e->terminated) continue;
        Str flag = e->temp_flag[e->temp_count];
        if (flag.len == 0) {
            destroy_object(e, e->temp_at[e->temp_count], e->temp_type[e->temp_count], 0);
            continue;
        }
        ensure_block(e);
        Str was = temp_name(e);
        Str made = temp_name(e);
        u32 yes = e->labels++;
        u32 done = e->labels++;
        putf(e->out, "  %.*s = load i8, ptr %.*s, align 1\n", S(was), S(flag));
        putf(e->out, "  %.*s = icmp ne i8 %.*s, 0\n", S(made), S(was));
        branch_if(e, made, yes, done);
        begin_block(e, yes);
        destroy_object(e, e->temp_at[e->temp_count], e->temp_type[e->temp_count], 0);
        ensure_block(e);
        putf(e->out, "  store i8 0, ptr %.*s, align 1\n", S(flag));
        branch(e, done);
        begin_block(e, done);
    }
    e->temp_count = 0;
}

// Destroys the variables made since `down_to` of them were alive, last made first. They stay
// listed: this is one way out of their block, and there may be others.
void destroy_down_to(Emit* e, u32 down_to) {
    for (u32 i = e->clean_count; i-- > down_to && e->why == nullptr;) destroy_object(e, e->clean_at[i], e->clean_type[i], 0);
}

// Before a return: everything alive is destroyed.
void leave(Emit* e) {
    if (e->why != nullptr || e->terminated) return;
    flush_temps(e);
    destroy_down_to(e, 0);
}

// ---- expressions -----------------------------------------------------------------------------

Val expr(Emit* e, u32 node);
Val rvalue(Emit* e, u32 node);
Val lambda_expr(Emit* e, u32 node);
Val closure_call(Emit* e, u32 node, u32 object_node = 0, const QualType* explicit_types = nullptr, u32 explicit_count = 0);
Val closure_pointer(Emit* e, u32 node, QualType target);
i32 generic_lambda_for(Emit* e, u32 index, QualType closure, const Expr* given, u32 given_count, const QualType* explicit_types = nullptr, u32 explicit_count = 0);
i32 namespace_lambda(Emit* e, const Type& c);
Val constant_expr(Emit* e, u32 node, QualType type);
void object_into(Emit* e, u32 node, Str to, QualType type);
Val declared_expr(Emit* e, u32 node, u32 decl);
Val local_value(Emit* e, u32 decl, QualType declared);
void value_into(Emit* e, u32 node, Str to, QualType type);
Val call_given(Emit* e, u32 node, u32 fn, u32 inst, QualType type, const Val* operands, u32 count, Str into);
void construct_into(Emit* e, QualType type, u32 init, bool direct, Str to);
void default_member(Emit* e, const RecordLayout* layout, u32 i, Str to);
bool default_does_nothing(Emit* e, QualType type, u32 depth);
void bind_member(Emit* e, QualType field_type, u32 init, Str address);
void closure_into(Emit* e, u32 init, Str address, QualType type);
void default_into(Emit* e, QualType type, Str to, bool zero, u32 depth);
void array_into(Emit* e, u32 list, Str to, QualType type);
Val operator_call(Emit* e, u32 node);
void prepare_lambdas(Emit* e, u32 node, u32 depth);
bool closures_wanted(Emit* e, QualType type);
Val conditional_made(Emit* e, u32 node, Str into);
void list_constructed(Emit* e, const OverloadResult& r, const u32* nodes, u32 count, Str to);
Val rvalue_for(Emit* e, u32 node, QualType target);

// The value of "this".
Str this_pointer(Emit* e) {
    if (e->this_at.len != 0) return e->this_at;
    if (e->this_class == 0 || e->seh_filter) {
        fail(e, "this outside a member function");
        return Str{};
    }
    ensure_block(e);
    Str made = temp_name(e);
    putf(e->out, "  %.*s = load ptr, ptr %%this.addr, align 8\n", S(made));
    return made;
}

// Field `field` of the object of class type `cls` at `address`: an lvalue of type `type`.
Val field_of(Emit* e, Str address, QualType cls, u32 field, QualType type, u8 bit_width) {
    Sema* s = e->s;
    if (e->why != nullptr) return Val{};
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, cls, &why);
    u64 offset = 0;
    u32 bit = 0;
    u32 owner_inst = 0;
    if (layout == nullptr) return fail(e, "a member whose place is not known");
    if (!field_place(s, layout, field, &offset, 0, bit_width != 0 ? &bit : nullptr, &owner_inst)) {
        // A member of a virtual base: that base is found through the object's vbtable.
        bool found = false;
        for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count && !found && (layout->flags & kLayoutVbptr); ++i) {
            const BasePlace& base = s->bases.data[layout->first_base + i];
            const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
            u32 index = 0;
            if (inner == nullptr || !field_place(s, inner, field, &offset, 0, bit_width != 0 ? &bit : nullptr, &owner_inst)) continue;
            if (!vbtable_index(s, layout, inner, &index, 0)) break;
            address = virtual_base_address(e, address, layout->vbptr_offset, index);
            found = true;
        }
        if (!found) return fail(e, "a member whose place is not known");
    }
    if (bit_width != 0) {
        // A bit-field: some of the bits of the bytes from there. (They never reach past the
        // unit of the declared type the field is in, so 64 bits hold them.)
        Scalar bits = scalar_of(s, type);
        bit_width = static_cast<u8>(bit_width - 1);  // (semantic analysis keeps the width and one more)
        if ((bits.kind != kInt && bits.kind != kBool) || bit_width == 0 || bit + bit_width > 64 || (bits.kind == kInt && bit_width > bits.bits)) {
            return fail(e, "a bit-field of this type");
        }
    }
    QualType declared = decl_type(s, field, owner_inst);
    if (declared == 0 || is_unresolved(s, declared)) return fail(e, "a member with no type");
    Val v = {};
    v.text = offset_address(e, address, offset);
    if (is_reference(s, declared) && e->why == nullptr) {
        // The member holds the address of what it refers to.
        ensure_block(e);
        Str referred = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(referred), S(v.text));
        v.text = referred;
    }
    v.type = type;
    v.scalar = scalar_of(s, type);
    v.is_lvalue = true;
    v.bit_width = bit_width;
    v.bit_shift = static_cast<u8>(bit);
    return v;
}

Val arrow_object(Emit* e, u32 node);

// "a.m" and "p->m".
Val member_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a member with no type");
    u32 decl = 0;
    u32 inst = 0;
    if (!body_member(&e->typer, node, &decl, &inst)) return fail(e, "a member that is not decided");
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Enumerator) return constant_expr(e, node, typed.type);
    if (d.kind == DeclKind::Var) return declared_expr(e, node, decl);  // a static member: "a.m" is the class's m
    if (d.kind != DeclKind::Field) return fail(e, "a member that is not a field");
    bool arrow = n.op == static_cast<u16>(Tok::Arrow);
    Val object = arrow ? arrow_object(e, n.first) : expr(e, n.first);
    if (e->why != nullptr) return Val{};
    QualType cls = object.type;
    if (arrow) {
        const Type pc = canonical_type(s, object.type);
        if (pc.kind != TypeKind::Pointer) return fail(e, "-> on something that is not a pointer");
        cls = pc.a;
    } else if (!object.is_lvalue) {
        return fail(e, "a member of a temporary");
    }
    return field_of(e, object.text, cls, decl, typed.type, typed.bit_width);
}

Val through_conversion(Emit* e, Val object, bool explicit_too);
Val through_conversion_to(Emit* e, Val object, QualType to);
Val member_result(Emit* e, Val object, u32 fn, u32 inst, QualType target);

Val rvalue(Emit* e, u32 node) {
    Val v = expr(e, node);
    // An object where a number or a pointer is wanted: what its conversion function gives.
    if (e->why == nullptr && v.is_lvalue && v.scalar.kind == kNone && canonical_type(e->s, v.type).kind == TypeKind::Record) return through_conversion(e, v, false);
    return v.is_lvalue ? load(e, v) : v;
}

// The pointer "x->m" goes through, x being the expression at `node`: x itself, or for an
// object what its class's operator-> returns, and so on down to a pointer.
Val arrow_object(Emit* e, u32 node) {
    Sema* s = e->s;
    Val v = expr(e, node);
    for (u32 steps = 0; e->why == nullptr && v.scalar.kind == kNone && canonical_type(s, v.type).kind == TypeKind::Record; ++steps) {
        if (!v.is_lvalue || steps == 8) return fail(e, "-> on a temporary object");
        u32 inst = 0;
        u32 fn = body_arrow_function(s, v.type, &inst);
        if (fn == 0) return fail(e, "-> on an object whose operator-> is not decided");
        QualType type = expr_decl_type(s, fn, inst);
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return fail(e, "-> on an object whose operator-> is not decided");
        v = member_result(e, v, fn, inst, canonical_type(s, type).a);
    }
    if (e->why != nullptr) return Val{};
    return v.is_lvalue ? load(e, v) : v;
}

// The integral promotions: what is narrower than int becomes int.
Scalar promoted(Scalar sc) {
    if (sc.kind == kBool || (sc.kind == kInt && sc.bits < 32)) return Scalar{kInt, 32, true};
    return sc;
}

// The usual arithmetic conversions: the type two operands of a binary operator share.
Scalar common_scalar(Scalar a, Scalar b) {
    if (a.kind == kFloat || b.kind == kFloat) {
        u8 bits = 32;
        if (a.kind == kFloat && a.bits > bits) bits = a.bits;
        if (b.kind == kFloat && b.bits > bits) bits = b.bits;
        return Scalar{kFloat, bits, false};
    }
    a = promoted(a);
    b = promoted(b);
    if (a.bits == b.bits) return Scalar{kInt, a.bits, a.is_signed && b.is_signed};
    return a.bits > b.bits ? a : b;
}

// The declaration's type in the function being generated.
QualType declared_type(Emit* e, u32 decl) {
    // (An "auto" parameter of the lambda being generated for one call's types.)
    for (u32 i = 0; i < e->typer.auto_count; ++i) {
        if (e->typer.auto_params[i] == decl) return e->typer.auto_types[i];
    }
    // (A local declared with them, "decltype(Values)...": for this call's types.)
    if (QualType bound = body_lambda_local_type(&e->typer, decl); bound != 0) return bound;
    const DeclKind kind = e->s->p->decls.data[decl].kind;
    // A structured binding's object, declared as a variable of type "auto" is; each of its names
    // as a reference to what it names (a slot that holds that address).
    if (kind == DeclKind::Decomposition) return body_auto_type(&e->typer, decl);
    if (kind == DeclKind::Binding) {
        BindingOf b = {};
        if (!binding_of(&e->typer, decl, &b) || b.value.bit_width != 0) return 0;
        return type_reference(e->s, b.value.type, false);
    }
    QualType type = expr_decl_type(e->s, decl, e->typer.body_inst);
    if (type == 0 || is_unresolved(e->s, type)) {
        // "auto f = [...] { ... };": the lambda's closure type, which is known where it is written.
        const Decl& d = e->s->p->decls.data[decl];
        if (d.kind == DeclKind::Var && d.init != 0 && e->s->p->nodes.data[d.init].kind == NodeKind::Lambda) {
            Expr made = body_expr(&e->typer, d.init);
            if (made.type != 0) return made.type & ~kQualMask;
        }
        // "auto x = init;": what the initializer makes it.
        if (d.kind == DeclKind::Var) {
            QualType deduced = body_auto_type(&e->typer, decl);
            if (deduced != 0) return deduced;
        }
    }
    return type;
}

// The value of a constant expression, as a constant of the node's type.
Val constant_expr(Emit* e, u32 node, QualType type) {
    Value value = {};
    Why why = Why::None;
    if (!eval_node(e->s, node, e->typer.env, &value, &why)) return fail(e, "an expression that should be a constant and has no value here");
    return constant(e, type, value.bits);
}

Val rvalue(Emit* e, u32 node);
Val convert(Emit* e, Val v, QualType to, bool is_explicit);

// A vector from a list of its elements, "{a, b, c, d}": those, and zeros after them.
Val vector_from_list(Emit* e, QualType type, u32 list) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Scalar scalar = scalar_of(s, type);
    QualType element = canonical_type(s, type).a;
    Scalar lane = scalar_of(s, element);
    if (scalar.kind != kVector || (lane.kind != kInt && lane.kind != kFloat)) return fail(e, "a vector of this type");
    Val made = {};
    made.type = type & ~kQualMask;
    made.scalar = scalar;
    made.text = str_lit("zeroinitializer");
    u32 index = 0;
    for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next, ++index) {
        if (index >= scalar.lanes) return fail(e, "a vector with more initializers than elements");
        Val value = convert(e, rvalue(e, item), element & ~kQualMask, false);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Str next = temp_name(e);
        putf(e->out, "  %.*s = insertelement %s %.*s, %s %.*s, i32 %u\n", S(next), reg_type(scalar), S(made.text), reg_type(lane), S(value.text), index);
        made.text = next;
    }
    return made;
}

// A floating literal: the digits, without the separators and the suffix, as LLVM writes a
// double that must be exact, in hexadecimal.
// The number a floating literal token is, as LLVM writes one of `bits` bits: the sixteen
// hexadecimal digits of the double it is (of the float, widened). False if it is not read.
bool float_text(Sema* s, Arena* scratch, u32 tok, u32 bits, bool negative, Str* text_out) {
    Str text = pp_spelling(s->p->pp, scratch, tok_at(s, tok));
    char digits[128] = {};
    u32 count = 0;
    bool hex = text.len > 1 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X');
    bool exponent = false;  // (in hexadecimal, past the "p": "0x1p-24f" ends in a suffix)
    for (u64 i = 0; i < text.len && count + 1 < sizeof(digits); ++i) {
        char c = text.data[i];
        if (c == '\'') continue;
        if (hex && (c == 'p' || c == 'P')) exponent = true;
        bool suffix = c == 'l' || c == 'L' || ((c == 'f' || c == 'F') && (!hex || exponent));
        if (suffix) break;
        digits[count++] = c;
    }
    char* end = nullptr;
    double value = std::strtod(digits, &end);
    if (end == digits || *end != 0) return false;
    if (negative) value = -value;
    if (bits == 32) value = static_cast<double>(static_cast<float>(value));
    u64 pattern = 0;
    std::memcpy(&pattern, &value, sizeof(pattern));
    char* out = static_cast<char*>(arena_push(scratch, 24, 1));
    int n = std::snprintf(out, 24, "0x%016llX", static_cast<unsigned long long>(pattern));
    *text_out = Str{out, static_cast<u64>(n)};
    return true;
}

Val float_literal(Emit* e, u32 tok, QualType type) {
    Sema* s = e->s;
    Val v = {};
    v.type = type;
    v.scalar = scalar_of(s, type);
    if (v.scalar.kind != kFloat) return fail(e, "a floating literal of this type");
    if (!float_text(s, e->scratch, tok, v.scalar.bits, false, &v.text)) return fail(e, "a floating literal of this form");
    return v;
}

// One character of a string literal, as the units of the literal's kind: itself for a unit of
// 8 bits (the source is UTF-8 and so is the string), UTF-16 or UTF-32 for wider ones.
void push_units(Arena* to, u32 code, u32 unit, bool as_written) {
    auto push = [&](u32 value) {
        u8* at = static_cast<u8*>(arena_push(to, unit, 1));
        for (u32 i = 0; i < unit; ++i) at[i] = static_cast<u8>(value >> (8 * i));
    };
    if (as_written || (unit == 2 && code < 0x10000) || unit == 4) {
        push(code);
    } else if (unit == 2) {
        code -= 0x10000;
        push(0xD800 + (code >> 10));
        push(0xDC00 + (code & 0x3FF));
    } else if (code < 0x80) {
        push(code);
    } else if (code < 0x800) {
        push(0xC0 | (code >> 6));
        push(0x80 | (code & 0x3F));
    } else if (code < 0x10000) {
        push(0xE0 | (code >> 12));
        push(0x80 | ((code >> 6) & 0x3F));
        push(0x80 | (code & 0x3F));
    } else {
        push(0xF0 | (code >> 18));
        push(0x80 | ((code >> 12) & 0x3F));
        push(0x80 | ((code >> 6) & 0x3F));
        push(0x80 | (code & 0x3F));
    }
}

// A string literal: its characters, with the zero that ends them, are a constant of the
// module, and the expression is that array. The elements are of 8, 16 or 32 bits, as the
// literal's prefix says (semantic analysis gave the array its type by it).
// (`typed`: the array's type, for a literal with a suffix of the program's own, whose
// expression is not the array.)
Val string_chars(Emit* e, u32 node, Expr typed) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    if (typed.type == 0) return fail(e, "a string literal with no type");
    const Type array = canonical_type(s, typed.type);
    if (array.kind != TypeKind::Array || scalar_of(s, array.a).kind != kInt) return fail(e, "a string literal that is not an array of characters");
    u32 unit = scalar_of(s, array.a).bits / 8;
    if (unit != 1 && unit != 2 && unit != 4) return fail(e, "a string literal that is not an array of characters");
    u64 start = arena_pos(e->scratch);
    if (n.extra == n.tok + 1 && kw_at(s, n.tok) == Kw::func_name) {
        // "__func__", "__FUNCTION__", "L__FUNCTION__": the function's name, as semantic analysis spells it.
        u64 name_at = arena_pos(&s->scratch);
        Str name = body_function_name(&e->typer, node, &s->scratch);
        if (name.len == 0) return fail(e, "a function's name where it is not known");
        for (u64 i = 0; i < name.len; ++i) push_units(e->scratch, static_cast<u8>(name.data[i]), unit, true);
        arena_reset_to(&s->scratch, name_at);
    }
    for (u32 t = n.tok; t < n.extra && kw_at(s, n.tok) != Kw::func_name; ++t) {
        const PpToken& tok = tok_at(s, t);
        bool is_string = tok.kind == Tok::StringLiteral || tok.kind == Tok::WideStringLiteral || tok.kind == Tok::Utf8StringLiteral ||
                         tok.kind == Tok::Utf16StringLiteral || tok.kind == Tok::Utf32StringLiteral;
        if (!is_string) return fail(e, "a string literal of this kind");
        Temp temp = temp_begin(&s->scratch);
        Str text = pp_spelling(s->p->pp, &s->scratch, tok);
        // The prefix: u8, u, U or L, then R for a raw one.
        u64 prefix = 0;
        if (text.len > 2 && text.data[0] == 'u' && text.data[1] == '8') {
            prefix = 2;
        } else if (text.len > 1 && (text.data[0] == 'u' || text.data[0] == 'U' || text.data[0] == 'L')) {
            prefix = 1;
        }
        bool raw = text.len > prefix && text.data[prefix] == 'R';
        u64 begin = prefix + (raw ? 2 : 1);
        u64 end = text.len != 0 ? text.len - 1 : 0;
        // (Past a suffix of the program's own, "abc"_x.)
        while ((tok.flags & kTokHasUdSuffix) && end > begin && text.data[end] != '"') --end;
        bool ok = text.len >= begin + 1 && text.data[begin - 1] == '"' && text.data[end] == '"';
        if (ok && raw) {
            // R"delim( ... )delim"
            u64 open = begin;
            while (open < end && text.data[open] != '(') ++open;
            u64 delim = open - begin;
            ok = open < end && end >= open + 1 + delim + 1;
            begin = open + 1;
            end = ok ? end - delim - 1 : begin;
        }
        for (u64 at = begin; ok && at < end;) {
            u8 c = static_cast<u8>(text.data[at++]);
            if (c == '\\' && !raw) {
                if (at >= end) {
                    ok = false;
                    break;
                }
                char escape = text.data[at++];
                u32 value = 0;
                bool as_written = true;  // one unit of that value; a universal character name is a character
                switch (escape) {
                    case 'n': value = 10; break;
                    case 't': value = 9; break;
                    case 'r': value = 13; break;
                    case 'a': value = 7; break;
                    case 'b': value = 8; break;
                    case 'f': value = 12; break;
                    case 'v': value = 11; break;
                    case '\\': case '\'': case '"': case '?': value = static_cast<u8>(escape); break;
                    case 'x': case 'u': case 'U': {
                        u32 most = escape == 'x' ? 99u : escape == 'u' ? 4u : 8u;
                        u32 digits = 0;
                        for (; at < end && digits < most; ++at, ++digits) {
                            char h = text.data[at];
                            u32 digit = h >= '0' && h <= '9' ? static_cast<u32>(h - '0')
                                        : h >= 'a' && h <= 'f' ? static_cast<u32>(h - 'a' + 10)
                                        : h >= 'A' && h <= 'F' ? static_cast<u32>(h - 'A' + 10) : 99u;
                            if (digit == 99) break;
                            if (value > 0x0FFFFFFFu) ok = false;
                            value = value * 16 + digit;
                        }
                        if (digits == 0 || (escape != 'x' && (digits != most || value > 0x10FFFF || (value >= 0xD800 && value < 0xE000)))) ok = false;
                        as_written = escape == 'x';
                        break;
                    }
                    default:
                        if (escape >= '0' && escape <= '7') {
                            value = static_cast<u32>(escape - '0');
                            for (u32 k = 1; k < 3 && at < end && text.data[at] >= '0' && text.data[at] <= '7'; ++k) {
                                value = value * 8 + static_cast<u32>(text.data[at++] - '0');
                            }
                        } else {
                            ok = false;  // an escape not known here
                        }
                        break;
                }
                if (as_written && unit < 4 && value >= (1u << (8 * unit))) ok = false;
                if (ok) push_units(e->scratch, value, unit, as_written);
                continue;
            }
            if (unit == 1 || c < 0x80) {
                push_units(e->scratch, c, unit, true);
                continue;
            }
            // A character of the source, which is UTF-8, in a literal of wider units.
            u32 more = c >= 0xF0 ? 3u : c >= 0xE0 ? 2u : c >= 0xC0 ? 1u : 9u;
            u32 code = more == 3 ? c & 0x07u : more == 2 ? c & 0x0Fu : c & 0x1Fu;
            if (more == 9 || at + more > end) {
                ok = false;
                break;
            }
            for (u32 k = 0; k < more; ++k) {
                u8 next = static_cast<u8>(text.data[at++]);
                if ((next & 0xC0) != 0x80) ok = false;
                code = (code << 6) | (next & 0x3Fu);
            }
            if (code > 0x10FFFF) ok = false;
            if (ok) push_units(e->scratch, code, unit, false);
        }
        temp_end(temp);
        if (!ok) return fail(e, "a string literal with an escape not generated yet");
    }
    push_units(e->scratch, 0, unit, true);
    Str bytes = Str{reinterpret_cast<const char*>(e->scratch->base) + start, arena_pos(e->scratch) - start};
    // What was decoded here must be as long as semantic analysis says the array is.
    if (bytes.len != array.b * unit) return fail(e, "a string literal whose length is not its type's");
    // (A literal is one object wherever its value is used: "= COLOR_DARK_WHITE" points where
    // COLOR_DARK_WHITE does. __func__ is each function's own.)
    bool own = n.extra == n.tok + 1 && kw_at(s, n.tok) == Kw::func_name;
    u32* known = own ? nullptr : e->m->string_of_node.find_or_add(u64{node}, 0);
    u32 index = 0;
    if (known != nullptr && *known != 0) {
        index = *known - 1;
    } else {
        index = e->m->strings.push(bytes);
        e->m->string_units.push(static_cast<u8>(unit));
        if (known != nullptr) *known = index + 1;
    }
    char* name = static_cast<char*>(arena_push(e->scratch, 24, 1));
    int len = std::snprintf(name, 24, "@.str.%u", index);
    Val v = {};
    v.text = Str{name, static_cast<u64>(len)};
    v.type = typed.type;
    v.is_lvalue = true;
    return v;
}

// The object a constexpr variable named at `node` holds, of class type `type`, where constant
// evaluation made it: a private constant with its bytes. Empty (and no failure) if it did not.
Val constant_object(Emit* e, u32 node, QualType type) {
    Sema* s = e->s;
    Value known = {};
    Why why = Why::None;
    u64 size = 0;
    u32 align = 0;
    if (!eval_node(s, node, e->typer.env, &known, &why) || !(known.object & kValuePersist) || known.type == 0) return Val{};
    if ((canonical(s, known.type) & ~kQualMask) != (canonical(s, type) & ~kQualMask) || !sema_size_align(s, type, &size, &align, &why) || size == 0 || size > (1u << 20)) return Val{};
    u8* bytes = static_cast<u8*>(arena_push(e->scratch, size, 1));
    if (!constant_object_bytes(s, known, bytes, size)) return Val{};
    u32 index = e->m->strings.push(Str{reinterpret_cast<const char*>(bytes), size});
    e->m->string_units.push(static_cast<u8>(0x80 | (align > 64 ? 64 : align)));
    char* name = static_cast<char*>(arena_push(e->scratch, 24, 1));
    int len = std::snprintf(name, 24, "@.str.%u", index);
    Val v = {};
    v.text = Str{name, static_cast<u64>(len)};
    v.type = type;
    v.scalar = scalar_of(s, type);
    v.is_lvalue = true;
    return v;
}

Val string_literal(Emit* e, u32 node) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    bool suffixed = false;
    for (u32 t = n.tok; t < n.extra; ++t) suffixed = suffixed || (tok_at(s, t).flags & kTokHasUdSuffix) != 0;
    Expr typed = body_expr(&e->typer, node);
    if (!suffixed) return string_chars(e, node, typed);
    // "abc"_x: a call of the literal operator, with the characters and how many they are.
    u32 fn = 0;
    u32 inst = 0;
    Expr chars = {};
    chars.category = kLvalue;
    if (typed.type == 0 || !body_literal_operator(&e->typer, node, &fn, &inst, &chars.type)) return fail(e, "a string literal with a suffix whose operator is not chosen");
    Val array = string_chars(e, node, chars);
    if (e->why != nullptr) return Val{};
    const Type at = canonical_type(s, chars.type);
    Val operands[2] = {};
    operands[0].text = array.text;
    operands[0].type = type_pointer(s, at.a);
    operands[0].scalar = Scalar{kPointer, 64, false};
    operands[1] = constant(e, type_builtin(s, Builtin::ULongLong), at.b - 1);
    Str into = e->into;
    e->into = Str{};
    return call_given(e, node, fn, inst, typed.type, operands, 2, into);
}

// "typeid(T)": the TypeDescriptor of T, without its references and qualifiers, which is the
// type_info object that describes it.
Val typeid_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a __uuidof or typeid with no type");
    u32 operand = s->p->nodes.data[node].first;
    const Node tn = operand != 0 ? s->p->nodes.data[operand] : Node{};
    if (tn.kind != NodeKind::Type) return fail(e, "a typeid of an expression");
    QualType of = read_type_id(s, tn.tok, tn.extra, e->typer.env);
    if (of == 0 || is_unresolved(s, of)) return fail(e, "a typeid of a type not known here");
    const Type c = canonical_type(s, of);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) of = c.a;
    Str td = type_descriptor(e, canonical(s, of) & ~kQualMask);
    if (e->why != nullptr) return Val{};
    char* text = static_cast<char*>(arena_push(e->scratch, td.len + 4, 1));
    int text_len = std::snprintf(text, td.len + 4, "@\"%.*s\"", S(td));
    Val v = {};
    v.text = Str{text, static_cast<u64>(text_len)};
    v.type = typed.type;
    v.is_lvalue = true;
    return v;
}

// "__uuidof(T)": the GUID T's class is declared with, as clang-cl has it: a constant of the
// module's own, one for the program, "_GUID_" and its digits in lower case.
Val uuid_expr(Emit* e, u32 node) {
    Module* m = e->m;
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a __uuidof or typeid with no type");
    u8 g[16] = {};
    if (!body_uuidof(&e->typer, node, g)) return fail(e, "a __uuidof of a class with no uuid declared");
    char* name = static_cast<char*>(arena_push(e->scratch, 48, 1));
    int len = std::snprintf(name, 48, "_GUID_%02x%02x%02x%02x_%02x%02x_%02x%02x_%02x%02x_%02x%02x%02x%02x%02x%02x", g[0], g[1], g[2], g[3], g[4], g[5], g[6], g[7], g[8],
                            g[9], g[10], g[11], g[12], g[13], g[14], g[15]);
    Str guid = Str{name, static_cast<u64>(len)};
    u32 index = note_used(m, guid, 0, 0, false);
    if (!m->used.data[index].defined) {
        m->used.data[index].defined = true;
        u32 data1 = (u32{g[0]} << 24) | (u32{g[1]} << 16) | (u32{g[2]} << 8) | g[3];
        u32 data2 = (u32{g[4]} << 8) | g[5];
        u32 data3 = (u32{g[6]} << 8) | g[7];
        u64 at = arena_pos(m->scratch);
        putf(m->scratch, "$%.*s = comdat any\n\n@%.*s = linkonce_odr dso_local constant { i32, i16, i16, [8 x i8] } { i32 %d, i16 %d, i16 %d, [8 x i8] c\"", S(guid), S(guid),
             static_cast<int>(data1), static_cast<int>(static_cast<i16>(data2)), static_cast<int>(static_cast<i16>(data3)));
        for (u32 i = 8; i < 16; ++i) putf(m->scratch, "\\%02X", g[i]);
        put(m->scratch, str_lit("\" }, comdat\n\n"));
        m->static_definitions.push(Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at});
    }
    char* text = static_cast<char*>(arena_push(e->scratch, 48, 1));
    int text_len = std::snprintf(text, 48, "@%.*s", S(guid));
    Val v = {};
    v.text = Str{text, static_cast<u64>(text_len)};
    v.type = typed.type;
    v.is_lvalue = true;
    return v;
}

// Notes that the module uses `name`, and returns its place in Module::used.
u32 note_used(Module* m, Str name, u32 decl, u32 inst, bool is_function) {
    u32* at = m->used_index.find_or_add(hash_str(name), 0);
    if (*at != 0 && str_eq(m->used.data[*at - 1].name, name)) return *at - 1;
    if (*at != 0) {
        // Another name with the same hash has the place: this one is looked for in the list.
        for (u32 i = 0; i < m->used.count; ++i) {
            if (str_eq(m->used.data[i].name, name)) return i;
        }
        Used other = {};
        other.name = push_str(m->scratch, name);
        other.decl = decl;
        other.inst = inst;
        other.is_function = is_function;
        return m->used.push(other);
    }
    Used used = {};
    used.name = push_str(m->scratch, name);
    used.decl = decl;
    used.inst = inst;
    used.is_function = is_function;
    u32 index = m->used.push(used);
    *m->used_index.find_or_add(hash_str(name), 0) = index + 1;
    return index;
}

// Whether `name` is among the names the module uses.
bool is_used(Module* m, Str name) {
    const u32* at = m->used_index.find(hash_str(name));
    if (at == nullptr || *at == 0) return false;
    if (str_eq(m->used.data[*at - 1].name, name)) return true;
    for (u32 i = 0; i < m->used.count; ++i) {
        if (str_eq(m->used.data[i].name, name)) return true;
    }
    return false;
}

// The mangled name of a function or a variable, on `scratch`. Empty if it has none yet.
Str mangled(Emit* e, u32 decl, u32 inst) {
    u64 start = arena_pos(e->scratch);
    if (!sema_mangle(e->s, decl, inst, e->scratch)) return Str{};
    return Str{reinterpret_cast<const char*>(e->scratch->base) + start, arena_pos(e->scratch) - start};
}

// The scope function `fn` is a member of: a function template's function is where its
// template is.
const Scope& home_scope(const Parser* p, u32 fn) {
    const Decl& d = p->decls.data[fn];
    u32 placed = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : fn;
    return p->scopes.data[p->decls.data[placed].scope];
}

// The instance of the class a function in `inst` is a member of: `inst` itself, or for a
// function template's own instance the one around it.
u32 class_instance(Sema* s, u32 inst) {
    if (inst == 0) return 0;
    const Inst& in = s->insts.data[inst];
    return in.tmpl != 0 && s->p->decls.data[in.tmpl].kind == DeclKind::FunctionTemplate ? in.parent : inst;
}

bool has_specifier(Sema* s, u32 decl, Kw kw) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Less) {
            // (A specifier may follow the type: "TDesc<N, Ts...> static const D(...)". What is
            // between the angle brackets is the type's.)
            u32 after = skip_template_args(s, tok);
            if (after == 0 || after > sx->spec_end) return false;
            tok = after - 1;
            continue;
        }
        if (kind == Tok::LParen) {
            // What is in parentheses is an attribute's or a decltype's, not a specifier:
            // "__attribute__((...)) static inline void f()".
            u32 depth = 0;
            for (; tok < sx->spec_end; ++tok) {
                Tok inner = tok_at(s, tok).kind;
                if (inner == Tok::LParen) ++depth;
                if (inner == Tok::RParen && --depth == 0) break;
            }
            continue;
        }
        if (kw_at(s, tok) == kw) return true;
    }
    return false;
}

const char* linkage_of(Sema* s, u32 decl, u32 inst, bool is_function, bool* comdat);

// Whether `decl` is a static member of a class template declared "static inline" in the class
// with an initializer that is zero (0 or nullptr), of a number or a pointer: `inst` is the
// instance of the class it is named in.
bool inline_member_value(Sema* s, u32 decl, u32 inst, u64* bits) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    *bits = 0;
    if (d.kind != DeclKind::Var || d.init == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return false;
    if (!has_specifier(s, decl, Kw::inline_) && !has_specifier(s, decl, Kw::constexpr_)) return false;
    QualType type = decl_type(s, decl, inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    Scalar sc = scalar_of(s, type);
    if (sc.kind != kInt && sc.kind != kPointer && sc.kind != kBool && sc.kind != kFloat) return false;
    u32 init = d.init;
    // ("{}" is zero; "{x}" is x.)
    const Node& in = p->nodes.data[init];
    if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
        if (in.first == 0) return in.kind == NodeKind::InitList;
        if (p->nodes.data[in.first].next != 0) return false;
        init = in.first;
    }
    if (p->nodes.data[init].kind == NodeKind::Nullptr) return true;
    if (sc.kind == kFloat) {
        // A floating one from a literal, "= 1e-08", "= -0.5f": the double the literal is (rounded
        // to a float's precision for a float), as bits.
        // (Or from a call of a function that returns one, "= TNumericLimits<double>::Max()".)
        bool negative = false;
        for (u32 steps = 0; steps < 16; ++steps) {
            const Node& at = p->nodes.data[init];
            bool minus = at.kind == NodeKind::Unary && static_cast<Tok>(at.op) == Tok::Minus;
            if ((at.kind == NodeKind::Paren || minus) && at.first != 0) {
                negative = negative != minus;
                init = at.first;
                continue;
            }
            if (at.kind != NodeKind::Call || at.first == 0 || p->nodes.data[at.first].next != 0) break;
            // The function: of the class its name is qualified with, "TNumericLimits<double>::",
            // as that class is in this instance (the parser's may be another specialization's).
            const Node& callee = p->nodes.data[at.first];
            if (callee.kind != NodeKind::Name || callee.extra == 0 || callee.tok < callee.extra + 2 || !tok_is(s, callee.tok - 1, Tok::ColonColon)) break;
            QualType qualifier = 0;
            bool is_namespace = false;
            Why why = Why::None;
            if (!read_qualifier(s, callee.extra, callee.tok - 1, Env{inst, decl}, &qualifier, &is_namespace, &why) || is_namespace || qualifier == 0 ||
                is_unresolved(s, qualifier) || canonical_type(s, qualifier).kind != TypeKind::Record) {
                break;
            }
            const Type qc = canonical_type(s, qualifier);
            const PpToken& name = tok_at(s, callee.tok);
            u32 fn = 0;
            u32 fn_inst = 0;
            if (name.kind != Tok::Identifier || lookup_in_class(s, qc.a, qc.d, name.ident, &fn, &fn_inst, &why, 0) != Found::Yes) break;
            if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) break;
            u32 body = p->decls.data[definition_of(s, fn, fn_inst)].init;
            if (body == 0 || p->nodes.data[body].kind != NodeKind::Body) break;
            // Its body, "{ return x; }".
            u32 statement = p->nodes.data[body].first;
            if (statement != 0 && p->nodes.data[statement].kind == NodeKind::Compound) statement = p->nodes.data[statement].first;
            if (statement == 0 || p->nodes.data[statement].next != 0 || p->nodes.data[statement].kind != NodeKind::Return || p->nodes.data[statement].first == 0) break;
            init = p->nodes.data[statement].first;
        }
        const Node& literal = p->nodes.data[init];
        const PpToken& number = tok_at(s, literal.tok);
        if (literal.kind != NodeKind::Number || number.kind != Tok::Number || (number.flags & kTokHasUdSuffix)) return false;
        Str text = {};
        if (!float_text(s, &s->scratch, literal.tok, sc.bits, negative, &text)) return false;
        *bits = std::strtoull(text.data + 2, nullptr, 16);
        return true;
    }
    Value value = {};
    Why why = Why::None;
    if (!eval_node(s, init, Env{inst, decl}, &value, &why) || (sc.kind == kPointer && value.bits != 0)) return false;
    *bits = sc.kind == kBool ? (value.bits != 0 ? 1 : 0) : sc.bits == 64 || sc.kind == kPointer ? value.bits : value.bits & ((1ull << sc.bits) - 1);
    return true;
}

bool inline_number_member(Sema* s, u32 decl, u32 inst) {
    u64 bits = 0;
    return inline_member_value(s, decl, inst, &bits);
}

// Whether an object of class `type` in static storage needs nothing done to make it or end it:
// its bytes are zero, which is what it starts as. Its class and its members' and bases'
// classes declare no constructor, give no member an initializer, have no table of virtual
// functions, and nothing is done to end it.
bool zero_object(Sema* s, QualType type, u32 depth) {
    const Parser* p = s->p;
    if (depth > kMaxObjectNesting) return false;
    QualType q = canonical(s, type) & ~kQualMask;
    Type c = canonical_type(s, q);
    while (c.kind == TypeKind::Array && !(c.flags & kTypeIncomplete)) {
        q = canonical(s, c.a) & ~kQualMask;
        c = canonical_type(s, q);
    }
    if (c.kind != TypeKind::Record) {
        Scalar sc = scalar_of(s, q);
        return sc.kind != kNone && sc.kind != kVoid && !is_reference(s, q);
    }
    const RecordLayout* layout = plain_layout(s, q);
    if (layout == nullptr || (layout->flags & (kLayoutPolymorphic | kLayoutVbptr)) || layout->vbase_count != 0 || needs_destruction(s, q, 0)) return false;
    u32 scope = p->decls.data[layout->decl].own_scope;
    if (scope == 0 || p->names.find((u64{scope} << 32) | kNameConstructor) != nullptr) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        const Decl& fd = p->decls.data[field];
        if (fd.kind == DeclKind::Class) return false;  // (an unnamed struct or union: not looked into)
        if (fd.init != 0) return false;
        QualType ft = decl_type(s, field, layout->inst);
        if (ft == 0 || is_unresolved(s, ft) || !zero_object(s, ft, depth + 1)) return false;
    }
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
        if (bl == nullptr || !zero_object(s, layout_type(s, bl), depth + 1)) return false;
    }
    return true;
}

// For a reference of a namespace defined here as another variable of a namespace, "T& r = x;"
// with x an object of plain bytes that starts as zero: x. 0 for any other.
u32 reference_target(Sema* s, u32 ref) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[ref];
    u32 definition = d.init != 0 ? ref : 0;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64 && definition == 0; x = p->decls.data[x].prev_named, ++steps) {
        if (p->decls.data[x].kind == DeclKind::Var && p->decls.data[x].scope == d.scope && p->decls.data[x].init != 0) definition = x;
    }
    if (definition == 0) return 0;
    u32 init = p->decls.data[definition].init;
    while (p->nodes.data[init].kind == NodeKind::Paren && p->nodes.data[init].first != 0) init = p->nodes.data[init].first;
    const Node& n = p->nodes.data[init];
    u32 target = n.kind == NodeKind::Name ? n.ref : 0;
    if (target == 0) return 0;
    const Decl& td = p->decls.data[target];
    if (td.kind != DeclKind::Var || (td.flags & (kDeclLocal | kDeclTemplated)) || p->scopes.data[td.scope].kind != ScopeKind::Namespace) return 0;
    if (has_specifier(s, target, Kw::extern_) || is_reference(s, decl_type(s, target, 0))) return 0;
    QualType type = decl_type(s, target, 0);
    // (An object of the module, made as zero or when the program starts: its address is known.)
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return 0;
    return target;
}

// Whether `decl` is declared "__declspec(dllimport)": what it names is in another module's DLL.
bool is_imported(Sema* s, u32 decl) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        const PpToken& word = tok_at(s, tok);
        if (word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), str_lit("dllimport"))) return true;
    }
    return false;
}

// A static local variable: one object for the program, in the module and not in the function's
// frame. Its name in the module ("@...", quoted), with its definition noted the first time; an
// empty name, with the function failed, if it is not one generated yet. In a function other
// object files may define too (an inline one, a template's instance) it has the name clang
// gives it, so that the program keeps one; that is known for one in the function's outermost
// block. Only a variable whose first value is known while compiling: a number or a pointer
// with a constant initializer or none, or an object of plain bytes with none.
void use_intrinsic(Emit* e, const char* declaration);

// A thread_local variable's address for this thread: LLVM's intrinsic gives it, each time.
Str thread_address(Emit* e, Str name) {
    use_intrinsic(e, "nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)");
    ensure_block(e);
    Str made = temp_name(e);
    putf(e->out, "  %.*s = call ptr @llvm.threadlocal.address.p0(ptr %.*s)\n", S(made), S(name));
    return made;
}

i32 lambda_info(Emit* e, u32 lambda);
bool emit_lambda(Emit* e, u32 index, const char** why);

Str static_local(Emit* e, u32 decl, Str* guard = nullptr, u32* bit = nullptr) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Module* m = e->m;
    const Decl& d = p->decls.data[decl];
    u64 key = (u64{e->inst} << 32) | decl;
    // (A thread_local one is one object for each thread, whose first value is a constant.)
    bool per_thread = has_specifier(s, decl, Kw::thread_local_);
    for (u32 i = 0; i < m->static_keys.count; ++i) {
        if (m->static_keys.data[i] != key) continue;
        if (guard != nullptr) *guard = m->static_guards.data[i];
        if (bit != nullptr) *bit = m->static_bits.data[i];
        return per_thread ? thread_address(e, m->static_names.data[i]) : m->static_names.data[i];
    }
    if (has_specifier(s, decl, Kw::extern_)) {
        // "extern T x;" in a function: the variable of that name of the namespace around it,
        // declared there too.
        for (u32 scope = p->scopes.data[d.scope].parent, steps = 0; scope != 0 && steps < 64; scope = p->scopes.data[scope].parent, ++steps) {
            if (p->scopes.data[scope].kind != ScopeKind::Namespace) continue;
            const u32* latest = p->names.find((u64{scope} << 32) | d.name);
            for (u32 x = latest != nullptr ? *latest : 0, count = 0; x != 0 && count < 64; x = p->decls.data[x].prev_named, ++count) {
                if (p->decls.data[x].kind != DeclKind::Var || p->decls.data[x].scope != scope) continue;
                Str name = mangled(e, x, 0);
                if (name.len == 0) break;
                note_used(m, name, x, 0, false);
                char* text = static_cast<char*>(arena_push(e->scratch, name.len + 3, 1));
                text[0] = '@';
                text[1] = '"';
                std::memcpy(text + 2, name.data, name.len);
                text[name.len + 2] = '"';
                return Str{text, name.len + 3};
            }
        }
        // Declared nowhere else: this declaration is that variable's, named as the namespace's.
        Str name = mangled(e, decl, 0);
        if (name.len == 0) {
            fail(e, "a local variable that is extern, of a variable declared nowhere else");
            return Str{};
        }
        note_used(m, name, decl, 0, false);
        char* text = static_cast<char*>(arena_push(e->scratch, name.len + 3, 1));
        text[0] = '@';
        text[1] = '"';
        std::memcpy(text + 2, name.data, name.len);
        text[name.len + 2] = '"';
        return Str{text, name.len + 3};
    }
    QualType type = declared_type(e, decl);
    if (type == 0 || is_unresolved(s, type)) {
        fail(e, "a static local variable of this type");
        return Str{};
    }
    // A reference is the address of what it refers to, found the first time through.
    bool reference = is_reference(s, type);
    if (reference) type = type_pointer(s, canonical_type(s, type).a);
    Scalar sc = scalar_of(s, type);
    const Type c = canonical_type(s, type);
    u64 mark = arena_pos(e->scratch);
    char* value = static_cast<char*>(arena_push(e->scratch, 32, 1));
    std::snprintf(value, 32, "zeroinitializer");
    u32 align = 1;
    u64 size = 0;
    Why why = Why::None;
    bool ok = sema_size_align(s, type, &size, &align, &why);
    if (reference) {
        ok = false;
    } else if (c.kind == TypeKind::Closure) {
        // A lambda's closure that captures nothing, "static auto Pred = [](...) {...};": a byte
        // with nothing in it, so nothing to make the first time through.
        u32 bytes = 0;
        u32 closure_align = 1;
        if (!closure_size(e, type, &bytes, &closure_align)) return Str{};
        i32 index = c.d == e->typer.body_inst ? lambda_info(e, c.a) : -1;
        if (e->why != nullptr) return Str{};
        if (index < 0 || e->m->lambdas.data[index].capture_count != 0 || e->m->lambdas.data[index].this_offset != kNoThis || bytes > 1) {
            fail(e, "a static local variable made the first time through, of this type");
            return Str{};
        }
        // (Its function is generated now, as where the lambda is made it would be.)
        if (!e->m->lambdas.data[index].emitted && !e->m->lambdas.data[index].generic) {
            e->m->lambdas.data[index].emitted = true;
            const char* lambda_why = nullptr;
            if (!emit_lambda(e, static_cast<u32>(index), &lambda_why)) {
                fail(e, lambda_why != nullptr ? lambda_why : "a lambda");
                return Str{};
            }
        }
        size = bytes;
        align = closure_align;
        ok = true;
    } else if (ok && (sc.kind == kInt || sc.kind == kBool || sc.kind == kPointer)) {
        if (d.init != 0) {
            u32 init = d.init;
            const Node& in = p->nodes.data[init];
            if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) init = in.first == in.last ? in.first : 0;
            Value v = {};
            ok = init == 0 ? in.first == 0 : p->nodes.data[init].kind == NodeKind::Nullptr || eval_node(s, init, e->typer.env, &v, &why);
            if (ok && sc.kind == kPointer) {
                ok = v.bits == 0;
                std::snprintf(value, 32, "null");
            } else if (ok) {
                u64 bits = sc.bits == 64 ? v.bits : v.bits & ((1ull << sc.bits) - 1);
                std::snprintf(value, 32, "%llu", static_cast<unsigned long long>(sc.kind == kBool ? (v.bits != 0 ? 1 : 0) : bits));
            }
        } else if (sc.kind == kPointer) {
            std::snprintf(value, 32, "null");
        } else {
            std::snprintf(value, 32, "0");
        }
    } else if (ok && (c.kind == TypeKind::Record || c.kind == TypeKind::Array)) {
        // An object or an array with nothing to make it from: zeros.
        bool empty = d.init == 0 || ((p->nodes.data[d.init].kind == NodeKind::InitList || p->nodes.data[d.init].kind == NodeKind::ParenInit) && p->nodes.data[d.init].first == 0);
        ok = empty && bytes_type(s, type, 0) && !needs_destruction(s, type, 0) && (c.kind == TypeKind::Array || plain_layout(s, type) != nullptr);
        if (ok && c.kind == TypeKind::Record) {
            // (No constructor of its own to run, and no member with an initializer.)
            const RecordLayout* layout = plain_layout(s, type);
            ok = !(layout->flags & (kLayoutUserCtorDtor | kLayoutPolymorphic));
            for (u32 child = ok ? p->decls.data[layout->decl].first_child : 0; child != 0 && ok; child = p->decls.data[child].next) {
                if (p->decls.data[child].kind == DeclKind::Field && p->decls.data[child].init != 0) ok = false;
            }
        }
    } else {
        ok = false;
    }
    bool guarded = false;
    if (!ok && per_thread && e->thread_bits >= 32) {
        fail(e, "a thread_local local variable made the first time through, of this type");
        return Str{};
    }
    if (!ok) {
        // Not a value known while compiling: zeros, and made the first time the declaration is
        // come to (declare_local), behind a guard.
        bool number = sc.kind == kInt || sc.kind == kBool || sc.kind == kPointer || sc.kind == kFloat || sc.kind == kVector;
        // (An array of plain elements too: filled from its list as a local one is.)
        bool plain_array = c.kind == TypeKind::Array && !(c.flags & kTypeIncomplete) && bytes_type(s, type, 0) && !needs_destruction(s, type, 0);
        // (Or of objects: their constructors run as a local array's do, and those that need
        // ending are ended when the program is.)
        if (c.kind == TypeKind::Array && !(c.flags & kTypeIncomplete)) {
            QualType element = type;
            while (canonical_type(s, element).kind == TypeKind::Array) element = canonical_type(s, element).a;
            if (canonical_type(s, element).kind == TypeKind::Record && plain_layout(s, element) != nullptr) plain_array = true;
        }
        if (!sema_size_align(s, type, &size, &align, &why) || size == 0 || !(number || plain_array || (c.kind == TypeKind::Record && plain_layout(s, type) != nullptr))) {
            fail(e, "a static local variable made the first time through, of this type");
            return Str{};
        }
        guarded = true;
        Str zero = sc.kind == kBool ? str_lit("0") : zero_text(s, type, sc);  // (a bool in memory is an i8)
        std::snprintf(value, 32, "%.*s", S(zero));
    }
    // Its name, and how other object files see it.
    bool comdat = false;
    const char* function_linkage = linkage_of(s, e->fn, e->inst, true, &comdat);
    // linkonce_odr: the function may be in other object files. (A lambda's function is this
    // module's own, and so is its static variable: one for each object file, where the
    // language has one for the program. Unreal's ensure keeps "have I reported this" there.)
    bool shared = (function_linkage[0] == 'l' || function_linkage[0] == 'w') && e->typer.lambda_count == 0;
    u64 name_at = arena_pos(e->scratch);
    put(e->scratch, str_lit("@\""));
    if (shared) {
        if (!sema_mangle_static_local(s, decl, e->fn, e->inst, declared_type(e, decl), e->scratch)) {
            fail(e, "a static local variable of an inline function with no mangled name yet");
            return Str{};
        }
    } else {
        putf(e->scratch, "static.%u.%u", decl, e->inst);
    }
    put(e->scratch, str_lit("\""));
    Str name = Str{reinterpret_cast<const char*>(e->scratch->base) + name_at, arena_pos(e->scratch) - name_at};
    Str guard_name = {};
    u32 guard_bit = 0;
    bool new_thread_guard = false;
    if (guarded && per_thread) {
        // A thread_local one: a bit of the function's thread_local word, one for each such
        // variable in the order they are made ("??__J?1??g@@YAHXZ@51", shared with the
        // function's, or the module's own).
        if (e->thread_guard.len == 0) {
            u64 last = name.len;
            for (u64 i = 0; i + 1 < name.len; ++i) {
                if (name.data[i] == '@' && name.data[i + 1] == '4') last = i;
            }
            u64 first = 3;  // past '@', '"' and '?'
            while (first < name.len && name.data[first] != '@') ++first;
            u64 guard_at = arena_pos(e->scratch);
            if (shared && first + 1 < last && last < name.len) {
                putf(e->scratch, "@\"??__J%.*s@51\"", static_cast<int>(last - first - 1), name.data + first + 1);
            } else {
                putf(e->scratch, "@\"static.%u.%u.thread\"", decl, e->inst);
            }
            e->thread_guard = Str{reinterpret_cast<const char*>(e->scratch->base) + guard_at, arena_pos(e->scratch) - guard_at};
            new_thread_guard = true;
        }
        guard_name = e->thread_guard;
        guard_bit = 1u << e->thread_bits;
        ++e->thread_bits;
    } else if (guarded) {
        // The guard: 0 until the variable is made. Shared with the variable, where that is:
        // named after it ("?$TSS<n>@", what the variable is in, "@4HA"), and kept with it.
        u64 last = name.len;
        for (u64 i = 0; i + 1 < name.len; ++i) {
            if (name.data[i] == '@' && name.data[i + 1] == '4') last = i;
        }
        u64 first = 3;  // past '@', '"' and '?'
        while (first < name.len && name.data[first] != '@') ++first;
        // (A variable named as its function is, "static FName Gutter" in Gutter(), names the
        // function by a back-reference, "?Gutter@?1??0T@@..."; the guard's name has no such
        // name before it, so the function's name is written whole.)
        u64 function_at = 0;
        for (u64 i = first; function_at == 0 && i + 2 < last; ++i) {
            if (name.data[i] == '?' && name.data[i + 1] == '?') function_at = i + 1;
        }
        Str whole = function_at != 0 && name.data[function_at + 1] >= '0' && name.data[function_at + 1] <= '9' ? mangled(e, e->fn, e->inst) : Str{};
        u64 guard_at = arena_pos(e->scratch);
        if (shared && whole.len != 0 && first < function_at && last < name.len) {
            putf(e->scratch, "@\"?$TSS%u%.*s%.*s@4HA\"", e->guards, static_cast<int>(function_at - first), name.data + first, S(whole));
        } else if (shared && first < last && last < name.len) {
            putf(e->scratch, "@\"?$TSS%u%.*s@4HA\"", e->guards, static_cast<int>(last - first), name.data + first);
        } else {
            putf(e->scratch, "@\"static.%u.%u.guard\"", decl, e->inst);
        }
        guard_name = Str{reinterpret_cast<const char*>(e->scratch->base) + guard_at, arena_pos(e->scratch) - guard_at};
        ++e->guards;
    }
    u64 text_at = arena_pos(e->scratch);
    if (shared) putf(e->scratch, "$%.*s = comdat any\n\n", static_cast<int>(name.len - 1), name.data + 1);
    // (One in an exported function is exported with it, as MSVC does: the program has one.)
    bool exported = shared && std::strstr(function_linkage, "dllexport") != nullptr;
    putf(e->scratch, "%.*s = %s %sglobal ", S(name), exported ? "weak_odr dso_local dllexport" : shared ? "linkonce_odr dso_local" : "internal", per_thread ? "thread_local " : "");
    if (sc.kind != kNone && sc.kind != kVoid) {
        putf(e->scratch, "%s %s", mem_type(sc), value);
    } else {
        putf(e->scratch, "[%llu x i8] zeroinitializer", static_cast<unsigned long long>(size));
    }
    putf(e->scratch, "%s, align %u\n\n", shared ? ", comdat" : "", align);
    if (new_thread_guard) {
        putf(e->scratch, "%.*s = %s thread_local global i32 0%s, align 4\n\n", S(guard_name), shared ? "linkonce_odr" : "internal", shared ? ", comdat" : "");
        if (shared) putf(e->scratch, "$%.*s = comdat any\n\n", static_cast<int>(guard_name.len - 1), guard_name.data + 1);
    } else if (guarded && !per_thread) {
        // (Its own comdat, as clang gives it: a second name in the variable's would be defined
        // by every object file as far as the linker is concerned.)
        if (shared) putf(e->scratch, "$%.*s = comdat any\n\n", static_cast<int>(guard_name.len - 1), guard_name.data + 1);
        putf(e->scratch, "%.*s = %s global i32 0", S(guard_name), shared ? "linkonce_odr dso_local" : "internal");
        if (shared) put(e->scratch, str_lit(", comdat"));
        put(e->scratch, str_lit(", align 4\n\n"));
        m->uses_guards = true;
    }
    Str text = Str{reinterpret_cast<const char*>(e->scratch->base) + text_at, arena_pos(e->scratch) - text_at};
    (void)mark;
    m->static_keys.push(key);
    m->static_names.push(name);
    m->static_definitions.push(text);
    m->static_guards.push(guard_name);
    m->static_bits.push(guard_bit);
    if (guard != nullptr) *guard = guard_name;
    if (bit != nullptr) *bit = guard_bit;
    return per_thread ? thread_address(e, name) : name;
}

// The address of function `decl` of instance `fn_inst`, whose type is `fn_type`, as a value.
Val function_address(Emit* e, u32 decl, u32 fn_inst, QualType fn_type) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Str name = mangled(e, decl, fn_inst);
    if (name.len == 0) return fail(e, "a function with no mangled name yet, named as a value");
    note_used(e->m, name, decl, fn_inst, true);
    {
        // A function only this module can define is generated if it is used: now it is.
        u32 definition = definition_of(s, decl, fn_inst);
        const Decl& dd = p->decls.data[definition];
        bool comdat = false;
        bool has_body = dd.init != 0 && p->nodes.data[dd.init].kind == NodeKind::Body;
        if (has_body && on_demand(s, definition, fn_inst, &comdat)) {
            bool added = false;
            e->m->is_wanted.find_or_add((u64{fn_inst} << 32) | definition, 1, &added);
            if (added) e->m->wanted.push(Entity{definition, fn_inst});
        }
    }
    char* text = static_cast<char*>(arena_push(e->scratch, name.len + 3, 1));
    text[0] = '@';
    text[1] = '"';
    std::memcpy(text + 2, name.data, name.len);
    text[name.len + 2] = '"';
    Val made = {};
    made.text = Str{text, name.len + 3};
    made.type = type_pointer(s, fn_type);
    made.scalar = Scalar{kPointer, 64, false};
    return made;
}

void emit_global_made(Module* m, u32 var, QualType type, u32 inst);
Str address_constant(Module* m, u32 node, QualType pointer);

// A variable template's specialization that is an object made when the program starts, by a
// function its comdat keeps ("??__E" and its name): defined now, its text kept with the static
// definitions, as the function that names it is being generated. False if it cannot be made.
bool made_at_start(Module* m, u32 pattern, u32 var_inst, QualType type) {
    Sema* s = m->s;
    for (u32 i = 0; i < m->failed_globals.count; ++i) {
        if (m->failed_globals.data[i] == pattern) return false;
    }
    u64 name_at = arena_pos(m->scratch);
    if (!sema_mangle(s, pattern, var_inst, m->scratch)) return false;
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    if (name.len == 0) return false;
    u32 index = note_used(m, name, pattern, var_inst, false);
    if (m->used.data[index].defined) return true;
    // (Inside a pack's expansion the generator's substitutions would be lost: not made there.)
    if (s->pack_subs.count != 0) return false;
    u64 at = arena_pos(m->out);
    u32 failed = m->failed_globals.count;
    emit_global_made(m, pattern, type, var_inst);
    if (m->failed_globals.count != failed) {
        arena_reset_to(m->out, at);
        return false;
    }
    u64 len = arena_pos(m->out) - at;
    char* text = static_cast<char*>(arena_push(m->scratch, len, 1));
    std::memcpy(text, m->out->base + at, len);
    arena_reset_to(m->out, at);
    m->static_definitions.push(Str{text, len});
    return true;
}

bool made_at_start(Emit* e, u32 pattern, u32 var_inst, QualType type) { return made_at_start(e->m, pattern, var_inst, type); }

// The value of the expression at `node` where one of `target` is wanted: as rvalue, but the
// name of several functions, which has no type of its own, is the one of them `target` points
// to ("int (*p)(int) = f;").
Val member_function_value(Emit* e, u32 decl, u32 inst, QualType type);

Val rvalue_for(Emit* e, u32 node, QualType target) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 decl = 0;
    u32 inst = 0;
    if (p->nodes.data[node].kind == NodeKind::InitList && target != 0 && !is_unresolved(s, target)) {
        // "f({})" or "f({x})" for a number or a pointer: zero, or x.
        const Node& list = p->nodes.data[node];
        Scalar scalar = scalar_of(s, target);
        if (scalar.kind == kNone || scalar.kind == kVoid || list.first != list.last) return fail(e, "a list of initializers");
        if (list.first != 0) return rvalue_for(e, list.first, target);
        Val zero = {};
        zero.type = target;
        zero.scalar = scalar;
        zero.text = zero_text(s, target, scalar);
        return zero;
    }
    Expr typed = e->why == nullptr ? body_expr(&e->typer, node) : Expr{};
    if (typed.type != 0 && canonical_type(s, typed.type).kind == TypeKind::Closure && target != 0 && !is_unresolved(s, target) &&
        canonical_type(s, target).kind == TypeKind::Pointer) {
        // A lambda that captures nothing, where a pointer to a function is wanted.
        return closure_pointer(e, node, target);
    }
    if (typed.type != 0 && canonical_type(s, typed.type).kind == TypeKind::Record && target != 0 && !is_unresolved(s, target) &&
        canonical_type(s, target).kind != TypeKind::Record) {
        // An object where a number or a pointer is wanted: its conversion function to exactly
        // that type, when it has one beside others ("operator bool()" and "operator T*()").
        // (Or a base's, "TRDGBufferAccess<A>" taking FRDGBufferAccess's: the first class along
        // the first bases that declares one.)
        QualType holder = canonical(s, typed.type) & ~kQualMask;
        u32 converter_inst = 0;
        u32 converter = 0;
        for (u32 depth = 0; depth < 8 && holder != 0; ++depth) {
            converter = class_conversion_to(s, holder, target, &converter_inst, false);
            if (converter != 0) break;
            const RecordLayout* hl = plain_layout(s, holder);
            QualType next = 0;
            if (hl != nullptr && hl->base_count == 1) {
                const BasePlace base = s->bases.data[hl->first_base];
                Why base_why = Why::None;
                const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
                next = bl != nullptr ? layout_type(s, bl) : 0;
            }
            holder = next;
        }
        QualType made = converter != 0 ? conversion_target(s, converter, converter_inst) : 0;
        if (made != 0 && !is_reference(s, made)) {
            Val object = expr(e, node);
            if (e->why != nullptr) return Val{};
            if (object.is_lvalue && object.scalar.kind == kNone) {
                object.text = reference_to(e, object, holder);
                object.type = holder;
                if (e->why != nullptr) return Val{};
                return member_result(e, object, converter, converter_inst, made);
            }
            return object.is_lvalue ? load(e, object) : object;
        }
    }
    if (e->why == nullptr && typed.type == 0 && target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::MemberPointer &&
        body_member_function_for(&e->typer, node, target, &decl, &inst)) {
        // "&C::f" of several member functions of C: the one of the function type the pointer
        // to a member is of, as a pointer of that type.
        return member_function_value(e, decl, inst, canonical(s, target) & ~kQualMask);
    }
    if (e->why != nullptr || typed.type != 0 || !body_function_for(&e->typer, node, target, &decl, &inst)) return rvalue(e, node);
    // (A function declared in a block, "extern int f();", is the namespace's.)
    if (home_scope(p, decl).kind == ScopeKind::Class) {
        bool is_static = has_specifier(s, member_declaration(s, decl, 0), Kw::static_);
        if (!is_static) return fail(e, "a member function's name as a value");
    }
    return function_address(e, decl, inst, canonical(s, canonical_type(s, target).a) & ~kQualMask);
}

// A pointer to a member function of a class with more than one base: the function's address
// and the adjustment of "this", as a constant.
Val member_pair(Emit* e, Val function, u64 adjust, QualType type) {
    char* text = static_cast<char*>(arena_push(e->scratch, function.text.len + 48, 1));
    int len = std::snprintf(text, function.text.len + 48, "{ ptr %.*s, i32 %llu }", S(function.text), static_cast<unsigned long long>(adjust));
    Val made = {};
    made.text = Str{text, static_cast<u64>(len)};
    made.type = type;
    made.scalar = Scalar{kPair, 128, false};
    return made;
}

// "&C::f", a pointer to a member function, of type `type`: the function's address. For a
// virtual function it is the address of a small function that calls whichever function the
// object's table has at f's slot ("??_9C@@$B" and the slot's place in the table, "AA"), which
// every object file that needs it defines.
Val member_pointer_value(Emit* e, u32 node, QualType type) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Module* m = e->m;
    const Type mc = canonical_type(s, type);
    if (canonical_type(s, mc.a).kind != TypeKind::Function) {
        // "&C::m" of a data member: its offset in a C, as a 32-bit number.
        if (scalar_of(s, type).kind != kInt) return fail(e, "a pointer to a data member of a class with a virtual base");
        u32 field_node = p->nodes.data[node].first;
        while (field_node != 0 && p->nodes.data[field_node].kind == NodeKind::Paren) field_node = p->nodes.data[field_node].first;
        u32 field = 0;
        u32 field_inst = 0;
        if (field_node == 0 || p->nodes.data[field_node].kind != NodeKind::Name || !body_name(&e->typer, field_node, &field, &field_inst) ||
            p->decls.data[field].kind != DeclKind::Field) {
            return fail(e, "a pointer to a data member that is not named");
        }
        // The member's place in its own class, and that class's in the one the pointer names.
        Why why = Why::None;
        QualType owner = type_record(s, tag_key(s, p->scopes.data[p->decls.data[field].scope].owner), class_instance(s, field_inst));
        const RecordLayout* layout = sema_type_layout(s, owner, &why);
        if (layout == nullptr) return fail(e, "a pointer to a data member of a class not laid out");
        i64 field_offset = -1;
        for (u32 i = 0; i < layout->field_count; ++i) {
            if (s->field_decls.data[layout->first_field + i] == field) field_offset = static_cast<i64>(s->field_offsets.data[layout->first_field + i] / 8);
        }
        u64 base_offset = 0;
        bool down = false;
        if (field_offset < 0 || !class_offset(s, canonical(s, mc.b) & ~kQualMask, canonical(s, owner) & ~kQualMask, &base_offset, &down) || down) {
            return fail(e, "a pointer to a data member whose place is not known");
        }
        char* text = static_cast<char*>(arena_push(e->scratch, 24, 1));
        int len = std::snprintf(text, 24, "%lld", static_cast<long long>(field_offset + static_cast<i64>(base_offset)));
        Val made = {};
        made.text = Str{text, static_cast<u64>(len)};
        made.type = type;
        made.scalar = Scalar{kInt, 32, true};
        return made;
    }
    Scalar held = scalar_of(s, type);
    if (held.kind != kPointer && held.kind != kPair) return fail(e, "a pointer to a member function of a class with a virtual base");
    const Type owner_class = canonical_type(s, mc.b);
    if (owner_class.kind == TypeKind::Closure) {
        // "&F::operator()" of a lambda's F: the lambda's function, which takes the closure's
        // address first as a member function takes "this". (Where it returns an object, how
        // that comes back may differ between the two: not generated.)
        const Type called = canonical_type(s, mc.a);
        TypeKind result_kind = canonical_type(s, called.a).kind;
        if (result_kind == TypeKind::Record || result_kind == TypeKind::Closure) return fail(e, "a pointer to a lambda's function that returns an object");
        const LambdaInfo* info = nullptr;
        for (u32 i = 0; i < m->lambdas.count && info == nullptr; ++i) {
            const LambdaInfo& one = m->lambdas.data[i];
            if (one.node == owner_class.a && one.inst == owner_class.d && one.bind == owner_class.b && !one.generic && !one.remote) info = &one;
        }
        if (info == nullptr || !info->emitted) return fail(e, "a pointer to the function of a lambda written elsewhere");
        char* text = static_cast<char*>(arena_push(e->scratch, 32, 1));
        int len = std::snprintf(text, 32, "@\"lambda.%u\"", info->number);
        Val made = {};
        made.text = Str{text, static_cast<u64>(len)};
        made.type = type;
        made.scalar = Scalar{kPointer, 64, false};
        return made;
    }
    u32 named = p->nodes.data[node].first;
    while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
    u32 decl = 0;
    u32 inst = 0;
    if (named == 0 || p->nodes.data[named].kind != NodeKind::Name || !body_name(&e->typer, named, &decl, &inst)) {
        return fail(e, "a pointer to a member function that is not named");
    }
    if (p->decls.data[decl].kind == DeclKind::FunctionTemplate) {
        // "&C::f<A>": the specialization semantic analysis chose for it.
        if (!body_callee(&e->typer, named, &decl, &inst)) return fail(e, "a pointer to a member function template's specialization not chosen");
    }
    if (p->decls.data[decl].kind != DeclKind::Function) return fail(e, "a pointer to a member function that is not named");
    return member_function_value(e, decl, inst, type);
}

// A pointer of type `type` to member function `decl` (of instance `inst`): see member_pointer_value.
Val member_function_value(Emit* e, u32 decl, u32 inst, QualType type) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Module* m = e->m;
    const Type mc = canonical_type(s, type);
    Scalar held = scalar_of(s, type);
    if (held.kind != kPointer && held.kind != kPair) return fail(e, "a pointer to a member function of a class with a virtual base");
    u32 declared = member_declaration(s, decl, inst);
    bool unknown = false;
    bool is_virtual = (function_facts(s, declared, class_instance(s, inst), &unknown) & kFactVirtual) != 0;
    if (unknown) return fail(e, "a pointer to a member function that may be virtual");
    QualType fn_type = canonical(s, mc.a) & ~kQualMask;
    // (Of a class with more than one base: the function and where the class it is a member of
    // is in the one the pointer names, which "this" is moved by.)
    u64 adjust = 0;
    if (held.kind == kPair) {
        bool down = false;
        QualType owner = type_record(s, tag_key(s, home_scope(p, declared).owner), class_instance(s, inst));
        if (!class_offset(s, canonical(s, mc.b) & ~kQualMask, canonical(s, owner) & ~kQualMask, &adjust, &down) || down) {
            return fail(e, "a pointer to a member function of a base whose place is not known");
        }
    }
    if (!is_virtual) {
        Val made = function_address(e, decl, inst, fn_type);
        made.type = type;
        if (held.kind == kPair) made = member_pair(e, made, adjust, type);
        return made;
    }
    // (The slot may be in a base's table further into the class, as an overrider of that base's
    // function is: "this" is moved to that table too.)
    u32 slot = 0;
    u64 table = 0;
    if (!sema_vtable_place(s, declared, class_instance(s, inst), &table, &slot)) return fail(e, "a pointer to a virtual function whose slot is not known");
    if (table != 0 && held.kind != kPair) return fail(e, "a pointer to a virtual function in a base's table");
    adjust += table;
    u64 key = (u64{0x80000000u | class_instance(s, inst)} << 32) | declared;
    Val made = {};
    made.type = type;
    made.scalar = Scalar{kPointer, 64, false};
    for (u32 i = 0; i < m->static_keys.count; ++i) {
        if (m->static_keys.data[i] != key) continue;
        made.text = m->static_names.data[i];
        return held.kind == kPair ? member_pair(e, made, adjust, type) : made;
    }
    // The name: the class the function is declared in, and the slot's offset as names write numbers.
    u64 name_at = arena_pos(e->scratch);
    put(e->scratch, str_lit("@\"??_9"));
    if (!sema_mangle_class(s, type_record(s, tag_key(s, home_scope(p, declared).owner), class_instance(s, inst)), e->scratch)) {
        return fail(e, "a pointer to a virtual function of a class with no mangled name yet");
    }
    put(e->scratch, str_lit("$B"));
    u64 offset = u64{slot} * 8;
    if (offset == 0) {
        put(e->scratch, str_lit("A@"));
    } else if (offset <= 10) {
        putf(e->scratch, "%c", static_cast<int>('0' + offset - 1));
    } else {
        char digits[20] = {};
        u32 count = 0;
        for (u64 rest = offset; rest != 0; rest >>= 4) digits[count++] = static_cast<char>('A' + (rest & 15));
        while (count != 0) putf(e->scratch, "%c", digits[--count]);
        put(e->scratch, str_lit("@"));
    }
    put(e->scratch, str_lit("AA\""));
    Str name = Str{reinterpret_cast<const char*>(e->scratch->base) + name_at, arena_pos(e->scratch) - name_at};
    u64 text_at = arena_pos(e->scratch);
    putf(e->scratch, "$%.*s = comdat any\n\n", static_cast<int>(name.len - 1), name.data + 1);
    putf(e->scratch, "define linkonce_odr dso_local void %.*s(ptr %%this, ...) comdat {\nL0:\n", S(name));
    put(e->scratch, str_lit("  %table = load ptr, ptr %this, align 8\n"));
    putf(e->scratch, "  %%place = getelementptr inbounds ptr, ptr %%table, i64 %u\n", slot);
    put(e->scratch, str_lit("  %function = load ptr, ptr %place, align 8\n"));
    put(e->scratch, str_lit("  musttail call void (ptr, ...) %function(ptr %this, ...)\n  ret void\n}\n\n"));
    Str text = Str{reinterpret_cast<const char*>(e->scratch->base) + text_at, arena_pos(e->scratch) - text_at};
    m->static_keys.push(key);
    m->static_names.push(name);
    m->static_definitions.push(text);
    m->static_guards.push(Str{});
    made.text = name;
    return held.kind == kPair ? member_pair(e, made, adjust, type) : made;
}

// What declaration `decl`, named by the expression at `node`, means as an operand.
// The static member `node` names, alone ("m", "A<T>::m") or as a member ("a.m"), and the
// instance of the class it is in. (A member of an object that is only named, so that nothing
// is left out by not working the object out.)
static bool static_member_named(Emit* e, u32 node, u32* decl, u32* inst) {
    const Node& n = e->s->p->nodes.data[node];
    if (n.kind == NodeKind::Name) return body_name(&e->typer, node, decl, inst);
    if (n.kind != NodeKind::Member || n.first == 0) return false;
    NodeKind object = e->s->p->nodes.data[n.first].kind;
    return (object == NodeKind::Name || object == NodeKind::This) && body_member(&e->typer, node, decl, inst);
}

Val declared_expr(Emit* e, u32 node, u32 decl) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0 || decl == 0) return fail(e, "a name with no type");
    for (u32 i = 0; i < e->captured_count; ++i) {
        if (e->captured[i] != decl) continue;
        // In a lambda's function, a variable it captures: its slot holds the address of the
        // variable, or of the closure's copy of it.
        ensure_block(e);
        Val captured = {};
        captured.text = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %%v%u, align 8\n", S(captured.text), decl);
        captured.type = typed.type;
        captured.scalar = scalar_of(s, typed.type);
        captured.is_lvalue = true;
        return captured;
    }
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::TemplateValueParam) {
        // One that stands for a function here ("template <auto Fn>" given a function's name):
        // that function's address.
        TArg given = {};
        if (find_binding(s, e->typer.env.inst, decl, &given) && given.kind == ArgKind::Value && given.reserved == kArgFunction &&
            canonical_type(s, given.type).kind == TypeKind::Pointer) {
            const Type pointer = canonical_type(s, given.type);
            return function_address(e, static_cast<u32>(given.value), static_cast<u32>(given.value >> 32), canonical(s, pointer.a) & ~kQualMask);
        }
        if (find_binding(s, e->typer.env.inst, decl, &given) && given.kind == ArgKind::Value && given.reserved == kArgMember) {
            // A pointer to a data member: the member's offset.
            char* text = static_cast<char*>(arena_push(e->scratch, 24, 1));
            int len = std::snprintf(text, 24, "%lld", static_cast<long long>(given.value));
            Val offset = {};
            offset.text = Str{text, static_cast<u64>(len)};
            offset.type = given.type;
            offset.scalar = Scalar{kInt, 32, true};
            return offset;
        }
    }
    if (d.kind == DeclKind::TemplateValueParam && typed.type != 0 && canonical_type(s, typed.type).kind == TypeKind::Record) {
        // An object of a class, "template <TStaticArray A>": a constant with its bytes.
        Val object = constant_object(e, node, typed.type);
        if (object.text.len != 0 || e->why != nullptr) return object;
        return fail(e, "a template's object parameter whose value is not known");
    }
    if (d.kind == DeclKind::Enumerator || d.kind == DeclKind::TemplateValueParam) return constant_expr(e, node, typed.type);
    if (d.kind == DeclKind::Field) {
        // A member named alone in a member function: this->m.
        Str self = this_pointer(e);
        return field_of(e, self, e->this_class, decl, typed.type, typed.bit_width);
    }
    if (d.kind == DeclKind::UsingDecl) {
        // "using Base::m;" in the class: the base's member.
        u32 named = decl;
        u32 named_inst = class_instance(s, e->inst);
        through_using(s, &named, &named_inst);
        if (named != decl && p->decls.data[named].kind == DeclKind::Field) return declared_expr(e, node, named);
        // (An enumerator of the base's, "Derived::Rows" for "using Base::Rows;": its value.)
        Value known = {};
        Why known_why = Why::None;
        Scalar known_scalar = scalar_of(s, typed.type);
        if ((known_scalar.kind == kInt || known_scalar.kind == kBool) && eval_node(s, node, e->typer.env, &known, &known_why)) return constant_expr(e, node, typed.type);
        // ("using N::v;" in a namespace or a block: the variable it names.)
        for (u32 steps = 0; steps < 8 && p->decls.data[named].kind == DeclKind::UsingDecl && p->decls.data[named].target != 0; ++steps) {
            named = p->decls.data[named].target;
        }
        DeclKind named_kind = p->decls.data[named].kind;
        if (named != decl && (named_kind == DeclKind::Var || named_kind == DeclKind::Enumerator)) return declared_expr(e, node, named);
    }
    if (d.kind == DeclKind::VarTemplate) {
        // "v<args>": the variable template's specialization, a variable every object file
        // that names it defines and the program keeps one of. Defined here only where its
        // initializer is nothing or zero.
        u32 pattern = 0;
        u32 var_inst = 0;
        if (!body_variable_instance(&e->typer, node, &pattern, &var_inst)) return fail(e, "a variable template's specialization that is not known");
        QualType var_type = decl_type(s, pattern, var_inst);
        if (var_type != 0 && is_unresolved(s, var_type) && unresolved_why(s, var_type) == Why::Auto && typed.type != 0) var_type = typed.type;  // "auto v = init"
        if (var_type != 0 && !is_unresolved(s, var_type) && canonical_type(s, var_type).kind == TypeKind::Record && has_specifier(s, pattern, Kw::constexpr_)) {
            // A constexpr object whose value constant evaluation made: its bytes, as a constant of
            // this module's own ("TrimmedMemberFunctionName<"&A::F">").
            Val known = constant_object(e, node, var_type);
            if (known.text.len != 0 || e->why != nullptr) return known;
        }
        if (var_type == 0 || is_unresolved(s, var_type) || is_reference(s, var_type)) return fail(e, "a variable template's specialization of this type");
        Scalar var_scalar = scalar_of(s, var_type);
        const Type var_c = canonical_type(s, var_type);
        if (var_c.kind == TypeKind::Pointer && canonical_type(s, var_c.a).kind == TypeKind::Function && (qt_quals(canonical(s, var_type)) & kQualConst) &&
            p->decls.data[pattern].init != 0 && p->nodes.data[p->decls.data[pattern].init].kind != NodeKind::InitList) {
            // A constant that is a function's address, "template <int N> static constexpr F*
            // Ptr = &f<N>;", read: that address.
            TArg given = {};
            if (function_address_to(s, p->decls.data[pattern].init, Env{var_inst, pattern}, canonical(s, var_c.a) & ~kQualMask, &given, 0) && given.reserved == kArgFunction &&
                canonical_type(s, given.type).kind == TypeKind::Pointer) {
                Val address = function_address(e, static_cast<u32>(given.value), static_cast<u32>(given.value >> 32), canonical(s, canonical_type(s, given.type).a) & ~kQualMask);
                address.is_lvalue = false;
                return address;
            }
        }
        if ((qt_quals(canonical(s, var_type)) & kQualConst) && (var_scalar.kind == kInt || var_scalar.kind == kBool)) {
            // A constant whose value is known where it is named is that value ("TIsX_V<T>").
            Value known = {};
            Why known_why = Why::None;
            if (eval_node(s, node, e->typer.env, &known, &known_why)) return constant(e, typed.type, known.bits);
        }
        bool object = canonical_type(s, var_type).kind == TypeKind::Record;
        if (object) {
            // An object that is all zeros and needs no ending: one with no table of virtual
            // functions and no destructor to run (std::atomic<uint8>, which "ensure" keeps).
            Why layout_why = Why::None;
            const RecordLayout* var_layout = sema_type_layout(s, var_type, &layout_why);
            if (var_layout == nullptr || (var_layout->flags & (kLayoutPolymorphic | kLayoutVbptr)) || var_layout->vbase_count != 0 || needs_destruction(s, var_type, 0)) {
                return fail(e, "a variable template's specialization of this type");
            }
        } else if (var_scalar.kind == kNone || var_scalar.kind == kVoid) {
            return fail(e, "a variable template's specialization of this type");
        }
        u32 init = p->decls.data[pattern].init;
        if (init != 0) {
            Value value = {};
            Why why = Why::None;
            NodeKind init_kind = p->nodes.data[init].kind;
            bool zero = init_kind == NodeKind::Nullptr || (eval_node(s, init, Env{var_inst, pattern}, &value, &why) && value.bits == 0);
            if (!zero && !object) return fail(e, "a variable template's specialization with an initializer that is not zero");
            if (!zero && !made_at_start(e, pattern, var_inst, var_type)) return fail(e, "a variable template's specialization that is not made when the program starts");
        }
        Str name = mangled(e, pattern, var_inst);
        if (name.len == 0) return fail(e, "a variable with no mangled name yet");
        note_used(e->m, name, pattern, var_inst, false);
        char* text = static_cast<char*>(arena_push(e->scratch, name.len + 3, 1));
        text[0] = '@';
        text[1] = '"';
        std::memcpy(text + 2, name.data, name.len);
        text[name.len + 2] = '"';
        Val made = {};
        made.text = Str{text, name.len + 3};
        made.type = var_type;
        made.scalar = var_scalar;
        made.is_lvalue = true;
        return made;
    }
    if (d.kind == DeclKind::Function && !(d.flags & kDeclTemplated)) {
        // A function's name as a value: its address. Only a function of a namespace or a
        // static member function, and only where one function goes by the name there: which
        // of several is meant is for what the value is given to to say, which is not followed.
        const Type tc = canonical_type(s, typed.type);
        QualType fn_type = tc.kind == TypeKind::Function ? canonical(s, typed.type) & ~kQualMask : 0;
        if (tc.kind == TypeKind::Pointer && canonical_type(s, tc.a).kind == TypeKind::Function) fn_type = canonical(s, tc.a) & ~kQualMask;
        if (fn_type == 0) return fail(e, "a function's name with no type");
        u32 fn_inst = 0;  // the instance a member is one in
        // (A function declared in a block, "extern int f();", is the namespace's.)
        if (home_scope(p, decl).kind == ScopeKind::Class) {
            u32 named = 0;
            bool is_static = has_specifier(s, member_declaration(s, decl, 0), Kw::static_);
            if (!is_static || p->nodes.data[node].kind != NodeKind::Name || !body_name(&e->typer, node, &named, &fn_inst) || named != decl) {
                return fail(e, "a member function's name as a value");
            }
        }
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        u32 steps = 0;
        for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& other = p->decls.data[x];
            if (other.scope != d.scope || x == decl) continue;
            QualType other_type = other.kind == DeclKind::Function && !(other.flags & kDeclTemplated) ? decl_type(s, x, fn_inst) : 0;
            if (++steps > 64 || other_type == 0 || canonical(s, other_type) != canonical(s, decl_type(s, decl, fn_inst))) {
                return fail(e, "a function's name as a value where several go by it");
            }
        }
        return function_address(e, decl, fn_inst, fn_type);
    }
    if (d.kind == DeclKind::Binding) {
        // A name of a structured binding: its slot holds the address of what it names.
        QualType bound = declared_type(e, decl);
        if (bound == 0 || is_unresolved(s, bound)) return fail(e, "a structured binding that is not followed");
        return local_value(e, decl, bound);
    }
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Param) return fail(e, "a name that is not a variable");
    if (d.kind == DeclKind::Param && (d.flags & kDeclPack)) {
        // A parameter pack, named inside "pattern...": the parameter the element being
        // generated is.
        u32 at = e->typer.pack_at;
        if (decl != e->pack_param || at == 0 || at > e->pack_count) return fail(e, "a parameter pack named where its elements are not gone through");
        QualType element = s->type_lists.data[e->pack_type_at + at - 1];
        if (e->pack_captured && is_reference(s, element)) element = canonical_type(s, element).a;
        return local_value(e, e->pack_first_slot + at - 1, element);
    }
    QualType declared = 0;
    if (d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Class) {
        // A static member of a class template's instance: its type is read in that instance,
        // not in the function's ("FVector::OneVector" in a function template whose own
        // parameter is also named T).
        u32 named = 0;
        u32 member_inst = 0;
        if (static_member_named(e, node, &named, &member_inst) && named == decl && member_inst != 0) declared = decl_type(s, decl, member_inst);
    }
    if (declared == 0 || is_unresolved(s, declared)) declared = declared_type(e, decl);
    if (declared == 0 || is_unresolved(s, declared)) return fail(e, "a variable with no type");
    Val v = {};
    v.is_lvalue = true;
    bool local = d.kind == DeclKind::Param || (d.flags & kDeclLocal) != 0;
    if (local && e->seh_filter) return fail(e, "a filter that names a variable of the function it is in");
    if (local && d.kind == DeclKind::Var && e->typer.lambda_count != 0 && d.tok < p->nodes.data[e->typer.lambdas[e->typer.lambda_count - 1]].tok &&
        has_specifier(s, decl, Kw::constexpr_)) {
        // A constexpr number of the function a lambda is written in, which the lambda does not
        // capture: its value.
        Value known = {};
        Why known_why = Why::None;
        Scalar known_as = scalar_of(s, declared);
        if ((known_as.kind == kInt || known_as.kind == kBool) && d.init != 0 && eval_node(s, d.init, e->typer.env, &known, &known_why)) return constant(e, typed.type, known.bits);
    }
    if (!local) {
        if (p->scopes.data[d.scope].kind == ScopeKind::Class) {
            // A static member of a class that is not a template.
            u32 owner = p->scopes.data[d.scope].owner;
            if (owner == 0 || (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal)) || decl_is_dependent(s, owner)) {
                // A constant whose value is known where it is named is that value.
                Value known = {};
                Why known_why = Why::None;
                Scalar known_as = scalar_of(s, typed.type);
                bool is_const = (qt_quals(canonical(s, declared)) & kQualConst) != 0;
                if (is_const && (known_as.kind == kInt || known_as.kind == kBool) && eval_node(s, node, e->typer.env, &known, &known_why)) {
                    return constant(e, typed.type, known.bits);
                }
                // The instance of the class it is a member of, where it is named alone.
                u32 named = 0;
                u32 member_inst = 0;
                bool placed = static_member_named(e, node, &named, &member_inst) && named == decl && member_inst != 0;
                if (placed && is_const && d.init != 0 && (known_as.kind == kInt || known_as.kind == kBool) &&
                    eval_node(s, d.init, Env{member_inst, decl}, &known, &known_why)) {
                    // Its initializer's value, in that instance.
                    return constant(e, typed.type, known.bits);
                }
                // One declared in the class with no value, and defined by no template here:
                // a specialization of it is defined in some object file, by its name.
                bool defined_here = d.init != 0;
                const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
                for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                    if (x != decl && p->decls.data[x].kind == DeclKind::Var && p->decls.data[x].scope == d.scope) defined_here = true;
                }
                // (Or one declared "static inline" in the class with a value of zero, a number or a
                // pointer: each object file that uses it defines it, zero, and the program keeps one.)
                if (placed && d.init != 0 && inline_number_member(s, decl, member_inst)) defined_here = false;
                // (Or one defined outside the class for every instance with no initializer: each
                // object file that uses an instance's makes it, as the declaration in the class
                // says, and the program keeps one.)
                u32 outside = placed && d.init == 0 && !is_reference(s, declared) ? sema_template_member_definition(s, decl) : 0;
                if (outside != 0 && p->decls.data[outside].init == 0) {
                    if (!made_at_start(e, decl, member_inst, declared)) return fail(e, "a static member of a class template's instance that is not made when the program starts");
                    defined_here = false;
                }
                NodeKind member_init = d.init != 0 ? p->nodes.data[d.init].kind : NodeKind::None;
                if (placed && is_const && known_as.kind == kPointer && d.init != 0 && member_init != NodeKind::InitList && member_init != NodeKind::ParenInit &&
                    has_specifier(s, decl, Kw::constexpr_) && !inline_number_member(s, decl, member_inst) && e->initializers < 4) {
                    // A constexpr pointer whose value is an address, "inline static constexpr
                    // const T* Value = &V<T>;": what its initializer computes, in that instance.
                    Typer around = e->typer;
                    body_begin(s, &e->typer, decl, member_inst);
                    ++e->initializers;
                    Val made = convert(e, rvalue(e, d.init), declared & ~kQualMask, false);
                    --e->initializers;
                    e->typer = around;
                    return made;
                }
                // (Or one declared "static inline" in the class with a value computed when the
                // program starts, "inline static const FName TypeName = FName(...)": each object
                // file that uses the instance's makes it, by a function its comdat keeps, and the
                // program keeps one.)
                if (placed && defined_here && d.init != 0 && !is_reference(s, declared) &&
                    (has_specifier(s, decl, Kw::inline_) || has_specifier(s, decl, Kw::constexpr_))) {
                    if (!made_at_start(e, decl, member_inst, declared)) return fail(e, "a static inline member of a class template's instance that is not made when the program starts");
                    defined_here = false;
                }
                Str member_name = placed && !defined_here && !is_reference(s, declared) ? mangled(e, decl, member_inst) : Str{};
                if (member_name.len == 0) return fail(e, "a static member of a class template");
                note_used(e->m, member_name, decl, member_inst, false);
                char* member_text = static_cast<char*>(arena_push(e->scratch, member_name.len + 3, 1));
                member_text[0] = '@';
                member_text[1] = '"';
                std::memcpy(member_text + 2, member_name.data, member_name.len);
                member_text[member_name.len + 2] = '"';
                v.text = Str{member_text, member_name.len + 3};
                v.type = declared;
                v.scalar = scalar_of(s, declared);
                return v;
            }
        } else if (p->scopes.data[d.scope].kind != ScopeKind::Namespace) {
            return fail(e, "a static member");
        }
        if (is_reference(s, declared)) {
            // A reference that some other object file defines ("extern T& x;"): the variable
            // holds the address of what it refers to. (One defined here is not made yet.)
            bool defined_here = !variable_is_extern(s, decl);
            const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
            for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                const Decl& other = p->decls.data[x];
                if (other.kind == DeclKind::Var && other.scope == d.scope && (other.init != 0 || !variable_is_extern(s, x))) defined_here = true;
            }
            // (One defined here as a variable of plain bytes is defined with the module, by its
            // address: read as one defined elsewhere is.)
            u32 referred_to = defined_here ? reference_target(s, decl) : 0;
            if (defined_here && referred_to == 0) {
                // One bound when the program starts: by the module's "global.init" functions, or
                // an inline one (a static member declared "inline" in its class too) by a function
                // its comdat keeps, made now.
                bool shared = has_specifier(s, decl, Kw::inline_) || (p->scopes.data[d.scope].kind == ScopeKind::Class && has_specifier(s, decl, Kw::constexpr_));
                if (shared && !made_at_start(e, decl, 0, declared)) return fail(e, "a reference of a namespace that is not bound when the program starts");
                for (u32 i = 0; i < e->m->failed_globals.count; ++i) {
                    if (e->m->failed_globals.data[i] == decl) return fail(e, "a reference of a namespace that is not bound when the program starts");
                }
            }
            for (u32 i = 0; i < e->m->failed_globals.count && referred_to != 0; ++i) {
                if (e->m->failed_globals.data[i] == referred_to) return fail(e, "a reference to an object of a namespace that is not made when the program starts");
            }
            Str name = mangled(e, decl, 0);
            if (name.len == 0) return fail(e, "a variable with no mangled name yet");
            note_used(e->m, name, decl, 0, false);
            ensure_block(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = load ptr, ptr @\"%.*s\", align 8%c", S(v.text), S(name), 10);
            v.type = canonical_type(s, declared).a;
            v.scalar = scalar_of(s, v.type);
            return v;
        }
        // A const variable of a namespace has no name others can use, unless it is declared
        // extern: its value is used.
        // (A static member declared in its class with no value there is defined elsewhere.)
        bool elsewhere = p->scopes.data[d.scope].kind == ScopeKind::Class && d.init == 0;
        // (One that is not constexpr and whose value is not known here, a const object made
        // when the program starts, an inline one, is read where the module keeps it.)
        bool kept = !has_specifier(s, decl, Kw::constexpr_) && p->scopes.data[d.scope].kind == ScopeKind::Namespace &&
                    (has_specifier(s, decl, Kw::inline_) || canonical_type(s, declared).kind == TypeKind::Record);
        if (kept) {
            Value value = {};
            Why why = Why::None;
            Scalar sc = scalar_of(s, declared);
            if (sc.kind != kNone && eval_node(s, node, e->typer.env, &value, &why) && value.object == 0) return constant(e, typed.type, value.bits);
        }
        // (A static member declared "inline" in its class with its value there, which is not a
        // constant known here, "inline static const FName GroupName = "Transform";": each object
        // file that uses it makes it, by a function its comdat keeps, and the program keeps one.)
        if (p->scopes.data[d.scope].kind == ScopeKind::Class && d.init != 0 && d.parent == p->scopes.data[d.scope].owner && has_specifier(s, decl, Kw::inline_) &&
            !has_specifier(s, decl, Kw::constexpr_) && !is_reference(s, declared)) {
            Value value = {};
            Why why = Why::None;
            Scalar sc = scalar_of(s, declared);
            if (sc.kind != kNone && (qt_quals(canonical(s, declared)) & kQualConst) && eval_node(s, node, e->typer.env, &value, &why)) return constant(e, typed.type, value.bits);
            if (!made_at_start(e, decl, 0, declared)) return fail(e, "a static inline member that is not made when the program starts");
            kept = true;
        }
        // (An array is const where its elements are.)
        QualType innermost = canonical(s, declared);
        for (u32 steps = 0; steps < 8 && canonical_type(s, innermost).kind == TypeKind::Array; ++steps) innermost = canonical(s, canonical_type(s, innermost).a);
        bool const_object = (qt_quals(canonical(s, declared)) & kQualConst) != 0 ||
                            ((qt_quals(innermost) & kQualConst) && innermost != canonical(s, declared) && has_specifier(s, decl, Kw::constexpr_));
        if (const_object && canonical_type(s, declared).kind == TypeKind::Closure && p->scopes.data[d.scope].kind == ScopeKind::Namespace) {
            // "constexpr auto F = [] { ... };": the closure is the variable, which has no bytes
            // to compute (emit_variable).
            Str global = mangled(e, decl, 0);
            if (global.len == 0) return fail(e, "a variable with no mangled name yet");
            char* global_text = static_cast<char*>(arena_push(e->scratch, global.len + 3, 1));
            global_text[0] = '@';
            global_text[1] = '"';
            std::memcpy(global_text + 2, global.data, global.len);
            global_text[global.len + 2] = '"';
            v.text = Str{global_text, global.len + 3};
            v.type = declared;
            v.scalar = Scalar{};
            return v;
        }
        if (const_object && !variable_is_extern(s, decl) && !elsewhere && !kept) {
            Value value = {};
            Why why = Why::None;
            Scalar sc = scalar_of(s, declared);
            if (sc.kind != kNone && eval_node(s, node, e->typer.env, &value, &why) && value.object == 0) return constant(e, typed.type, value.bits);
            // A value semantic analysis does not work out (a vector or an object, as the
            // constants of Unreal's math are): what a constexpr variable's initializer
            // computes is computed here, typed where the variable is declared. LLVM folds it.
            NodeKind init_kind = d.init != 0 ? p->nodes.data[d.init].kind : NodeKind::None;
            bool plain_init = d.init != 0 && init_kind != NodeKind::ParenInit && init_kind != NodeKind::InitList;
            const RecordLayout* layout = sc.kind == kNone ? plain_layout(s, declared) : nullptr;
            bool number = sc.kind == kVector || sc.kind == kInt || sc.kind == kFloat || sc.kind == kBool || sc.kind == kPointer;
            // ("static constexpr float EPS{1e-8f};": a number's one initializer in braces or
            // parentheses is its initializer.)
            u32 number_init = d.init;
            if (number && sc.kind != kVector && !plain_init && d.init != 0) {
                u32 only = p->nodes.data[d.init].first;
                if (only != 0 && p->nodes.data[only].next == 0 && p->nodes.data[only].kind != NodeKind::InitList && p->nodes.data[only].kind != NodeKind::Pack &&
                    p->nodes.data[only].kind != NodeKind::Designator) {
                    number_init = only;
                    plain_init = true;
                }
            }
            bool is_array = canonical_type(s, declared).kind == TypeKind::Array;
            if (!number && (layout != nullptr || is_array) && (d.init != 0 || layout != nullptr) && has_specifier(s, decl, Kw::constexpr_) && !decl_is_dependent(s, decl)) {
                // An object or an array: the variable itself, which its address and references
                // name (a constexpr static member is inline: each object file that uses it
                // defines it). Made when the program starts, with the function that names it.
                // (An object with no initializer, "inline constexpr struct FTag {...} Tag;", is
                // made by its default constructor.)
                if (!made_at_start(e, decl, 0, declared)) return fail(e, "a constant object that is not made when the program starts");
                Str global = mangled(e, decl, 0);
                if (global.len == 0) return fail(e, "a variable with no mangled name yet");
                char* global_text = static_cast<char*>(arena_push(e->scratch, global.len + 3, 1));
                global_text[0] = '@';
                global_text[1] = '"';
                std::memcpy(global_text + 2, global.data, global.len);
                global_text[global.len + 2] = '"';
                v.text = Str{global_text, global.len + 3};
                v.type = declared;
                v.scalar = sc;
                return v;
            }
            // (A const number that is not constexpr, whose initializer is plainly a constant:
            // "static const float DPI = 96.0f;", which the evaluator does not follow for being
            // a floating number.)
            bool plain_constant = number && sc.kind == kFloat && d.init != 0 && plain_init && literal_arithmetic(p, number_init, 0);
            // (A const pointer that is not constexpr, whose initializer is plainly an address: a
            // string literal, "const TCHAR* const X = TEXT("...")", or "&Y". Such a variable has
            // no name of its own in the module: its initializer is computed where it is read.)
            bool plain_address = false;
            if (number && sc.kind == kPointer && d.init != 0 && plain_init) {
                u32 inner = number_init;
                for (u32 steps = 0; steps < 8 && inner != 0 && p->nodes.data[inner].kind == NodeKind::Paren; ++steps) inner = p->nodes.data[inner].first;
                u64 at = arena_pos(e->scratch);
                plain_address = (inner != 0 && p->nodes.data[inner].kind == NodeKind::String) || address_constant(e->m, number_init, declared).len != 0;
                arena_reset_to(e->scratch, at);
                // (Or a number cast to a pointer, "reinterpret_cast<void*>(std::size_t(3))", a
                // marker that is no address.)
                if (!plain_address && inner != 0 && (p->nodes.data[inner].kind == NodeKind::CStyleCast || p->nodes.data[inner].kind == NodeKind::NamedCast) &&
                    p->nodes.data[inner].first != 0) {
                    u32 operand = p->nodes.data[p->nodes.data[inner].first].next;
                    Value marker = {};
                    Why marker_why = Why::None;
                    plain_address = operand != 0 && eval_node(s, operand, e->typer.env, &marker, &marker_why) &&
                                    marker.object == 0;
                }
            }
            if (d.init == 0 || (number && !plain_init) || (!number && layout == nullptr) || !(has_specifier(s, decl, Kw::constexpr_) || plain_constant || plain_address) ||
                decl_is_dependent(s, decl) || e->initializers >= 4) {
                return fail(e, "an expression that should be a constant and has no value here");
            }
            Typer around = e->typer;
            body_begin_variable(s, &e->typer, decl);
            ++e->initializers;
            Val made = {};
            if (number) {
                made = convert(e, rvalue(e, number_init), declared & ~kQualMask, false);
            } else {
                // An object: made in a temporary slot, as "T(init)" would be.
                made.text = temp_slot(e, layout->size, layout->align);
                made.type = declared;
                made.is_lvalue = true;
                push_temp(e, made.text, declared & ~kQualMask);
                construct_into(e, declared & ~kQualMask, d.init, !plain_init, made.text);
            }
            --e->initializers;
            e->typer = around;
            return made;
        }
        if (p->scopes.data[d.scope].kind == ScopeKind::Namespace) {
            // One defined here whose value is computed when the program starts is made by the
            // module's "global.init" functions; one that could not be, or an inline object
            // that does not start as zero, is not generated yet.
            bool defined_here = !variable_is_extern(s, decl);
            const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
            for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                const Decl& other = p->decls.data[x];
                if (other.kind == DeclKind::Var && other.scope == d.scope && (other.init != 0 || !variable_is_extern(s, x))) defined_here = true;
            }
            bool failed = false;
            for (u32 i = 0; i < e->m->failed_globals.count && !failed; ++i) failed = e->m->failed_globals.data[i] == decl;
            if (defined_here && failed) return fail(e, "an object of a namespace that is not made when the program starts");
        }
        Str name = mangled(e, decl, 0);
        if (name.len == 0) return fail(e, "a variable with no mangled name yet");
        note_used(e->m, name, decl, 0, false);
        char* text = static_cast<char*>(arena_push(e->scratch, name.len + 3, 1));
        text[0] = '@';
        text[1] = '"';
        std::memcpy(text + 2, name.data, name.len);
        text[name.len + 2] = '"';
        v.text = Str{text, name.len + 3};
        v.type = declared;
        v.scalar = scalar_of(s, declared);
        return v;
    }
    if (has_specifier(s, decl, Kw::static_) || has_specifier(s, decl, Kw::thread_local_) || has_specifier(s, decl, Kw::extern_)) {
        v.text = static_local(e, decl);
        if (e->why != nullptr) return Val{};
        if (is_reference(s, declared)) {
            // The variable holds the address of what it refers to.
            ensure_block(e);
            Str address = temp_name(e);
            putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(address), S(v.text));
            v.text = address;
            declared = canonical_type(s, declared).a;
        }
        v.type = declared;
        v.scalar = scalar_of(s, declared);
        return v;
    }
    return local_value(e, decl, declared);
}

// The local variable or parameter `decl`, of the declared type `declared`, in its slot.
Val local_value(Emit* e, u32 decl, QualType declared) {
    Sema* s = e->s;
    Val v = {};
    v.is_lvalue = true;
    char* slot = static_cast<char*>(arena_push(e->scratch, 16, 1));
    int len = std::snprintf(slot, 16, "%%v%u", decl);
    v.text = Str{slot, static_cast<u64>(len)};
    bool indirect = false;
    for (u32 i = 0; i < e->indirect_count; ++i) indirect = indirect || e->indirect[i] == decl;
    if (indirect) {
        // An object passed by address: the slot holds where the caller's copy is.
        ensure_block(e);
        Str address = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(address), S(v.text));
        v.text = address;
        v.type = declared;
    } else if (is_reference(s, declared)) {
        // The slot holds the address of what it refers to.
        ensure_block(e);
        Str address = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(address), S(v.text));
        v.text = address;
        v.type = canonical_type(s, declared).a;
    } else {
        v.type = declared;
    }
    v.scalar = scalar_of(s, v.type);
    return v;
}

// What a name means as an operand.
// A name: the declaration semantic analysis took it for, which is not always the one the
// parser found (a member of an unnamed struct or union inside the class is found by neither
// the parser nor a plain lookup of the scope).
Val name_expr(Emit* e, u32 node) {
    const Node& n = e->s->p->nodes.data[node];
    u32 decl = 0;
    u32 inst = 0;
    if (!body_name(&e->typer, node, &decl, &inst)) decl = n.ref;
    if (decl != 0 && e->s->p->decls.data[decl].kind == DeclKind::FunctionTemplate) {
        // "f<A>" as a value: the function semantic analysis chose for it, by its address.
        u32 fn = 0;
        u32 fn_inst = 0;
        if (!body_callee(&e->typer, node, &fn, &fn_inst)) return fail(e, "a function template's name as a value, with no function chosen");
        QualType type = decl_type(e->s, fn, fn_inst);
        if (type == 0 || is_unresolved(e->s, type)) return fail(e, "a function template's name as a value, with no type");
        if (home_scope(e->s->p, fn).kind == ScopeKind::Class && !has_specifier(e->s, member_declaration(e->s, fn, fn_inst), Kw::static_)) {
            return fail(e, "a member function's name as a value");
        }
        return function_address(e, fn, fn_inst, canonical(e->s, type) & ~kQualMask);
    }
    if (decl != 0 && e->s->p->decls.data[decl].kind == DeclKind::Concept) {
        Expr typed = body_expr(&e->typer, node);
        if (typed.type == 0) return fail(e, "a name with no type");
        return constant_expr(e, node, typed.type);
    }
    return declared_expr(e, node, decl);
}

// The size of what a pointer type points to, or 0.
u64 pointee_size(Emit* e, QualType pointer) {
    const Type c = canonical_type(e->s, pointer);
    if (c.kind != TypeKind::Pointer) return 0;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (!sema_size_align(e->s, c.a, &size, &align, &why)) return 0;
    return size;
}

// pointer + index, the index counted in objects. `negate` for pointer - index.
Str pointer_add(Emit* e, Val pointer, Val index, bool negate) {
    u64 size = pointee_size(e, pointer.type);
    if (size == 0) {
        fail(e, "arithmetic on a pointer to something of no known size");
        return Str{};
    }
    Str offset = to_scalar(e, index, Scalar{kInt, 64, index.scalar.kind == kBool ? false : index.scalar.is_signed}, false);
    if (e->why != nullptr) return Str{};
    if (negate) {
        Str made = temp_name(e);
        putf(e->out, "  %.*s = sub i64 0, %.*s\n", S(made), S(offset));
        offset = made;
    }
    if (size != 1) {
        Str made = temp_name(e);
        putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(made), S(offset), static_cast<unsigned long long>(size));
        offset = made;
    }
    Str made = temp_name(e);
    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(made), S(pointer.text), S(offset));
    return made;
}

// One arithmetic operation on two values already of the type `sc`.
Str arithmetic(Emit* e, Tok op, Scalar sc, Str a, Str b) {
    const char* name = nullptr;
    bool fl = sc.kind == kFloat || (sc.kind == kVector && sc.lane_float);
    const char* wrap = sc.kind == kInt && sc.is_signed ? " nsw" : "";
    switch (op) {
        case Tok::Plus: name = fl ? "fadd" : "add"; break;
        case Tok::Minus: name = fl ? "fsub" : "sub"; break;
        case Tok::Star: name = fl ? "fmul" : "mul"; break;
        case Tok::Slash: name = fl ? "fdiv" : sc.is_signed ? "sdiv" : "udiv"; wrap = ""; break;
        case Tok::Percent: name = fl ? nullptr : sc.is_signed ? "srem" : "urem"; wrap = ""; break;
        case Tok::Amp: name = fl ? nullptr : "and"; wrap = ""; break;
        case Tok::Pipe: name = fl ? nullptr : "or"; wrap = ""; break;
        case Tok::Caret: name = fl ? nullptr : "xor"; wrap = ""; break;
        case Tok::LessLess: name = fl ? nullptr : "shl"; wrap = ""; break;
        case Tok::GreaterGreater: name = fl ? nullptr : sc.is_signed ? "ashr" : "lshr"; wrap = ""; break;
        default: break;
    }
    if (name == nullptr || (sc.kind != kInt && sc.kind != kFloat && sc.kind != kVector)) {
        fail(e, "an arithmetic operator on this type");
        return Str{};
    }
    ensure_block(e);
    Str made = temp_name(e);
    putf(e->out, "  %.*s = %s%s %s %.*s, %.*s\n", S(made), name, fl ? "" : wrap, reg_type(sc), S(a), S(b));
    return made;
}

bool is_shift(Tok op) { return op == Tok::LessLess || op == Tok::GreaterGreater; }

// a op b for the arithmetic operators, by the built-in rules: the result as a value of the
// machine type *result.
Str binary_arithmetic(Emit* e, Tok op, Val a, Val b, Scalar* result) {
    if (e->why != nullptr) return Str{};
    if (a.scalar.kind == kPointer || b.scalar.kind == kPointer) {
        *result = Scalar{kPointer, 64, false};
        if (op == Tok::Plus && a.scalar.kind == kPointer && b.scalar.kind != kPointer) return pointer_add(e, a, b, false);
        if (op == Tok::Plus && b.scalar.kind == kPointer && a.scalar.kind != kPointer) return pointer_add(e, b, a, false);
        if (op == Tok::Minus && a.scalar.kind == kPointer && b.scalar.kind != kPointer) return pointer_add(e, a, b, true);
        if (op == Tok::Minus && a.scalar.kind == kPointer && b.scalar.kind == kPointer) {
            u64 size = pointee_size(e, a.type);
            if (size == 0) {
                fail(e, "a difference of pointers to something of no known size");
                return Str{};
            }
            ensure_block(e);
            Str x = temp_name(e);
            Str y = temp_name(e);
            Str made = temp_name(e);
            putf(e->out, "  %.*s = ptrtoint ptr %.*s to i64\n", S(x), S(a.text));
            putf(e->out, "  %.*s = ptrtoint ptr %.*s to i64\n", S(y), S(b.text));
            putf(e->out, "  %.*s = sub i64 %.*s, %.*s\n", S(made), S(x), S(y));
            if (size != 1) {
                Str divided = temp_name(e);
                putf(e->out, "  %.*s = sdiv exact i64 %.*s, %llu\n", S(divided), S(made), static_cast<unsigned long long>(size));
                made = divided;
            }
            *result = Scalar{kInt, 64, true};
            return made;
        }
        fail(e, "this operator on a pointer");
        return Str{};
    }
    if (is_shift(op) && a.scalar.kind != kVector && b.scalar.kind != kVector) {
        // The result has the left operand's promoted type; the count is brought to its width.
        Scalar sc = promoted(a.scalar);
        if (sc.kind != kInt || (b.scalar.kind != kInt && b.scalar.kind != kBool)) {
            fail(e, "a shift of this type");
            return Str{};
        }
        *result = sc;
        Str x = to_scalar(e, a, sc, false);
        Str y = to_scalar(e, b, Scalar{kInt, sc.bits, false}, false);
        return arithmetic(e, op, sc, x, y);
    }
    if (a.scalar.kind == kVector || b.scalar.kind == kVector) {
        // Element by element, on two vectors of the same kind.
        if (a.scalar.kind != kVector || b.scalar.kind != kVector) {
            fail(e, "an operator on a vector and a number");
            return Str{};
        }
        *result = a.scalar;
        Str y = to_scalar(e, b, a.scalar, false);
        return arithmetic(e, op, a.scalar, a.text, y);
    }
    Scalar sc = common_scalar(a.scalar, b.scalar);
    *result = sc;
    Str x = to_scalar(e, a, sc, false);
    Str y = to_scalar(e, b, sc, false);
    return arithmetic(e, op, sc, x, y);
}

Val comparison(Emit* e, Tok op, Val a, Val b, QualType type) {
    if (e->why != nullptr) return Val{};
    Scalar sc = {};
    if (a.scalar.kind == kVector || b.scalar.kind == kVector) {
        // Two vectors, element by element: all ones in an element where it holds.
        Scalar made = scalar_of(e->s, type);
        Scalar va = a.scalar;
        if (va.kind != kVector || b.scalar.kind != kVector || made.kind != kVector || va.lanes != b.scalar.lanes || va.bits != b.scalar.bits ||
            va.lane_float != b.scalar.lane_float || made.lanes != va.lanes || made.bits != va.bits || made.lane_float) {
            return fail(e, "a comparison of these");
        }
        bool fl = va.lane_float;
        bool sg = va.is_signed;
        const char* how = nullptr;
        switch (op) {
            case Tok::EqualEqual: how = fl ? "oeq" : "eq"; break;
            case Tok::ExclaimEqual: how = fl ? "une" : "ne"; break;
            case Tok::Less: how = fl ? "olt" : sg ? "slt" : "ult"; break;
            case Tok::Greater: how = fl ? "ogt" : sg ? "sgt" : "ugt"; break;
            case Tok::LessEqual: how = fl ? "ole" : sg ? "sle" : "ule"; break;
            case Tok::GreaterEqual: how = fl ? "oge" : sg ? "sge" : "uge"; break;
            default: return fail(e, "a comparison operator not generated yet");
        }
        ensure_block(e);
        Str bits = temp_name(e);
        Val v = {};
        v.type = type;
        v.scalar = made;
        v.text = temp_name(e);
        putf(e->out, "  %.*s = %s %s %s %.*s, %.*s\n", S(bits), fl ? "fcmp" : "icmp", how, reg_type(va), S(a.text), S(b.text));
        putf(e->out, "  %.*s = sext <%u x i1> %.*s to %s\n", S(v.text), static_cast<unsigned>(va.lanes), S(bits), reg_type(made));
        return v;
    }
    if (a.scalar.kind == kPointer || b.scalar.kind == kPointer) {
        sc = Scalar{kPointer, 64, false};
    } else {
        sc = common_scalar(a.scalar, b.scalar);
    }
    Str x = to_scalar(e, a, sc, false);
    Str y = to_scalar(e, b, sc, false);
    if (e->why != nullptr) return Val{};
    const char* how = nullptr;
    bool fl = sc.kind == kFloat;
    bool sg = sc.kind == kInt && sc.is_signed;
    switch (op) {
        case Tok::EqualEqual: how = fl ? "oeq" : "eq"; break;
        case Tok::ExclaimEqual: how = fl ? "une" : "ne"; break;
        case Tok::Less: how = fl ? "olt" : sg ? "slt" : "ult"; break;
        case Tok::Greater: how = fl ? "ogt" : sg ? "sgt" : "ugt"; break;
        case Tok::LessEqual: how = fl ? "ole" : sg ? "sle" : "ule"; break;
        case Tok::GreaterEqual: how = fl ? "oge" : sg ? "sge" : "uge"; break;
        default: return fail(e, "a comparison operator not generated yet");
    }
    ensure_block(e);
    Val v = {};
    v.type = type;
    v.scalar = Scalar{kBool, 8, false};
    v.text = temp_name(e);
    putf(e->out, "  %.*s = %s %s %s %.*s, %.*s\n", S(v.text), fl ? "fcmp" : "icmp", how, reg_type(sc), S(x), S(y));
    return v;
}

// An expression as a condition: one bit.
Str condition(Emit* e, u32 node) {
    Val v = expr(e, node);
    if (e->why != nullptr) return Str{};
    if (v.is_lvalue && v.scalar.kind == kNone && canonical_type(e->s, v.type).kind == TypeKind::Record) {
        // An object as a condition: its conversion function, an explicit one too ("explicit operator bool").
        v = through_conversion(e, v, true);
    } else if (v.is_lvalue) {
        v = load(e, v);
    }
    if (e->why != nullptr) return Str{};
    return to_scalar(e, v, Scalar{kBool, 8, false}, false);
}

// "a && b" and "a || b": the right operand is evaluated only if the left does not decide.
Val logical(Emit* e, const Node& n, bool is_and, QualType type) {
    Str left = condition(e, n.first);
    if (e->why != nullptr) return Val{};
    u32 from = e->block;
    u32 right_label = e->labels++;
    u32 end_label = e->labels++;
    branch_if(e, left, is_and ? right_label : end_label, is_and ? end_label : right_label);
    begin_block(e, right_label);
    ++e->conditional;
    Str right = condition(e, n.last);
    --e->conditional;
    if (e->why != nullptr) return Val{};
    u32 right_end = e->block;
    begin_block(e, end_label);
    Val v = {};
    v.type = type;
    v.scalar = Scalar{kBool, 8, false};
    v.text = temp_name(e);
    putf(e->out, "  %.*s = phi i1 [ %s, %%L%u ], [ %.*s, %%L%u ]\n", S(v.text), is_and ? "false" : "true", from, S(right), right_end);
    return v;
}

// Whether the node is an operator the program overloads: semantic analysis named a function.
bool is_overloaded(Emit* e, u32 node) {
    u32 decl = 0;
    u32 inst = 0;
    return body_callee(&e->typer, node, &decl, &inst);
}

Val binary_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type != 0 && is_overloaded(e, node)) return operator_call(e, node);
    // An operator function semantic analysis looked for and could not choose.
    switch (body_call_why(&e->typer, node)) {
        case kWhyNone: break;
        case kWhyArgument: return fail(e, "an operator with no type");
        case kWhyTemplate: return fail(e, "an operator function template whose arguments are not deduced");
        case kWhyConversion: return fail(e, "an operator decided by a conversion that is not judged");
        case kWhyAmbiguous: return fail(e, "an operator no candidate is the best for by the rules followed");
        case kWhyTooMany: return fail(e, "an operator with more candidates than are looked at");
        default: return fail(e, "an operator on objects whose function is not chosen");
    }
    Tok op = tok_at(s, n.tok).kind;
    if (op == Tok::AmpAmp || op == Tok::PipePipe) return logical(e, n, op == Tok::AmpAmp, typed.type);
    if ((op == Tok::ArrowStar || op == Tok::PeriodStar) && typed.type != 0) {
        // "o.*m" and "p->*m" of a pointer to a data member: the member at the offset it holds,
        // in the part of the object that is of the class it names.
        Expr held = body_expr(&e->typer, n.last);
        const Type mc = held.type != 0 ? canonical_type(s, held.type) : Type{};
        if (mc.kind != TypeKind::MemberPointer || canonical_type(s, mc.a).kind == TypeKind::Function || scalar_of(s, held.type).kind != kInt) {
            return fail(e, "a pointer to a member of this kind");
        }
        Val object = op == Tok::ArrowStar ? rvalue(e, n.first) : expr(e, n.first);
        if (e->why != nullptr) return Val{};
        QualType object_class = object.type;
        if (op == Tok::ArrowStar) {
            if (canonical_type(s, object.type).kind != TypeKind::Pointer) return fail(e, "->* on something that is not a pointer");
            object_class = canonical_type(s, object.type).a;
        } else if (!object.is_lvalue) {
            return fail(e, ".* on a temporary");
        }
        u64 base_offset = 0;
        bool down = false;
        if (!class_offset(s, canonical(s, object_class) & ~kQualMask, canonical(s, mc.b) & ~kQualMask, &base_offset, &down) || down) {
            return fail(e, "a pointer to a member of a base whose place is not known");
        }
        Str base = offset_address(e, object.text, base_offset);
        Val offset = rvalue(e, n.last);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Str wide = temp_name(e);
        Str place = temp_name(e);
        putf(e->out, "  %.*s = sext i32 %.*s to i64\n", S(wide), S(offset.text));
        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(place), S(base), S(wide));
        Val member = {};
        member.text = place;
        member.type = typed.type;
        member.scalar = scalar_of(s, typed.type);
        member.is_lvalue = true;
        return member;
    }
    Val a = rvalue(e, n.first);
    Val b = rvalue(e, n.last);
    if (e->why != nullptr) return Val{};
    if ((op == Tok::EqualEqual || op == Tok::ExclaimEqual) && a.type != 0 && b.type != 0) {
        // A pointer to a data member compared with null: with -1.
        bool a_member = canonical_type(s, a.type).kind == TypeKind::MemberPointer && a.scalar.kind == kInt;
        bool b_member = canonical_type(s, b.type).kind == TypeKind::MemberPointer && b.scalar.kind == kInt;
        if (a_member && !b_member) b = convert(e, b, a.type & ~kQualMask, false);
        if (b_member && !a_member) a = convert(e, a, b.type & ~kQualMask, false);
        if (e->why != nullptr) return Val{};
        if (a.scalar.kind == kPair || b.scalar.kind == kPair) {
            // Two pointers to member functions: the same function, and either null or with the
            // same adjustment.
            QualType common = a.scalar.kind == kPair ? a.type & ~kQualMask : b.type & ~kQualMask;
            Str x = convert(e, a, common, false).text;
            Str y = convert(e, b, common, false).text;
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str fx = temp_name(e);
            Str fy = temp_name(e);
            Str ax = temp_name(e);
            Str ay = temp_name(e);
            Str same_function = temp_name(e);
            Str is_null = temp_name(e);
            Str same_adjust = temp_name(e);
            Str either = temp_name(e);
            Str equal = temp_name(e);
            putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 0\n", S(fx), S(x));
            putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 0\n", S(fy), S(y));
            putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 1\n", S(ax), S(x));
            putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 1\n", S(ay), S(y));
            putf(e->out, "  %.*s = icmp eq ptr %.*s, %.*s\n", S(same_function), S(fx), S(fy));
            putf(e->out, "  %.*s = icmp eq ptr %.*s, null\n", S(is_null), S(fx));
            putf(e->out, "  %.*s = icmp eq i32 %.*s, %.*s\n", S(same_adjust), S(ax), S(ay));
            putf(e->out, "  %.*s = or i1 %.*s, %.*s\n", S(either), S(is_null), S(same_adjust));
            putf(e->out, "  %.*s = and i1 %.*s, %.*s\n", S(equal), S(same_function), S(either));
            Val result = {};
            result.type = type_builtin(s, Builtin::Bool);
            result.scalar = Scalar{kBool, 1, false};
            result.text = equal;
            if (op == Tok::ExclaimEqual) {
                result.text = temp_name(e);
                putf(e->out, "  %.*s = xor i1 %.*s, true\n", S(result.text), S(equal));
            } else if (op != Tok::EqualEqual) {
                return fail(e, "an ordering of pointers to member functions");
            }
            return convert(e, result, typed.type, false);
        }
    }
    switch (op) {
        case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual:
            return comparison(e, op, a, b, typed.type);
        case Tok::Spaceship: {
            // "a <=> b" of whole numbers or pointers: a std::strong_ordering, which is one
            // signed byte: -1, 0 or 1.
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            if (canonical_type(s, typed.type).kind != TypeKind::Record || !sema_size_align(s, typed.type, &size, &align, &why) || size != 1) {
                return fail(e, "a three-way comparison that gives this type");
            }
            bool pointers = a.scalar.kind == kPointer && b.scalar.kind == kPointer;
            if (!pointers && (a.scalar.kind != kInt || b.scalar.kind != kInt)) return fail(e, "a three-way comparison of these");
            Scalar sc = pointers ? Scalar{kPointer, 64, false} : common_scalar(a.scalar, b.scalar);
            Str x = to_scalar(e, a, sc, false);
            Str y = to_scalar(e, b, sc, false);
            if (e->why != nullptr) return Val{};
            bool sg = sc.kind == kInt && sc.is_signed;
            ensure_block(e);
            Str less = temp_name(e);
            Str greater = temp_name(e);
            Str less_byte = temp_name(e);
            Str greater_byte = temp_name(e);
            Str order = temp_name(e);
            putf(e->out, "  %.*s = icmp %s %s %.*s, %.*s\n", S(less), sg ? "slt" : "ult", reg_type(sc), S(x), S(y));
            putf(e->out, "  %.*s = icmp %s %s %.*s, %.*s\n", S(greater), sg ? "sgt" : "ugt", reg_type(sc), S(x), S(y));
            putf(e->out, "  %.*s = zext i1 %.*s to i8\n", S(less_byte), S(less));
            putf(e->out, "  %.*s = zext i1 %.*s to i8\n", S(greater_byte), S(greater));
            putf(e->out, "  %.*s = sub i8 %.*s, %.*s\n", S(order), S(greater_byte), S(less_byte));
            Val made = {};
            made.text = e->into.len != 0 ? e->into : temp_slot(e, 1, 1);
            made.type = typed.type & ~kQualMask;
            made.is_lvalue = true;
            putf(e->out, "  store i8 %.*s, ptr %.*s, align 1\n", S(order), S(made.text));
            return made;
        }
        default: break;
    }
    Scalar made = {};
    Val v = {};
    v.text = binary_arithmetic(e, op, a, b, &made);
    v.scalar = made;
    v.type = typed.type;
    if (e->why != nullptr) return Val{};
    // What was worked out here must be what semantic analysis says the expression is.
    Scalar want = scalar_of(s, typed.type);
    if (want.kind != made.kind || want.bits != made.bits || want.lanes != made.lanes) return fail(e, "an operator whose type is not the operands' common type");
    v.scalar = want;
    return v;
}

Tok compound_operator(Tok op) {
    switch (op) {
        case Tok::PlusEqual: return Tok::Plus;
        case Tok::MinusEqual: return Tok::Minus;
        case Tok::StarEqual: return Tok::Star;
        case Tok::SlashEqual: return Tok::Slash;
        case Tok::PercentEqual: return Tok::Percent;
        case Tok::AmpEqual: return Tok::Amp;
        case Tok::PipeEqual: return Tok::Pipe;
        case Tok::CaretEqual: return Tok::Caret;
        case Tok::LessLessEqual: return Tok::LessLess;
        case Tok::GreaterGreaterEqual: return Tok::GreaterGreater;
        default: return Tok::Eof;
    }
}

Str converted_for_reference(Emit* e, u32 arg, QualType to);

Val assign_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    if (body_expr(&e->typer, node).type == 0) return fail(e, "an assignment with no type");
    {
        // An operator= declared "= default" is the one the class would have had anyway: the
        // object is copied as one with none declared is.
        u32 chosen = 0;
        u32 chosen_inst = 0;
        bool by_function = body_callee(&e->typer, node, &chosen, &chosen_inst);
        const DeclSyntax* cx = by_function ? syntax_or_null(s, member_declaration(s, chosen, chosen_inst)) : nullptr;
        bool defaulted = cx != nullptr && (cx->extra & kSyntaxDefaulted) != 0;
        if (by_function && !defaulted) return operator_call(e, node);
        if (defaulted) {
            // (One that moves, for a class whose members are moved by functions of their
            // own, is not generated yet: the members would be copied.)
            QualType chosen_type = decl_type(s, chosen, chosen_inst);
            const Type ft = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
            bool moves = ft.kind == TypeKind::Function && ft.c == 1 && canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
            Expr to = body_expr(&e->typer, n.first);
            Expr given = body_expr(&e->typer, n.last);
            const RecordLayout* layout = to.type != 0 ? plain_layout(s, to.type) : nullptr;
            if (moves && layout != nullptr && !bytes_class(s, layout, 0) && given.type != 0 &&
                canonical(s, given.type & ~kQualMask) == canonical(s, to.type & ~kQualMask)) {
                // One that moves: base by base and member by member, each by its own
                // function that moves if it has one.
                Val from = expr(e, n.last);
                Val left = expr(e, n.first);
                if (e->why != nullptr) return Val{};
                if (!from.is_lvalue || !left.is_lvalue) return fail(e, "an assignment of an object from something that is not one of its class");
                e->moving = true;
                copy_bytes(e, left.text, from.text, plain_layout(s, to.type), true);
                e->moving = false;
                return left;
            }
            if (moves && layout != nullptr && !bytes_class(s, layout, 0) && given.type != 0) {
                // (From something else the class is made from: a temporary of the class, moved from.)
                Str converted = converted_for_reference(e, n.last, to.type);
                if (e->why != nullptr) return Val{};
                if (converted.len != 0) {
                    Val left = expr(e, n.first);
                    if (e->why != nullptr) return Val{};
                    if (!left.is_lvalue) return fail(e, "an assignment to this");
                    e->moving = true;
                    copy_bytes(e, left.text, converted, plain_layout(s, to.type), true);
                    e->moving = false;
                    return left;
                }
            }
            if (moves && layout != nullptr && !bytes_class(s, layout, 0) && s->p->nodes.data[n.last].kind == NodeKind::InitList) {
                // ("x = {a, b}": a temporary of the class made from the list, moved from.)
                Str made = temp_slot(e, layout->size, layout->align);
                if (e->why != nullptr) return Val{};
                construct_into(e, to.type & ~kQualMask, n.last, true, made);
                if (e->why != nullptr) return Val{};
                push_temp(e, made, to.type & ~kQualMask);
                Val left = expr(e, n.first);
                if (e->why != nullptr) return Val{};
                if (!left.is_lvalue) return fail(e, "an assignment to this");
                e->moving = true;
                copy_bytes(e, left.text, made, layout, true);
                e->moving = false;
                return left;
            }
            if (moves && (layout == nullptr || !bytes_class(s, layout, 0))) return fail(e, "a move assignment that is defaulted, of a class that is not plain bytes");
        }
    }
    Tok op = tok_at(s, n.tok).kind;
    {
        // An object of a plain class is copied whole.
        Expr to = body_expr(&e->typer, n.first);
        // (Or its part of a base whose operator= it brings in, "using Base::operator=;",
        // assigned an object of that base: the assignment is of the base's type.)
        u64 part_at = 0;
        bool to_part = false;
        Expr assigned = op == Tok::Equal && to.type != 0 ? body_expr(&e->typer, node) : Expr{};
        if (assigned.type != 0 && canonical_type(s, assigned.type).kind == TypeKind::Record && canonical(s, assigned.type & ~kQualMask) != canonical(s, to.type & ~kQualMask)) {
            bool down = false;
            if (!class_offset(s, to.type & ~kQualMask, assigned.type & ~kQualMask, &part_at, &down) || down || in_virtual_base(s, to.type & ~kQualMask, assigned.type & ~kQualMask)) {
                return fail(e, "an assignment to an object of a class from its base's operator= that is not at a known place");
            }
            to.type = assigned.type & ~kQualMask;
            to_part = true;
        }
        const RecordLayout* layout = op == Tok::Equal && to.type != 0 ? plain_layout(s, to.type) : nullptr;
        if (layout != nullptr) {
            if (e->s->p->nodes.data[n.last].kind == NodeKind::InitList) {
                // "x = {a, b}": a temporary of the class made from the list, and that is copied.
                Str made = temp_slot(e, layout->size, layout->align);
                if (e->why != nullptr) return Val{};
                construct_into(e, to.type & ~kQualMask, n.last, true, made);
                if (e->why != nullptr) return Val{};
                push_temp(e, made, to.type & ~kQualMask);
                Val target = expr(e, n.first);
                if (e->why != nullptr) return Val{};
                if (!target.is_lvalue) return fail(e, "an assignment to this");
                if (part_at != 0) target.text = offset_address(e, target.text, part_at);
                copy_bytes(e, target.text, made, plain_layout(s, to.type), true);
                return target;
            }
            // (From something else its class can be made from, "Type = Name": a temporary of
            // the class is made from it, and that is copied.)
            Str converted = converted_for_reference(e, n.last, to.type);
            if (e->why != nullptr) return Val{};
            if (converted.len != 0) {
                Val target = expr(e, n.first);
                if (e->why != nullptr) return Val{};
                if (!target.is_lvalue) return fail(e, "an assignment to this");
                if (part_at != 0) target.text = offset_address(e, target.text, part_at);
                e->moving = body_assignment_moves(&e->typer, node);
                copy_bytes(e, target.text, converted, layout, true);
                e->moving = false;
                return target;
            }
            Val from = expr(e, n.last);
            Val left = expr(e, n.first);
            if (e->why != nullptr) return Val{};
            if (to_part) {
                if (part_at != 0) left.text = offset_address(e, left.text, part_at);
                left.type = to.type;
            }
            u64 base_at = 0;
            bool down = false;
            if (from.is_lvalue && left.is_lvalue && canonical(s, from.type & ~kQualMask) != canonical(s, left.type & ~kQualMask) &&
                canonical_type(s, from.type).kind == TypeKind::Record && class_offset(s, from.type & ~kQualMask, left.type & ~kQualMask, &base_at, &down) && !down) {
                // From an object of a class derived from it ("Location = Item.Location", a
                // Chaos::TVector into its base FVector): that object's part of the class.
                from.text = offset_address(e, from.text, base_at);
                from.type = left.type & ~kQualMask;
            }
            if (!from.is_lvalue || !left.is_lvalue || canonical(s, from.type & ~kQualMask) != canonical(s, left.type & ~kQualMask)) {
                return fail(e, "an assignment of an object from something that is not one of its class");
            }
            // (What is not an lvalue is moved, where the class is given an operator= that
            // moves: each member by its own function that moves, if it has one.)
            e->moving = body_assignment_moves(&e->typer, node);
            copy_bytes(e, left.text, from.text, layout, true);
            e->moving = false;
            return left;
        }
    }
    Val right = op == Tok::Equal ? rvalue_for(e, n.last, body_expr(&e->typer, n.first).type) : rvalue(e, n.last);
    Val left = expr(e, n.first);
    if (e->why != nullptr) return Val{};
    if (!left.is_lvalue || left.scalar.kind == kNone) return fail(e, "an assignment to this");
    Val value = {};
    if (op == Tok::Equal) {
        value = convert(e, right, left.type & ~kQualMask, false);
    } else {
        Tok inner = compound_operator(op);
        if (inner == Tok::Eof) return fail(e, "an assignment operator not generated yet");
        Val current = load(e, left);
        Scalar made = {};
        Val computed = {};
        computed.text = binary_arithmetic(e, inner, current, right, &made);
        computed.scalar = made;
        if (e->why != nullptr) return Val{};
        value = convert(e, computed, left.type & ~kQualMask, false);
    }
    store_in(e, value, left);
    return left;
}

// ++ and --, before or after: the new value is stored, and `*old` is the value before.
Val increment(Emit* e, u32 operand, bool up, Val* old) {
    Val left = expr(e, operand);
    if (e->why != nullptr) return Val{};
    if (!left.is_lvalue) return fail(e, "an increment of this");
    Val current = load(e, left);
    if (e->why != nullptr) return Val{};
    *old = current;
    Val next = current;
    Scalar sc = current.scalar;
    ensure_block(e);
    if (sc.kind == kPointer) {
        Val one = {};
        one.text = str_lit("1");
        one.scalar = Scalar{kInt, 64, true};
        next.text = pointer_add(e, current, one, !up);
    } else if (sc.kind == kInt) {
        next.text = temp_name(e);
        // What is narrower than int is promoted, added to and brought back: it wraps.
        const char* wrap = sc.is_signed && sc.bits >= 32 ? " nsw" : "";
        putf(e->out, "  %.*s = add%s %s %.*s, %s\n", S(next.text), wrap, reg_type(sc), S(current.text), up ? "1" : "-1");
    } else if (sc.kind == kFloat) {
        next.text = temp_name(e);
        putf(e->out, "  %.*s = fadd %s %.*s, %s\n", S(next.text), reg_type(sc), S(current.text), up ? "1.0" : "-1.0");
    } else {
        return fail(e, "an increment of this type");
    }
    store_in(e, next, left);
    return left;
}

Val unary_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "an operator with no type");
    if (is_overloaded(e, node)) return operator_call(e, node);
    Tok op = tok_at(s, n.tok).kind;
    Val v = {};
    v.type = typed.type;
    v.scalar = scalar_of(s, typed.type);
    if (op == Tok::Plus) {
        // "+lambda": the pointer to the function it converts to.
        Expr operand = body_expr(&e->typer, n.first);
        if (operand.type != 0 && canonical_type(s, operand.type).kind == TypeKind::Closure) return closure_pointer(e, n.first, typed.type);
    }
    switch (op) {
        case Tok::PlusPlus:
        case Tok::MinusMinus: {
            Val old = {};
            return increment(e, n.first, op == Tok::PlusPlus, &old);
        }
        case Tok::Star: {
            Val pointer = rvalue(e, n.first);
            if (e->why != nullptr) return Val{};
            if (pointer.scalar.kind != kPointer) return fail(e, "an indirection through this");
            // (Through a pointer to a function: the function, whose address the pointer is.)
            v.text = pointer.text;
            v.is_lvalue = true;
            return v;
        }
        case Tok::Amp: {
            {
                Expr whole = body_expr(&e->typer, node);
                if (whole.type != 0 && canonical_type(e->s, whole.type).kind == TypeKind::MemberPointer) {
                    Val member = member_pointer_value(e, node, whole.type);
                    member.is_lvalue = false;
                    return member;
                }
            }
            Val object = expr(e, n.first);
            if (e->why != nullptr) return Val{};
            {
                // "&f": a function's name is its address already.
                u32 named = n.first;
                while (e->s->p->nodes.data[named].kind == NodeKind::Paren && e->s->p->nodes.data[named].first != 0) named = e->s->p->nodes.data[named].first;
                u32 decl = 0;
                u32 inst = 0;
                if (!object.is_lvalue && object.scalar.kind == kPointer && e->s->p->nodes.data[named].kind == NodeKind::Name && body_name(&e->typer, named, &decl, &inst) &&
                    (e->s->p->decls.data[decl].kind == DeclKind::Function || e->s->p->decls.data[decl].kind == DeclKind::FunctionTemplate)) {
                    v.text = object.text;
                    return v;
                }
            }
            if (!object.is_lvalue || object.bit_width != 0) return fail(e, "the address of this");
            v.text = object.text;
            return v;
        }
        case Tok::Exclaim: {
            Str bit = condition(e, n.first);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = xor i1 %.*s, true\n", S(v.text), S(bit));
            return v;
        }
        case Tok::Plus:
        case Tok::Minus:
        case Tok::Tilde: {
            Val operand = rvalue(e, n.first);
            if (e->why != nullptr) return Val{};
            if (op == Tok::Plus && operand.scalar.kind == kPointer && v.scalar.kind == kPointer) {
                // "+p", and "+a" of an array, which is its first element's address.
                v.text = operand.text;
                return v;
            }
            if (v.scalar.kind == kVector && operand.scalar.kind == kVector && operand.scalar.lanes == v.scalar.lanes && operand.scalar.bits == v.scalar.bits &&
                operand.scalar.lane_float == v.scalar.lane_float) {
                // A vector, element by element.
                if (op == Tok::Plus) {
                    v.text = operand.text;
                    return v;
                }
                ensure_block(e);
                v.text = temp_name(e);
                const char* ty = reg_type(v.scalar);
                if (op == Tok::Minus && v.scalar.lane_float) {
                    putf(e->out, "  %.*s = fneg %s %.*s\n", S(v.text), ty, S(operand.text));
                } else if (op == Tok::Minus) {
                    putf(e->out, "  %.*s = sub %s zeroinitializer, %.*s\n", S(v.text), ty, S(operand.text));
                } else if (v.scalar.lane_float) {
                    return fail(e, "a complement of this type");
                } else {
                    putf(e->out, "  %.*s = xor %s %.*s, splat (i%u -1)\n", S(v.text), ty, S(operand.text), static_cast<unsigned>(v.scalar.bits));
                }
                return v;
            }
            if (v.scalar.kind != kInt && v.scalar.kind != kFloat) return fail(e, "a unary operator on this type");
            Str x = to_scalar(e, operand, v.scalar, false);
            if (e->why != nullptr) return Val{};
            if (op == Tok::Plus) {
                v.text = x;
                return v;
            }
            ensure_block(e);
            v.text = temp_name(e);
            if (op == Tok::Tilde) {
                if (v.scalar.kind != kInt) return fail(e, "a complement of this type");
                putf(e->out, "  %.*s = xor %s %.*s, -1\n", S(v.text), reg_type(v.scalar), S(x));
            } else if (v.scalar.kind == kFloat) {
                putf(e->out, "  %.*s = fneg %s %.*s\n", S(v.text), reg_type(v.scalar), S(x));
            } else {
                putf(e->out, "  %.*s = sub%s %s 0, %.*s\n", S(v.text), v.scalar.is_signed ? " nsw" : "", reg_type(v.scalar), S(x));
            }
            return v;
        }
        default: return fail(e, "a unary operator not generated yet");
    }
}

Val conditional_expr(Emit* e, u32 node) { return conditional_made(e, node, Str{}); }

// Whether "x, y" is a call of an operator function, rather than the built-in comma. (Not
// decided: as if it were.)
bool comma_is_function(Emit* e, const Expr& left, const Expr& right) {
    Expr operands[2] = {left, right};
    OverloadResult r = resolve_operator(e->s, e->typer.function, kNameOperatorTok + static_cast<u32>(Tok::Comma), operands, 2, false);
    return r.kind != Overload::None;
}

// "(... && x)", "(x || ...)", "(a && ... && x)": the elements one after another, written first
// evaluated first whichever side the "..." is on, until one decides the whole. Over no elements,
// true for "&&" and false for "||". (Of objects whose "&&" is a function: not followed.)
Val logical_fold(Emit* e, const FoldUse& f, bool is_and) {
    Sema* s = e->s;
    u32 count = f.use.count + (f.first != 0 ? 1 : 0);
    Val v = {};
    v.type = type_builtin(s, Builtin::Bool);
    v.scalar = Scalar{kBool, 8, false};
    if (count == 0) {
        v.text = is_and ? str_lit("true") : str_lit("false");
        return v;
    }
    u32 end_label = e->labels++;
    u32* from = push_array<u32>(e->scratch, count);
    Str last = {};
    u32 raised = 0;
    for (u32 k = 0; k < count && e->why == nullptr; ++k) {
        // (The operand written alone, before the elements or after them.)
        bool alone = f.first != 0 && (f.left ? k == 0 : k == count - 1);
        u32 element = f.first != 0 && f.left ? k - 1 : k;
        u32 before = alone ? 0 : body_pack_begin(&e->typer, f.use, element);
        u32 node = alone ? f.first : f.pattern;
        Expr typed = body_expr(&e->typer, node);
        if (typed.type == 0) {
            fail(e, "a fold over something with no type");
        } else if (canonical_type(s, typed.type).kind == TypeKind::Record) {
            Expr operands[2] = {typed, typed};
            OverloadResult r = resolve_operator(s, e->typer.function, kNameOperatorTok + static_cast<u32>(is_and ? Tok::AmpAmp : Tok::PipePipe), operands, 2, false);
            if (r.kind != Overload::None) fail(e, "a fold whose operator is a function for objects");
        }
        Str bit = e->why == nullptr ? condition(e, node) : Str{};
        if (!alone) body_pack_end(&e->typer, f.use, before);
        if (e->why != nullptr) break;
        from[k] = e->block;
        if (k + 1 == count) {
            last = bit;
            break;
        }
        u32 next = e->labels++;
        branch_if(e, bit, is_and ? next : end_label, is_and ? end_label : next);
        begin_block(e, next);
        ++e->conditional;
        ++raised;
    }
    e->conditional -= raised;
    if (e->why != nullptr) return Val{};
    begin_block(e, end_label);
    v.text = temp_name(e);
    putf(e->out, "  %.*s = phi i1 ", S(v.text));
    for (u32 k = 0; k + 1 < count; ++k) putf(e->out, "[ %s, %%L%u ], ", is_and ? "false" : "true", from[k]);
    putf(e->out, "[ %.*s, %%L%u ]\n", S(last), from[count - 1]);
    return v;
}

// A fold expression: the pattern once for each element of its packs. With a comma between,
// one after another; with an operator that is a function for them, a call for each, what is
// made so far on the left.
Val fold_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    FoldUse f = {};
    if (!body_fold_use(&e->typer, node, &f)) return fail(e, "a fold over packs whose elements are not known");
    Tok op = static_cast<Tok>(s->p->nodes.data[node].op);
    Val made = {};
    made.type = type_builtin(s, Builtin::Void);
    made.scalar = Scalar{kVoid, 0, false};
    if (op == Tok::Comma) {
        // The built-in comma, unless an operator function takes some two of the operands: then
        // not followed. (Over objects, each operand's type is looked at with every other's.)
        u32 count = f.use.count + (f.first != 0 ? 1 : 0);
        Expr* typed = push_array<Expr>(e->scratch, count != 0 ? count : 1);
        for (u32 k = 0; k < count; ++k) {
            bool alone = f.first != 0 && k == f.use.count;
            u32 before = alone ? 0 : body_pack_begin(&e->typer, f.use, k);
            typed[k] = body_expr(&e->typer, alone ? f.first : f.pattern);
            if (!alone) body_pack_end(&e->typer, f.use, before);
            if (typed[k].type == 0) return fail(e, "a fold over something with no type");
        }
        for (u32 a = 0; a < count; ++a) {
            for (u32 b = 0; b < count; ++b) {
                TypeKind ka = canonical_type(s, typed[a].type).kind;
                TypeKind kb = canonical_type(s, typed[b].type).kind;
                bool objects = ka == TypeKind::Record || ka == TypeKind::Enum || kb == TypeKind::Record || kb == TypeKind::Enum;
                if (objects && comma_is_function(e, typed[a], typed[b])) return fail(e, "a fold with a comma whose operator is a function");
            }
        }
        // (Written first is evaluated first, whichever side the "..." is on.)
        if (f.first != 0 && f.left) made = expr(e, f.first);
        for (u32 i = 0; i < f.use.count && e->why == nullptr; ++i) {
            u32 before = body_pack_begin(&e->typer, f.use, i);
            made = expr(e, f.pattern);
            body_pack_end(&e->typer, f.use, before);
        }
        if (f.first != 0 && !f.left && e->why == nullptr) made = expr(e, f.first);
        return e->why != nullptr ? Val{} : made;
    }
    if (op == Tok::AmpAmp || op == Tok::PipePipe) return logical_fold(e, f, op == Tok::AmpAmp);
    // ("(Counts + ...)": from the right, which for whole numbers all of one type and an
    // operator that groups either way is the same as from the left.)
    bool right = !f.left;
    if (right && op != Tok::Plus && op != Tok::Star && op != Tok::Amp && op != Tok::Pipe && op != Tok::Caret) return fail(e, "a fold of this form");
    QualType right_type = 0;
    if (f.first == 0 && f.use.count == 0) return fail(e, "a fold over no elements");
    Expr so_far = {};
    if (f.first != 0) {
        so_far = body_expr(&e->typer, f.first);
        made = expr(e, f.first);
    }
    for (u32 i = 0; i < f.use.count && e->why == nullptr; ++i) {
        u32 before = body_pack_begin(&e->typer, f.use, i);
        Expr typed = body_expr(&e->typer, f.pattern);
        Val one = expr(e, f.pattern);
        body_pack_end(&e->typer, f.use, before);
        if (e->why != nullptr) return Val{};
        if (right) {
            const Type rt = typed.type != 0 ? canonical_type(s, typed.type) : Type{};
            QualType plain = typed.type != 0 ? canonical(s, typed.type) & ~kQualMask : 0;
            if (rt.kind != TypeKind::Builtin || !builtin_is_integer(rt.builtin) || (right_type != 0 && plain != right_type)) return fail(e, "a fold from the right of this kind");
            if (f.first != 0 && i == 0 && (canonical(s, so_far.type) & ~kQualMask) != plain) return fail(e, "a fold from the right of this kind");
            right_type = plain;
        }
        if (f.first == 0 && i == 0) {
            so_far = typed;
            made = one;
            continue;
        }
        if (so_far.type == 0 || typed.type == 0) return fail(e, "a fold over something with no type");
        TypeKind kinds[2] = {canonical_type(s, so_far.type).kind, canonical_type(s, typed.type).kind};
        bool arith = op == Tok::Plus || op == Tok::Minus || op == Tok::Star || op == Tok::Slash || op == Tok::Percent || op == Tok::Amp || op == Tok::Pipe ||
                     op == Tok::Caret;
        if (arith && kinds[0] == TypeKind::Builtin && kinds[1] == TypeKind::Builtin) {
            // Numbers: the built-in operator, in the type of the two promoted, as "a op b" is.
            Expr operands[2] = {so_far, typed};
            Expr result = expr_operator_builtin(s, op, operands);
            Scalar sc = result.type != 0 ? scalar_of(s, result.type) : Scalar{};
            if (sc.kind != kInt && sc.kind != kFloat) return fail(e, "a fold of numbers of this type");
            Val a = made.is_lvalue ? load(e, made) : made;
            Val b = one.is_lvalue ? load(e, one) : one;
            Str x = to_scalar(e, a, sc, false);
            Str y = to_scalar(e, b, sc, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Val v = {};
            v.type = result.type;
            v.scalar = sc;
            v.text = arithmetic(e, op, sc, x, y);
            made = v;
            so_far = result;
            continue;
        }
        Expr operands[2] = {so_far, typed};
        OverloadResult r = resolve_operator(s, e->typer.function, kNameOperatorTok + static_cast<u32>(op), operands, 2, false);
        if (r.kind != Overload::Chosen || r.decl == 0 || r.reversed || r.value.type == 0) return fail(e, "a fold whose operator is not a function chosen for its operands");
        Val given[2] = {made, one};
        made = call_given(e, node, r.decl, r.inst, r.value.type, given, 2, Str{});
        so_far = r.value;
    }
    return e->why != nullptr ? Val{} : made;
}

// (`into`: where the object it makes is wanted, if somewhere; else in a temporary.)
Val conditional_made(Emit* e, u32 node, Str into) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a conditional with no type");
    u32 first = n.first;
    u32 second = first != 0 ? s->p->nodes.data[first].next : 0;
    u32 third = second != 0 ? s->p->nodes.data[second].next : 0;
    if (third == 0) return fail(e, "a conditional without its middle operand");
    Scalar sc = scalar_of(s, typed.type);
    bool is_lvalue = typed.category == kLvalue;
    // An object of a plain class: one of two objects where both operands are lvalues, else
    // made in a temporary slot by whichever operand is chosen.
    const RecordLayout* layout = sc.kind == kNone ? plain_layout(s, typed.type) : nullptr;
    // (Of two arrays that are lvalues, one of them.)
    bool one_of_two_arrays = is_lvalue && canonical_type(s, typed.type).kind == TypeKind::Array;
    // (Of two functions, "c ? AddFunc : SubtractFunc", one of them: its address, the value a
    // function's name is.)
    bool one_of_two_functions = is_lvalue && canonical_type(s, typed.type).kind == TypeKind::Function;
    if (one_of_two_functions) {
        is_lvalue = false;
        typed.type = type_pointer(s, canonical(s, typed.type) & ~kQualMask);
        sc = Scalar{kPointer, 64, false};
    }
    if (sc.kind == kNone && layout == nullptr && !one_of_two_arrays) return fail(e, "a conditional of this type");
    Str made = {};
    if (layout != nullptr && !is_lvalue) made = into.len != 0 ? into : temp_slot(e, layout->size, layout->align);
    Str bit = condition(e, first);
    if (e->why != nullptr) return Val{};
    u32 yes = e->labels++;
    u32 no = e->labels++;
    u32 end = e->labels++;
    branch_if(e, bit, yes, no);
    Str values[2] = {};
    u32 from[2] = {};
    u32 operands[2] = {second, third};
    u32 labels[2] = {yes, no};
    ++e->conditional;
    for (u32 i = 0; i < 2; ++i) {
        begin_block(e, labels[i]);
        if (is_lvalue) {
            Val v = with_address(e, expr(e, operands[i]));
            if (e->why == nullptr && !v.is_lvalue) {
                // A constant, which has a value here and no place ("c ? x : kNone" where kNone
                // is a constexpr member): the value in a temporary of its own.
                if (v.scalar.kind == kNone || v.scalar.kind == kVoid || sc.kind == kNone) return fail(e, "a conditional whose operand is not an lvalue");
                Val held = convert(e, v, typed.type & ~kQualMask, false);
                if (e->why != nullptr) return Val{};
                u32 bytes = held.scalar.kind == kVector ? held.scalar.lanes * (held.scalar.bits / 8u) : scalar_align(held.scalar);
                Str holder = temp_slot(e, bytes, bytes);
                store(e, held, holder);
                v.text = holder;
            }
            values[i] = v.text;
        } else if (made.len != 0) {
            object_into(e, operands[i], made, typed.type & ~kQualMask);
        } else {
            Val v = rvalue(e, operands[i]);
            if (e->why == nullptr && sc.kind != kVoid && canonical_type(s, typed.type).kind == TypeKind::MemberPointer) {
                // (A null pointer constant on the other side, "c ? &T::m : 0": the null of a
                // pointer to a data member is -1.)
                values[i] = convert(e, v, typed.type & ~kQualMask, false).text;
            } else if (e->why == nullptr && sc.kind != kVoid) {
                values[i] = to_scalar(e, v, sc, false);
            }
        }
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        from[i] = e->block;
        branch(e, end);
    }
    --e->conditional;
    begin_block(e, end);
    Val v = {};
    v.type = typed.type;
    v.scalar = sc;
    v.is_lvalue = is_lvalue;
    if (sc.kind == kVoid) return v;
    if (made.len != 0) {
        // (Made on either path, so it is there to be destroyed whichever was taken.)
        v.text = made;
        v.is_lvalue = true;
        if (into.len == 0) push_temp(e, made, typed.type & ~kQualMask);
        return v;
    }
    v.text = temp_name(e);
    putf(e->out, "  %.*s = phi %s [ %.*s, %%L%u ], [ %.*s, %%L%u ]\n", S(v.text), is_lvalue ? "ptr" : reg_type(sc), S(values[0]), from[0],
         S(values[1]), from[1]);
    return v;
}

// A type as a function's parameter or result: written to the output. False if it cannot be.
// A bool is passed as a bit that fills its byte with zeros; a result says so before its type.
bool put_signature_type(Emit* e, QualType type, bool is_result) {
    Scalar sc = scalar_of(e->s, type);
    if (sc.kind == kNone) return false;
    if (sc.kind == kBool && is_result) put(e->out, str_lit("zeroext "));
    put(e->out, str_from_cstr(reg_type(sc)));
    if (sc.kind == kBool && !is_result) put(e->out, str_lit(" zeroext"));
    return true;
}

// The function a lambda that captures nothing converts to, "+[](int x) { ... }": a function of
// the lambda's own type ("lambda.N.invoke") that calls the lambda's function with no closure, as
// clang's __invoke does. The lambda written at `node` is made first. Its address, of `target`.
Val closure_pointer(Emit* e, u32 node, QualType target) {
    Sema* s = e->s;
    Module* m = e->m;
    Val object = expr(e, node);
    if (e->why != nullptr) return Val{};
    const Type c = object.type != 0 ? canonical_type(s, object.type) : Type{};
    if (c.kind != TypeKind::Closure) return fail(e, "a function pointer made from something that is not a closure");
    i32 index = -1;
    for (u32 i = 0; i < m->lambdas.count && index < 0; ++i) {
        const LambdaInfo& info = m->lambdas.data[i];
        if (info.node == c.a && info.inst == c.d && info.bind == c.b && !info.remote) index = static_cast<i32>(i);
    }
    if (index < 0) index = namespace_lambda(e, c);
    if (e->why != nullptr) return Val{};
    if (index < 0) {
        m->closure_elsewhere = true;
        return fail(e, "a function pointer made from a closure of a lambda written elsewhere");
    }
    const Type wanted_fn = canonical_type(s, target).kind == TypeKind::Pointer ? canonical_type(s, canonical_type(s, target).a) : Type{};
    if (m->lambdas.data[index].generic && m->lambdas.data[index].capture_count == 0 && wanted_fn.kind == TypeKind::Function && wanted_fn.c <= kMaxCallArgs) {
        // One with "auto" parameters: its function for the parameters of the function pointed to.
        Expr given[kMaxCallArgs] = {};
        for (u32 i = 0; i < wanted_fn.c; ++i) {
            QualType param = s->type_lists.data[wanted_fn.b + i];
            const Type pc = canonical_type(s, param);
            given[i].type = pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? pc.a : param;
            given[i].category = pc.kind == TypeKind::LValueRef ? kLvalue : pc.kind == TypeKind::RValueRef ? kXvalue : kPrvalue;
        }
        index = generic_lambda_for(e, static_cast<u32>(index), object.type, given, wanted_fn.c);
        if (index < 0) return Val{};
    }
    const LambdaInfo info = m->lambdas.data[index];
    // (Only one written "[]": it captures nothing, "this" included, whatever function it is in.)
    u32 open = s->p->nodes.data[c.a].tok;
    if (!info.emitted || info.generic || info.capture_count != 0 || !tok_is(s, open + 1, Tok::RSquare) || info.pack_param != 0) {
        return fail(e, "a function pointer made from a lambda that captures or has auto parameters");
    }
    const Type ft = canonical_type(s, info.fn_type);
    const Type wanted = canonical_type(s, target);
    if (wanted.kind != TypeKind::Pointer || (canonical(s, wanted.a) & ~kQualMask) != (canonical(s, info.fn_type) & ~kQualMask)) {
        return fail(e, "a lambda converted to a pointer to a function of another type");
    }
    if (!m->lambdas.data[index].invoker) {
        // define internal <result> @"lambda.N.invoke"(<sret>, <params>) { call @"lambda.N"(ptr null, ...) }
        Emit writer = {};
        writer.s = s;
        writer.m = m;
        writer.out = e->scratch;
        u64 text_at = arena_pos(e->scratch);
        Passing result = result_passing(m, s, ft.a, false);
        Str result_type = {};
        if (result.how == kPassBad) return fail(e, "a function that returns this type");
        put(e->scratch, str_lit("define internal "));
        u64 type_at = arena_pos(e->scratch);
        if (result.how == kPassScalar) {
            put_signature_type(&writer, ft.a, true);
        } else {
            put(e->scratch, str_from_cstr(result.how == kPassCoerced ? reg_type(result.scalar) : "void"));
        }
        result_type = Str{reinterpret_cast<const char*>(e->scratch->base) + type_at, arena_pos(e->scratch) - type_at};
        putf(e->scratch, " @\"lambda.%u.invoke\"(", info.number);
        bool first = true;
        if (result.how == kPassAddress) {
            putf(e->scratch, "ptr sret([%u x i8]) align %u %%ret", result.size, result.align);
            first = false;
        }
        for (u32 i = 0; i < ft.c; ++i) {
            Passing pass = param_passing(m, s, s->type_lists.data[ft.b + i]);
            if (pass.how == kPassBad) return fail(e, "a parameter of this type");
            if (!first) put(e->scratch, str_lit(", "));
            first = false;
            if (pass.how == kPassScalar) {
                put_signature_type(&writer, s->type_lists.data[ft.b + i], false);
            } else {
                put(e->scratch, str_from_cstr(pass.how == kPassAddress ? "ptr" : reg_type(pass.scalar)));
            }
            putf(e->scratch, " %%a%u", i);
        }
        put(e->scratch, str_lit(") {\nL0:\n  "));
        bool returns_value = result.how == kPassScalar || result.how == kPassCoerced;
        if (returns_value) put(e->scratch, str_lit("%r = "));
        putf(e->scratch, "call %.*s @\"lambda.%u\"(ptr null", S(result_type), info.number);
        if (result.how == kPassAddress) putf(e->scratch, ", ptr sret([%u x i8]) align %u %%ret", result.size, result.align);
        for (u32 i = 0; i < ft.c; ++i) {
            Passing pass = param_passing(m, s, s->type_lists.data[ft.b + i]);
            put(e->scratch, str_lit(", "));
            if (pass.how == kPassScalar) {
                put_signature_type(&writer, s->type_lists.data[ft.b + i], false);
            } else {
                put(e->scratch, str_from_cstr(pass.how == kPassAddress ? "ptr" : reg_type(pass.scalar)));
            }
            putf(e->scratch, " %%a%u", i);
        }
        if (returns_value) {
            putf(e->scratch, ")\n  ret %s %%r\n}\n\n", reg_type(result.how == kPassScalar ? scalar_of(s, ft.a) : result.scalar));
        } else {
            put(e->scratch, str_lit(")\n  ret void\n}\n\n"));
        }
        m->static_definitions.push(Str{reinterpret_cast<const char*>(e->scratch->base) + text_at, arena_pos(e->scratch) - text_at});
        m->lambdas.data[index].invoker = true;
    }
    char* text = static_cast<char*>(arena_push(e->scratch, 32, 1));
    int len = std::snprintf(text, 32, "@\"lambda.%u.invoke\"", info.number);
    Val v = {};
    v.text = Str{text, static_cast<u64>(len)};
    v.type = canonical(s, target) & ~kQualMask;
    v.scalar = Scalar{kPointer, 64, false};
    return v;
}

// A reference to class `to` given the argument at `arg`, which is neither a `to` nor of a
// class derived from it: a temporary `to` is made from the argument, by the constructor or
// conversion function semantic analysis chooses, and that is what is referred to. Its
// address; empty if the argument is one the reference binds to as it is.
Str converted_for_reference(Emit* e, u32 arg, QualType to) {
    Sema* s = e->s;
    if (canonical_type(s, to).kind != TypeKind::Record) return Str{};
    Expr written = body_expr(&e->typer, arg);
    if (written.type == 0) return Str{};
    QualType from = canonical(s, written.type) & ~kQualMask;
    QualType target = canonical(s, to) & ~kQualMask;
    u64 offset = 0;
    bool down = false;
    if (from == target || (canonical_type(s, from).kind == TypeKind::Record && class_offset(s, from, target, &offset, &down) && !down)) return Str{};
    if (canonical_type(s, from).kind == TypeKind::Record) {
        // A base the place of which is not known (a virtual base): bound as it is, not copied
        // into a temporary, whose copy constructor would take it again.
        const Type fc = canonical_type(s, from);
        const Type tc = canonical_type(s, target);
        bool derived = false;
        Why why = Why::None;
        if (is_base_of(s, Entity{tc.a, tc.d}, Entity{fc.a, fc.d}, &derived, &why, 0) && derived) {
            // (Its place is read from the object's vbtable, "istream" bound to "ios_base&".)
            Val object = expr(e, arg);
            if (e->why != nullptr) return Str{};
            Str place = object.is_lvalue ? virtual_base_part(e, object.text, from, target) : Str{};
            if (place.len == 0 && e->why == nullptr) fail(e, "a reference bound to a base whose place is not known");
            return place;
        }
    }
    const RecordLayout* layout = plain_layout(s, target);
    if (layout == nullptr) {
        fail(e, "an object of a class that is not plain");
        return Str{};
    }
    Str holder = temp_slot(e, layout->size, layout->align);
    if (e->why != nullptr) return Str{};
    push_temp(e, holder, target);
    construct_into(e, target, arg, false, holder);
    return holder;
}

// A call of function `callee` for the expression at `node`, which is a Call or an overloaded
// operator. `object_node` is the expression a member function is called on ("a" of "a.f()" or
// "a + b", the pointer of "p->f()" with `arrow`), 0 for "this"; `arg_nodes` the arguments;
// `extra_zero` adds the int that tells "x++" from "++x".
Val emit_call(Emit* e, u32 node, u32 callee, u32 callee_inst, u32 object_node, bool arrow, const u32* arg_nodes, u32 arg_count, bool extra_zero,
              Str constructed = Str{}) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Str into = e->into;
    e->into = Str{};
    bool direct = e->direct;
    e->direct = false;
    bool part_call = e->part_call;
    e->part_call = false;
    // (A constructor is called for an object at `constructed`, not for an expression.)
    Expr typed = constructed.len != 0 || e->call_type != 0 ? Expr{} : body_expr(&e->typer, node);
    if (constructed.len == 0 && e->call_type == 0 && typed.type == 0) return fail(e, "a call with no type");
    const ClosureCall* closure = e->closure;
    e->closure = nullptr;
    Str leading = e->leading;
    e->leading = Str{};
    QualType call_type = e->call_type;
    const Val* given = e->call_given;
    u32 given_count = e->call_given_count;
    e->call_type = 0;
    e->call_given = nullptr;
    e->call_given_count = 0;
    if (call_type != 0) typed.type = call_type;
    const Decl& d = p->decls.data[callee];
    if (closure == nullptr && d.kind != DeclKind::Function) return fail(e, "a call of something that is not a function");
    // A member function that is not static is given the object's address first.
    Str object = {};
    bool has_object = false;
    bool is_virtual = false;
    u32 slot = 0;
    const Scope& home = home_scope(p, callee);
    if (closure != nullptr) {
        // A lambda's function is given its closure's address first.
        object = closure->object;
        has_object = !closure->pointer || closure->member;
    } else if (home.kind == ScopeKind::Class) {
        u32 declared = member_declaration(s, callee, callee_inst);
        if (d.name == kNameDestructor || (d.name == kNameConstructor && constructed.len == 0)) return fail(e, "a call of a constructor or a destructor");
        bool is_static = has_specifier(s, declared, Kw::static_) || d.name == kNameOperatorNew || d.name == kNameOperatorDelete ||
                         d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray;
        if (constructed.len != 0) {
            object = constructed;
            has_object = true;
        } else if (!is_static) {
            bool unknown = false;
            is_virtual = !direct && (function_facts(s, declared, class_instance(s, callee_inst), &unknown) & kFactVirtual) != 0;
            if (unknown) return fail(e, "a call of a function that may be virtual");
            u64 table_at = 0;
            if (is_virtual && !sema_vtable_place(s, declared, class_instance(s, callee_inst), &table_at, &slot)) {
                return fail(e, "a call of a virtual function whose slot is not known");
            }
            QualType cls = 0;
            if (object_node != 0 || given != nullptr) {
                if (given != nullptr && given_count == 0) return fail(e, "a call of a member function with no object");
                Val target = given != nullptr ? given[0] : arrow ? arrow_object(e, object_node) : expr(e, object_node);
                if (given != nullptr) {
                    ++given;
                    --given_count;
                }
                if (e->why != nullptr) return Val{};
                cls = target.type;
                if (arrow) {
                    const Type pc = canonical_type(s, target.type);
                    if (pc.kind != TypeKind::Pointer) return fail(e, "-> on something that is not a pointer");
                    cls = pc.a;
                } else if (!target.is_lvalue) {
                    return fail(e, "a member function called on a temporary");
                }
                object = target.text;
            } else {
                object = this_pointer(e);
                cls = e->this_class;
            }
            if (e->why != nullptr) return Val{};
            // The function may be a base's: "this" is then that part of the object.
            Why why = Why::None;
            const RecordLayout* layout = sema_type_layout(s, cls, &why);
            u64 offset = 0;
            // (Of a class template's instance: that instance among the bases, where the same
            // template may be a base more than once, "ParmBase<int, 0>, ParmBase<int, 1>".)
            u32 owner_instance = class_instance(s, callee_inst);
            const RecordLayout* owner_layout = owner_instance != 0 ? sema_type_layout(s, type_record(s, tag_key(s, home.owner), owner_instance), &why) : nullptr;
            bool placed = layout != nullptr && (owner_layout != nullptr ? base_layout_place(s, layout, owner_layout, &offset, 0) : base_place(s, layout, home.owner, &offset, 0));
            if (!placed && layout != nullptr) {
                // In a virtual base: its place is read from the object's vbtable, at the entry
                // for that base, from where the vbptr is.
                const RecordLayout* vbase = nullptr;
                u32 index = 0;
                if (vbase_place(s, layout, home.owner, owner_layout, &vbase, &index, &offset)) {
                    object = virtual_base_address(e, object, layout->vbptr_offset, index);
                    placed = true;
                }
            }
            if (!placed) {
                return fail(e, "a call of a member function of a base whose place is not known");
            }
            object = offset_address(e, object, offset);
            // (And of that part, where the function takes "this": the table its slot is in.)
            object = offset_address(e, object, is_virtual ? table_at : this_shift(s, callee, callee_inst));
            has_object = true;
        }
    } else if (home.kind != ScopeKind::Namespace && !(home.kind == ScopeKind::Block || home.kind == ScopeKind::Function)) {
        return fail(e, "a call of a local function");
    }
    // (A function declared in a block is the namespace's of that name: called as that one.)
    QualType fn_type = closure != nullptr ? closure->fn_type : decl_type(s, callee, callee_inst);
    if (fn_type == 0 || is_unresolved(s, fn_type)) return fail(e, "a call of a function with no type");
    Type ft = canonical_type(s, fn_type);
    // (A conversion function returns what it converts to, which its declaration's type does not say.)
    if (closure == nullptr && d.name == kNameConversion) ft.a = conversion_target(s, callee, callee_inst);
    if (ft.kind != TypeKind::Function) return fail(e, "a call of something that is not a function");
    Str name = closure != nullptr ? closure->name : is_virtual ? Str{} : mangled(e, callee, callee_inst);
    if (name.len == 0 && !is_virtual) return fail(e, "a call of a function with no mangled name yet");
    Passing result = result_passing(e->m, s, ft.a, closure != nullptr ? closure->with_this : has_object);
    if (constructed.len != 0) {
        // A constructor returns the object's address.
        result = Passing{};
        result.how = kPassScalar;
        result.scalar = Scalar{kPointer, 64, false};
    }
    if (result.how == kPassBad && closures_wanted(e, ft.a)) result = result_passing(e->m, s, ft.a, closure != nullptr ? closure->with_this : has_object);
    if (result.how == kPassBad) return fail(e, "a call of a function that returns this type");
    // The arguments, each as its parameter's type.
    Val args[kMaxCallArgs] = {};
    Passing passed[kMaxCallArgs] = {};
    u32 argc = 0;
    // An argument left out is its parameter's default, written where the function is declared.
    u32 all_args[kMaxCallArgs] = {};
    u32 all_count = 0;
    // ("pattern..." is an argument for each element of the packs it names.)
    u32 all_element[kMaxCallArgs] = {};  // + 1, for an argument that is an element
    u8 all_use[kMaxCallArgs] = {};       // + 1: which of `uses` it is of
    PackUse uses[4] = {};
    u32 use_count = 0;
    for (u32 at = 0; at < arg_count && all_count < kMaxCallArgs; ++at) {
        u32 written = arg_nodes[at];
        if (p->nodes.data[written].kind != NodeKind::Pack) {
            all_args[all_count++] = written;
            continue;
        }
        if (use_count == 4 || !body_pack_use(&e->typer, written, &uses[use_count])) return fail(e, "an argument that is a pack whose elements are not known");
        ++use_count;
        for (u32 k = 0; k < uses[use_count - 1].count && all_count < kMaxCallArgs; ++k) {
            all_args[all_count] = p->nodes.data[written].first;
            all_use[all_count] = static_cast<u8>(use_count);
            all_element[all_count] = k + 1;
            ++all_count;
        }
    }
    if (given != nullptr) all_count = given_count < kMaxCallArgs ? given_count : u32{kMaxCallArgs};  // (no nodes: the values are at hand)
    u32 written_count = all_count;
    u32 default_owner = 0;  // the declaration the defaults are written in: they are typed there
    if (leading.len != 0) {
        // The size an operator new is given, before the arguments written.
        if (ft.c == 0 || scalar_of(s, s->type_lists.data[ft.b]).kind != kInt || scalar_of(s, s->type_lists.data[ft.b]).bits != 64) {
            return fail(e, "an operator new whose first parameter is not a size");
        }
        passed[0] = param_passing(e->m, s, s->type_lists.data[ft.b]);
        args[0].text = leading;
        args[0].scalar = Scalar{kInt, 64, false};
        argc = 1;
    }
    // (An operator new's parameters are one ahead of what is written: the size comes first.)
    u32 ahead = argc;
    if (!extra_zero && (all_count == arg_count || use_count != 0 || given != nullptr) && all_count + ahead < ft.c && closure == nullptr) {
        // (The callee, its declaration in its class, its definition, and the other declarations
        // of it: the defaults may be written in a header's declaration and the call find the
        // definition, "bool f(int a, bool b = false);" then "bool f(int a, bool b) {...}".)
        u32 declarations[3 + 16] = {callee, member_declaration(s, callee, callee_inst), definition_of(s, callee, callee_inst)};
        u32 declaration_count = 3;
        if (callee_inst == 0) declaration_count += sema_redeclarations(s, callee, declarations + 3, 16);
        for (u32 at = all_count; at + ahead < ft.c && at < kMaxCallArgs; ++at) {
            u32 found = 0;
            for (u32 which = 0; which < declaration_count && found == 0; ++which) {
                u32 index = 0;
                for (u32 child = p->decls.data[declarations[which]].first_child; child != 0; child = p->decls.data[child].next) {
                    const Decl& pd = p->decls.data[child];
                    if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].owner != declarations[which]) continue;
                    if (index++ == at + ahead) found = pd.init;
                }
                if (found != 0) default_owner = declarations[which];
            }
            if (found == 0) break;
            all_args[all_count++] = found;
        }
    }
    Typer around = e->typer;
    u32 site_before = e->call_site;
    for (u32 at = 0; at < all_count; ++at) {
        u32 arg = all_args[at];
        if (argc == kMaxCallArgs) return fail(e, "a call with this many arguments");
        // (A default is an expression of where the function is declared, in the function's
        // instance: typed there, generated here.)
        if (at == written_count && default_owner != 0) {
            body_begin(s, &e->typer, default_owner, callee_inst);
            if (node != 0 && site_before == 0) {
                // (Where the call begins: the first token of what is called.)
                u32 begins = p->nodes.data[node].first != 0 ? p->nodes.data[node].first : node;
                for (u32 steps = 0; steps < 16 && p->nodes.data[begins].kind == NodeKind::Member && p->nodes.data[begins].first != 0; ++steps) begins = p->nodes.data[begins].first;
                const Node& bn = p->nodes.data[begins];
                e->call_site = bn.kind == NodeKind::Name && bn.extra != 0 && bn.extra < bn.tok ? bn.extra : bn.tok;
            }
        }
        // (Values given for the first arguments, "{a, b}"'s list for a constructor from one; the
        // defaults after them are written.)
        const Val* given_here = given != nullptr && at < given_count ? given : nullptr;
        bool is_element = given_here == nullptr && all_use[at] != 0;
        u32 pack_before = is_element ? body_pack_begin(&e->typer, uses[all_use[at] - 1], all_element[at] - 1) : 0;
        if (argc < ft.c) {
            QualType param = s->type_lists.data[ft.b + argc];
            Passing pass = param_passing(e->m, s, param);
            if (pass.how == kPassBad && !is_unresolved(s, param) && canonical_type(s, param).kind == TypeKind::Closure) {
                // The closure of a lambda written in this very call, not come to yet.
                u32 closure_bytes = 0;
                u32 closure_align = 1;
                if (!closure_size(e, param, &closure_bytes, &closure_align)) return Val{};
                pass = param_passing(e->m, s, param);
            }
            passed[argc] = pass;
            if (pass.how == kPassBad) return fail(e, "an argument of this type");
            // (A reference to a function is the function's address, which its name's value is.)
            bool to_function = is_reference(s, param) && canonical_type(s, canonical_type(s, param).a).kind == TypeKind::Function;
            Str converted = {};
            if (is_reference(s, param) && given_here == nullptr && !to_function && p->nodes.data[arg].kind == NodeKind::InitList) {
                // "f({x})" with x of the referred type itself: the reference is bound to x, as
                // "f(x)" binds it, with no temporary between ([dcl.init.list]/3.9). (Of a number
                // too: "Bump({N})" for "Bump(int&)" changes N, not a copy of it.)
                u32 only = p->nodes.data[arg].first;
                if (only != 0 && p->nodes.data[only].next == 0 && p->nodes.data[only].kind != NodeKind::InitList && p->nodes.data[only].kind != NodeKind::Designator) {
                    Expr element = body_expr(&e->typer, only);
                    QualType referred = canonical_type(s, param).a & ~kQualMask;
                    if (element.type != 0 && !is_unresolved(s, element.type) && (canonical(s, element.type) & ~kQualMask) == (canonical(s, referred) & ~kQualMask)) arg = only;
                }
            }
            if (is_reference(s, param) && given_here == nullptr && !to_function && p->nodes.data[arg].kind == NodeKind::InitList) {
                // "f({a, b})" for a reference to a class: a temporary of the class made from the list.
                QualType made_type = canonical_type(s, param).a & ~kQualMask;
                Scalar made_scalar = scalar_of(s, made_type);
                if (made_scalar.kind != kNone && made_scalar.kind != kVoid && made_scalar.kind != kVector && made_scalar.kind != kPair) {
                    // (A number or a pointer from "{}" or "{x}": a temporary holding it.)
                    Val value = rvalue_for(e, arg, made_type);
                    if (e->why != nullptr) return Val{};
                    value = convert(e, value, made_type, false);
                    if (e->why != nullptr) return Val{};
                    converted = temp_slot(e, scalar_align(made_scalar), scalar_align(made_scalar));
                    store(e, value, converted);
                }
                if (converted.len == 0 && canonical_type(s, made_type).kind == TypeKind::Array) {
                    // ("count({1, 2, 3})" for "const T (&)[N]": a temporary array of them.)
                    u64 made_size = 0;
                    u32 made_align = 0;
                    Why made_why = Why::None;
                    if (!sema_size_align(s, made_type, &made_size, &made_align, &made_why) || made_size > 0xFFFFFFFFull) return fail(e, "a list of initializers given_here to a reference to this");
                    converted = temp_slot(e, static_cast<u32>(made_size), made_align);
                    if (e->why != nullptr) return Val{};
                    array_into(e, arg, converted, made_type);
                    if (e->why != nullptr) return Val{};
                    push_temp(e, converted, made_type);
                }
                const RecordLayout* made_layout = converted.len == 0 && canonical_type(s, made_type).kind == TypeKind::Record ? plain_layout(s, made_type) : nullptr;
                if (converted.len == 0 && made_layout == nullptr) return fail(e, "a list of initializers given_here to a reference to this");
                if (made_layout != nullptr) {
                    converted = temp_slot(e, made_layout->size, made_layout->align);
                    if (e->why != nullptr) return Val{};
                    construct_into(e, made_type, arg, false, converted);
                    push_temp(e, converted, made_type);
                }
            } else if (is_reference(s, param) && given_here == nullptr && !to_function) {
                converted = converted_for_reference(e, arg, canonical_type(s, param).a);
            }
            if (e->why != nullptr) return Val{};
            if (to_function) {
                Val function = with_address(e, given_here != nullptr ? given_here[at] : expr(e, arg));
                if (e->why != nullptr) return Val{};
                if (!function.is_lvalue && function.scalar.kind != kPointer) return fail(e, "a reference to a function bound to something else");
                Val referred = {};
                referred.text = function.text;
                referred.scalar = Scalar{kPointer, 64, false};
                args[argc] = referred;
            } else if (converted.len != 0) {
                Val referred = {};
                referred.text = converted;
                referred.scalar = Scalar{kPointer, 64, false};
                args[argc] = referred;
            } else if (is_reference(s, param)) {
                Val referred = with_address(e, given_here != nullptr ? given_here[at] : expr(e, arg));
                if (e->why != nullptr) return Val{};
                if (!referred.is_lvalue) {
                    // A reference to a value that is not an object yet: the value is put in a
                    // temporary, as the referred type, and that is what is referred to.
                    QualType to = canonical_type(s, param).a & ~kQualMask;
                    Val made = convert(e, referred, to, false);
                    if (e->why != nullptr) return Val{};
                    if (made.scalar.kind == kNone || made.scalar.kind == kVoid) return fail(e, "a reference bound to a temporary of this type");
                    // (A vector standing alone is aligned to its size, which whoever takes the reference may count on.)
                    u32 holder_size = made.scalar.kind == kVector ? made.scalar.lanes * (made.scalar.bits / 8u) : made.scalar.kind == kPair ? 16 : scalar_align(made.scalar);
                    Str holder = temp_slot(e, holder_size, holder_size);
                    store(e, made, holder);
                    referred.text = holder;
                } else {
                    referred.text = reference_to(e, referred, canonical_type(s, param).a);
                    if (e->why != nullptr) return Val{};
                }
                referred.is_lvalue = false;
                referred.scalar = Scalar{kPointer, 64, false};
                args[argc] = referred;
            } else if (pass.how == kPassScalar) {
                Val value = given_here == nullptr ? rvalue_for(e, arg, param & ~kQualMask) : given_here[at].is_lvalue ? load(e, given_here[at]) : given_here[at];
                args[argc] = convert(e, value, param & ~kQualMask, false);
            } else {
                // An object: a copy of it, which is the callee's own.
                Str copy = temp_slot(e, pass.size, pass.align);
                if (member_data_of_incomplete(s, param)) {
                    // (A pointer to a data member of a class not defined here: only null, "NULL"
                    // or "nullptr", is followed.)
                    Value zero = {};
                    Why zero_why = Why::None;
                    bool null = given_here == nullptr && (p->nodes.data[arg].kind == NodeKind::Nullptr || (eval_node(s, arg, e->typer.env, &zero, &zero_why) && zero.bits == 0));
                    if (!null) return fail(e, "a pointer to a member of a class not defined here that is not null");
                    ensure_block(e);
                    putf(e->out, "  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %.*s, align 4\n", S(copy));
                } else if (pass.scalar.kind == kPair) {
                    // (A pointer to a member function of 16 bytes: its value, stored there.)
                    Val value = given_here == nullptr ? rvalue_for(e, arg, param & ~kQualMask) : given_here[at].is_lvalue ? load(e, given_here[at]) : given_here[at];
                    store(e, convert(e, value, param & ~kQualMask, false), copy);
                } else if (given_here == nullptr && closure_with_objects(e->m, s, param) != nullptr) {
                    // A closure that holds objects: the lambda written here made in the copy, or
                    // another closure copied into it.
                    closure_into(e, arg, copy, param & ~kQualMask);
                } else if (given_here != nullptr && closure_with_objects(e->m, s, param) != nullptr) {
                    if (!given_here[at].is_lvalue || canonical(s, given_here[at].type & ~kQualMask) != canonical(s, param & ~kQualMask)) return fail(e, "an argument that is another lambda's closure");
                    copy_closure(e, copy, given_here[at].text, param & ~kQualMask);
                } else if (canonical_type(s, param).kind == TypeKind::Closure) {
                    // A closure: its bytes.
                    Val from = given_here != nullptr ? given_here[at] : expr(e, arg);
                    if (e->why != nullptr) return Val{};
                    if (!from.is_lvalue || canonical(s, from.type & ~kQualMask) != canonical(s, param & ~kQualMask)) return fail(e, "an argument that is another lambda's closure");
                    ensure_block(e);
                    e->m->uses_memcpy = true;
                    putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %u, i1 false)\n", pass.align, S(copy), pass.align, S(from.text),
                         pass.size);
                } else if (given_here != nullptr) {
                    // (Of a class derived from the parameter's, not virtually: its part of that class.)
                    Str from = given_here[at].text;
                    u64 offset = 0;
                    bool down = false;
                    bool same = canonical(s, given_here[at].type & ~kQualMask) == canonical(s, param & ~kQualMask);
                    if (given_here[at].is_lvalue && !same && class_offset(s, given_here[at].type & ~kQualMask, param & ~kQualMask, &offset, &down) && !down &&
                        !in_virtual_base(s, given_here[at].type & ~kQualMask, param & ~kQualMask)) {
                        from = offset_address(e, from, offset);
                        same = true;
                    }
                    if (!given_here[at].is_lvalue || !same) return fail(e, "an argument of another class");
                    copy_object(e, copy, from, param & ~kQualMask, false, 0);
                } else {
                    object_into(e, arg, copy, param & ~kQualMask);
                }
                if (e->why != nullptr) return Val{};
                Val v = {};
                if (pass.how == kPassAddress) {
                    v.text = copy;
                    v.scalar = Scalar{kPointer, 64, false};
                } else {
                    ensure_block(e);
                    v.text = temp_name(e);
                    v.scalar = pass.scalar;
                    putf(e->out, "  %.*s = load %s, ptr %.*s, align %u\n", S(v.text), reg_type(pass.scalar), S(copy), pass.align);
                }
                args[argc] = v;
            }
        } else {
            // Past the parameters of a function that takes any number: the default promotions.
            if (!(ft.flags & kTypeVariadic)) return fail(e, "a call with more arguments than parameters");
            if (given_here != nullptr) return fail(e, "a call with more arguments than parameters");
            Expr extra = body_expr(&e->typer, arg);
            if (extra.type != 0 && !is_unresolved(s, extra.type) && canonical_type(s, extra.type).kind == TypeKind::Record) {
                // An object: a copy of its bytes (MSVC copies it bit for bit, whatever its copy
                // constructor), in a register if it is of 1, 2, 4 or 8 bytes, else the copy's
                // address.
                QualType held = canonical(s, extra.type) & ~kQualMask;
                const RecordLayout* layout = plain_layout(s, held);
                if (layout == nullptr || layout->size == 0) return fail(e, "an object of this class given to \"...\"");
                Val from = with_address(e, expr(e, arg));
                if (e->why != nullptr) return Val{};
                if (!from.is_lvalue) return fail(e, "an object given to \"...\" that is not in memory");
                Str copy = temp_slot(e, layout->size, layout->align);
                if (e->why != nullptr) return Val{};
                ensure_block(e);
                e->m->uses_memcpy = true;
                putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %u, i1 false)\n", layout->align, S(copy), layout->align,
                     S(from.text), layout->size);
                Val v = {};
                if (layout->size == 1 || layout->size == 2 || layout->size == 4 || layout->size == 8) {
                    v.scalar = Scalar{kInt, static_cast<u8>(layout->size * 8), false};
                    v.text = temp_name(e);
                    putf(e->out, "  %.*s = load %s, ptr %.*s, align %u\n", S(v.text), reg_type(v.scalar), S(copy), layout->align);
                } else {
                    v.scalar = Scalar{kPointer, 64, false};
                    v.text = copy;
                }
                args[argc] = v;
                if (is_element) body_pack_end(&e->typer, uses[all_use[at] - 1], pack_before);
                ++argc;
                continue;
            }
            Val v = rvalue(e, arg);
            Scalar sc = v.scalar.kind == kFloat ? Scalar{kFloat, 64, false} : promoted(v.scalar);
            v.text = to_scalar(e, v, sc, false);
            v.scalar = sc;
            args[argc] = v;
        }
        if (is_element) body_pack_end(&e->typer, uses[all_use[at] - 1], pack_before);
        if (e->why != nullptr) return Val{};
        ++argc;
    }
    e->typer = around;
    e->call_site = site_before;
    if (extra_zero && argc < ft.c && argc < kMaxCallArgs) {
        args[argc].text = str_lit("0");
        args[argc].scalar = Scalar{kInt, 32, true};
        passed[argc] = param_passing(e->m, s, s->type_lists.data[ft.b + argc]);
        ++argc;
    }
    if (argc < ft.c) return fail(e, "a call that leaves arguments to their defaults");
    if (!is_virtual && closure == nullptr) note_used(e->m, name, callee, callee_inst, true);
    if (!is_virtual && closure == nullptr) {
        // A function only this module can define is generated only if it is called: now it is.
        u32 definition = definition_of(s, callee, callee_inst);
        const Decl& dd = p->decls.data[definition];
        bool comdat = false;
        // (Or one "= default" gives a body: see defaulted_special.)
        bool has_body = (dd.init != 0 && p->nodes.data[dd.init].kind == NodeKind::Body) || defaulted_special(s, definition) != 0;
        if (has_body && on_demand(s, definition, callee_inst, &comdat)) {
            bool added = false;
            e->m->is_wanted.find_or_add((u64{callee_inst} << 32) | definition, 1, &added);
            if (added) e->m->wanted.push(Entity{definition, callee_inst});
        }
    }
    Val v = {};
    bool by_reference = is_reference(s, ft.a);
    v.type = by_reference ? canonical_type(s, ft.a).a : typed.type;
    v.scalar = scalar_of(s, v.type);
    v.is_lvalue = by_reference;
    // An object that is the result is made where the caller wants it, or in a temporary.
    Str made = {};
    if (result.how == kPassAddress || result.how == kPassCoerced) {
        made = into.len != 0 ? into : temp_slot(e, result.size, result.align);
        if (e->why != nullptr) return Val{};
        v.is_lvalue = true;
        if (into.len == 0) push_temp(e, made, v.type & ~kQualMask);
        if (e->why != nullptr) return Val{};
    }
    ensure_block(e);
    Str through = {};
    if (is_virtual) {
        // The function is the one in the object's table, at the slot the class gives it.
        Str table = temp_name(e);
        Str place = temp_name(e);
        through = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(table), S(object));
        putf(e->out, "  %.*s = getelementptr inbounds ptr, ptr %.*s, i64 %u\n", S(place), S(table), slot);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(through), S(place));
    }
    put(e->out, str_lit("  "));
    if (result.how == kPassScalar || result.how == kPassCoerced) {
        v.text = temp_name(e);
        putf(e->out, "%.*s = ", S(v.text));
    }
    put(e->out, str_lit("call "));
    if (constructed.len != 0) {
        put(e->out, str_lit("ptr"));
    } else if (result.how == kPassScalar) {
        if (!put_signature_type(e, ft.a, true)) return fail(e, "a call of a function that returns this type");
    } else {
        put(e->out, str_from_cstr(result.how == kPassCoerced ? reg_type(result.scalar) : "void"));
    }
    if (ft.flags & kTypeVariadic) {
        // A function that takes any number is called by its whole type: the object it is
        // called on, where the object it returns is to be made, then its parameters.
        put(e->out, str_lit(" ("));
        bool any = false;
        if (has_object) {
            put(e->out, str_lit("ptr"));
            any = true;
        }
        if (result.how == kPassAddress) {
            put(e->out, any ? str_lit(", ptr") : str_lit("ptr"));
            any = true;
        }
        for (u32 i = 0; i < ft.c; ++i) {
            if (any) put(e->out, str_lit(", "));
            any = true;
            put(e->out, str_from_cstr(passed[i].how == kPassAddress ? "ptr" : reg_type(passed[i].scalar)));
        }
        put(e->out, any ? str_lit(", ...)") : str_lit("...)"));
    }
    if (is_virtual) {
        putf(e->out, " %.*s(", S(through));
    } else if (closure != nullptr && closure->pointer) {
        putf(e->out, " %.*s(", S(name));
    } else {
        putf(e->out, " @\"%.*s\"(", S(name));
    }
    bool first = true;
    if (has_object) {
        putf(e->out, "ptr %.*s", S(object));
        first = false;
    }
    if (result.how == kPassAddress) {
        putf(e->out, "%sptr sret([%u x i8]) align %u %.*s", first ? "" : ", ", result.size, result.align, S(made));
        first = false;
    }
    for (u32 i = 0; i < argc; ++i) {
        if (!first) put(e->out, str_lit(", "));
        first = false;
        if (args[i].scalar.kind == kNone || args[i].scalar.kind == kVoid) return fail(e, "an argument of this type");
        putf(e->out, "%s%s %.*s", reg_type(args[i].scalar), args[i].scalar.kind == kBool ? " zeroext" : "", S(args[i].text));
    }
    if (constructed.len != 0 && constructor_takes_flag(s, callee, callee_inst)) putf(e->out, ", i32 %d", part_call ? 0 : 1);
    put(e->out, str_lit(")\n"));
    if (result.how == kPassCoerced) {
        // The integer is the object's bytes.
        putf(e->out, "  store %s %.*s, ptr %.*s, align %u\n", reg_type(result.scalar), S(v.text), S(made), result.align);
    }
    if (made.len != 0) {
        v.text = made;
        v.scalar = result.scalar.kind == kPair ? result.scalar : Scalar{};
    }
    return v;
}

// The object `object` as a number or a pointer: its class's conversion function is called
// (the one semantic analysis types the expression by: every conversion function of the class
// to something that is not a class is to one type).
Val through_conversion(Emit* e, Val object, bool explicit_too) {
    Sema* s = e->s;
    if (e->why != nullptr) return Val{};
    u32 inst = 0;
    u32 fn = class_scalar_function(s, object.type, explicit_too, &inst);
    if (fn == 0) return fail(e, "an object where a number is needed, with no operator or conversion chosen");
    return member_result(e, object, fn, inst, conversion_target(s, fn, inst));
}

// The object `object` cast to the type `to`, a number or a pointer: through the conversion
// function that is not explicit, if its class has one ("operator T*()" beside "explicit operator
// bool()", for a cast to a pointer); else as a condition takes it.
Val through_conversion_to(Emit* e, Val object, QualType to) {
    Sema* s = e->s;
    if (e->why != nullptr) return Val{};
    u32 inst = 0;
    u32 fn = scalar_of(s, to).kind != kBool ? class_scalar_function(s, object.type, false, &inst) : 0;
    if (fn == 0 && scalar_of(s, to).kind != kBool) {
        // (Of several, the one to that very type, callable on the object: "(byte*) Bitmap"
        // beside "operator const T*() const".)
        u32 exact = class_conversion_to(s, object.type, to, &inst, true);
        QualType type = exact != 0 ? decl_type(s, exact, inst) : 0;
        bool const_object = (qt_quals(canonical(s, object.type)) & kQualConst) != 0;
        if (type != 0 && !is_unresolved(s, type) && (!const_object || (canonical_type(s, type).flags & kTypeConst))) fn = exact;
    }
    if (fn == 0) return through_conversion(e, object, true);
    return member_result(e, object, fn, inst, conversion_target(s, fn, inst));
}

// What the member function `fn` of the object `object`, which takes no arguments and returns
// `target`, a number or a pointer or a reference to one, or a class object, gives when called.
Val member_result(Emit* e, Val object, u32 fn, u32 inst, QualType target) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (target == 0 || is_unresolved(s, target)) return fail(e, "a value of this type");
    bool by_reference = is_reference(s, target);
    QualType value_type = by_reference ? canonical_type(s, target).a : target;
    Scalar sc = scalar_of(s, value_type);
    // (A reference to an object is that object: an operator-> may return one, for its own operator->.)
    bool refers_to_object = by_reference && sc.kind == kNone && canonical_type(s, value_type).kind == TypeKind::Record;
    // An object returned by value (an operator-> returning a wrapper that has its own, as
    // TArrowWrapper does): made in a temporary, which is that object.
    bool makes_object = !by_reference && sc.kind == kNone && canonical_type(s, value_type).kind == TypeKind::Record;
    if ((sc.kind == kNone && !refers_to_object && !makes_object) || sc.kind == kVoid) return fail(e, "a value of this type");
    bool unknown = false;
    if ((function_facts(s, fn, inst, &unknown) & kFactVirtual) != 0 || unknown) return fail(e, "a conversion function that may be virtual");
    // The function may be a base's: it is given that part of the object.
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, object.type, &why);
    u64 offset = 0;
    if (layout == nullptr) return fail(e, "a conversion function of a base whose place is not known");
    Str self = object.text;
    if (!base_place(s, layout, home_scope(p, fn).owner, &offset, 0)) {
        // In a virtual base ("if (stream)", basic_ios's operator bool): found through the vbtable.
        const RecordLayout* vbase = nullptr;
        u32 index = 0;
        if (!vbase_place(s, layout, home_scope(p, fn).owner, nullptr, &vbase, &index, &offset)) return fail(e, "a conversion function of a base whose place is not known");
        self = virtual_base_address(e, self, layout->vbptr_offset, index);
    }
    self = offset_address(e, self, offset);
    Str name = mangled(e, fn, inst);
    if (name.len == 0) return fail(e, "a call of a function with no mangled name yet");
    note_used(e->m, name, fn, inst, true);
    u32 definition = definition_of(s, fn, inst);
    bool comdat = false;
    if (has_body(s, definition) && on_demand(s, definition, inst, &comdat)) {
        bool added = false;
        e->m->is_wanted.find_or_add((u64{inst} << 32) | definition, 1, &added);
        if (added) e->m->wanted.push(Entity{definition, inst});
    }
    if (makes_object) {
        Passing result = result_passing(e->m, s, target, true);
        if (result.how != kPassAddress && result.how != kPassCoerced) return fail(e, "a value of this type");
        Str made = temp_slot(e, result.size, result.align);
        if (e->why != nullptr) return Val{};
        push_temp(e, made, value_type & ~kQualMask);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Val v = {};
        v.type = value_type & ~kQualMask;
        v.is_lvalue = true;
        if (result.how == kPassAddress) {
            putf(e->out, "  call void @\"%.*s\"(ptr %.*s, ptr sret([%u x i8]) align %u %.*s)\n", S(name), S(self), result.size, result.align, S(made));
        } else {
            Str bits = temp_name(e);
            putf(e->out, "  %.*s = call %s @\"%.*s\"(ptr %.*s)\n", S(bits), reg_type(result.scalar), S(name), S(self));
            putf(e->out, "  store %s %.*s, ptr %.*s, align %u\n", reg_type(result.scalar), S(bits), S(made), result.align);
        }
        v.text = made;
        return v;
    }
    ensure_block(e);
    Val v = {};
    v.text = temp_name(e);
    v.type = value_type;
    v.scalar = sc;
    putf(e->out, "  %.*s = call ", S(v.text));
    if (by_reference) {
        put(e->out, str_lit("ptr"));
    } else if (!put_signature_type(e, target, true)) {
        return fail(e, "a value of this type");
    }
    putf(e->out, " @\"%.*s\"(ptr %.*s)\n", S(name), S(self));
    if (by_reference) {
        v.is_lvalue = true;
        return refers_to_object ? v : load(e, v);
    }
    v.type = value_type & ~kQualMask;
    return v;
}

// Notes that the module calls an LLVM intrinsic, by its declaration ("i32 @llvm.ctpop.i32(i32)").
void use_intrinsic(Emit* e, const char* declaration) {
    Str text = str_from_cstr(declaration);
    for (u32 i = 0; i < e->m->intrinsics.count; ++i) {
        if (str_eq(e->m->intrinsics.data[i], text)) return;
    }
    e->m->intrinsics.push(push_str(e->m->scratch, text));
}

// The compiler's own functions on vectors: a shuffle is LLVM's shufflevector with the places
// worked out from the immediate, a square root its intrinsic, a comparison an element-wise
// comparison widened to all-ones and zero elements.
// The address of the virtual base whose vbtable entry is `index`, in the object at `object`
// whose vbptr is `vbptr_offset` bytes in.
Str virtual_base_address(Emit* e, Str object, u32 vbptr_offset, u32 index) {
    Str vbptr_at = offset_address(e, object, vbptr_offset);
    ensure_block(e);
    Str table = temp_name(e);
    Str entry = temp_name(e);
    Str value = temp_name(e);
    Str wide = temp_name(e);
    Str made = temp_name(e);
    putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(table), S(vbptr_at));
    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %u\n", S(entry), S(table), index * 4);
    putf(e->out, "  %.*s = load i32, ptr %.*s, align 4\n", S(value), S(entry));
    putf(e->out, "  %.*s = sext i32 %.*s to i64\n", S(wide), S(value));
    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(made), S(vbptr_at), S(wide));
    return made;
}

Val vector_builtin(Emit* e, Str name, QualType type, const u32* args, u32 argc, u32 callee, bool* handled) {
    Sema* s = e->s;
    const Parser* p = s->p;
    *handled = true;
    Val v = {};
    v.type = type;
    v.scalar = scalar_of(s, type);
    Scalar sc = v.scalar;
    const char* ty = reg_type(sc);
    auto immediate = [&](u32 node, u64* out) -> bool {
        Value value = {};
        Why why = Why::None;
        if (!eval_node(s, node, e->typer.env, &value, &why)) return false;
        *out = value.bits;
        return true;
    };
    bool shufps = str_eq(name, str_lit("__builtin_ia32_shufps")) || str_eq(name, str_lit("__builtin_ia32_shufps256"));
    bool shufpd = str_eq(name, str_lit("__builtin_ia32_shufpd")) || str_eq(name, str_lit("__builtin_ia32_shufpd256"));
    bool general = str_eq(name, str_lit("__builtin_shufflevector"));
    if (shufps || shufpd || general) {
        i64 places[64] = {};
        u32 count = 0;
        Val a = argc >= 2 ? rvalue(e, args[0]) : Val{};
        Val b = argc >= 2 ? rvalue(e, args[1]) : Val{};
        if (e->why != nullptr) return Val{};
        if (argc < 2 || a.scalar.kind != kVector || b.scalar.kind != kVector || a.scalar.lanes != b.scalar.lanes) return fail(e, "a shuffle of these");
        if (general) {
            u32 third = p->nodes.data[p->nodes.data[p->nodes.data[callee].next].next].next;
            for (u32 arg = third; arg != 0; arg = p->nodes.data[arg].next) {
                u64 at = 0;
                if (count == 64 || !immediate(arg, &at)) return fail(e, "a shuffle whose places are not constants");
                places[count++] = static_cast<i64>(static_cast<i32>(static_cast<u32>(at)));
            }
        } else {
            u64 imm = 0;
            if (argc != 3 || !immediate(args[2], &imm)) return fail(e, "a shuffle whose immediate is not a constant");
            u32 lanes = a.scalar.lanes;
            if (shufps && (lanes == 4 || lanes == 8)) {
                // In each 128 bits: two elements of the first vector, then two of the second.
                for (u32 half = 0; half < lanes; half += 4) {
                    places[count++] = half + (imm & 3);
                    places[count++] = half + ((imm >> 2) & 3);
                    places[count++] = lanes + half + ((imm >> 4) & 3);
                    places[count++] = lanes + half + ((imm >> 6) & 3);
                }
            } else if (shufpd && (lanes == 2 || lanes == 4)) {
                // In each 128 bits: one element of the first vector, then one of the second.
                for (u32 half = 0; half < lanes; half += 2) {
                    places[count++] = half + ((imm >> half) & 1);
                    places[count++] = lanes + half + ((imm >> (half + 1)) & 1);
                }
            } else {
                return fail(e, "a shuffle of vectors of this size");
            }
        }
        if (count != sc.lanes) return fail(e, "a shuffle whose result is not as wide as its places");
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = shufflevector %s %.*s, %s %.*s, <%u x i32> <", S(v.text), reg_type(a.scalar), S(a.text), reg_type(b.scalar), S(b.text), count);
        for (u32 i = 0; i < count; ++i) {
            if (places[i] < 0) {
                putf(e->out, "%si32 poison", i != 0 ? ", " : "");
            } else {
                putf(e->out, "%si32 %lld", i != 0 ? ", " : "", static_cast<long long>(places[i]));
            }
        }
        put(e->out, str_lit(">\n"));
        return v;
    }
    if (name.len > 20 && std::memcmp(name.data, "__builtin_ia32_sqrtp", 20) == 0 && argc == 1 && sc.lane_float) {
        Val a = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        char* declaration = static_cast<char*>(arena_push(e->scratch, 96, 1));
        std::snprintf(declaration, 96, "%s @llvm.sqrt.v%u%s(%s)", ty, static_cast<unsigned>(sc.lanes), sc.bits == 32 ? "f32" : "f64", ty);
        use_intrinsic(e, declaration);
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = call %s @llvm.sqrt.v%u%s(%s %.*s)\n", S(v.text), ty, static_cast<unsigned>(sc.lanes), sc.bits == 32 ? "f32" : "f64", ty, S(a.text));
        return v;
    }
    bool scalar_compare = name.len > 20 && std::memcmp(name.data, "__builtin_ia32_cmp", 18) == 0 &&
                          (std::memcmp(name.data + name.len - 2, "ss", 2) == 0 || std::memcmp(name.data + name.len - 2, "sd", 2) == 0);
    if (scalar_compare && argc == 2 && sc.lane_float) {
        // "cmp", how, "ss" or "sd": the first elements compared, all ones or zero, the others the
        // first vector's; LLVM's intrinsic with the instruction's predicate.
        Str how = Str{name.data + 18, name.len - 20};
        static const char* const hows[] = {"eq", "lt", "le", "unord", "neq", "nlt", "nle", "ord"};
        i32 predicate = -1;
        for (u32 i = 0; i < 8; ++i) {
            if (str_eq(how, str_from_cstr(hows[i]))) predicate = static_cast<i32>(i);
        }
        if (predicate < 0) return fail(e, "a vector comparison not generated yet");
        Val a = rvalue(e, args[0]);
        Val b = rvalue(e, args[1]);
        if (e->why != nullptr) return Val{};
        const char* intrinsic = sc.bits == 32 ? "x86.sse.cmp.ss" : "x86.sse2.cmp.sd";
        char* declaration = static_cast<char*>(arena_push(e->scratch, 96, 1));
        std::snprintf(declaration, 96, "%s @llvm.%s(%s, %s, i8)", ty, intrinsic, ty, ty);
        use_intrinsic(e, declaration);
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = call %s @llvm.%s(%s %.*s, %s %.*s, i8 %d)\n", S(v.text), ty, intrinsic, ty, S(a.text), ty, S(b.text), static_cast<int>(predicate));
        return v;
    }
    if (!scalar_compare && name.len > 19 && std::memcmp(name.data, "__builtin_ia32_cmp", 18) == 0 && argc == 2 && sc.lane_float) {
        // "cmp", how, "ps" or "pd".
        Str how = Str{name.data + 18, name.len - 20};
        struct Compare {
            const char* name;
            const char* predicate;
        };
        static const Compare compares[] = {{"eq", "oeq"}, {"lt", "olt"}, {"le", "ole"}, {"unord", "uno"}, {"neq", "une"}, {"nlt", "uge"}, {"nle", "ugt"}, {"ord", "ord"}};
        const char* predicate = nullptr;
        for (const Compare& c : compares) {
            if (str_eq(how, str_from_cstr(c.name))) predicate = c.predicate;
        }
        if (predicate == nullptr) return fail(e, "a vector comparison not generated yet");
        Val a = rvalue(e, args[0]);
        Val b = rvalue(e, args[1]);
        if (e->why != nullptr) return Val{};
        Scalar mask = sc;
        mask.lane_float = false;
        ensure_block(e);
        Str bits = temp_name(e);
        Str wide = temp_name(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = fcmp %s %s %.*s, %.*s\n", S(bits), predicate, ty, S(a.text), S(b.text));
        putf(e->out, "  %.*s = sext <%u x i1> %.*s to %s\n", S(wide), static_cast<unsigned>(sc.lanes), S(bits), reg_type(mask));
        putf(e->out, "  %.*s = bitcast %s %.*s to %s\n", S(v.text), reg_type(mask), S(wide), ty);
        return v;
    }
    bool ia32 = name.len > 15 && std::memcmp(name.data, "__builtin_ia32_", 15) == 0;
    Str rest = ia32 ? Str{name.data + 15, name.len - 15} : Str{};
    if (ia32 && (str_eq(rest, str_lit("sqrtss")) || str_eq(rest, str_lit("sqrtsd"))) && argc == 1 && sc.lane_float) {
        // The root of the first element; the others as they were.
        Val a = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        const char* lane = sc.bits == 32 ? "float" : "double";
        const char* suffix = sc.bits == 32 ? "f32" : "f64";
        use_intrinsic(e, sc.bits == 32 ? "float @llvm.sqrt.f32(float)" : "double @llvm.sqrt.f64(double)");
        ensure_block(e);
        Str first = temp_name(e);
        Str root = temp_name(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = extractelement %s %.*s, i64 0\n", S(first), ty, S(a.text));
        putf(e->out, "  %.*s = call %s @llvm.sqrt.%s(%s %.*s)\n", S(root), lane, suffix, lane, S(first));
        putf(e->out, "  %.*s = insertelement %s %.*s, %s %.*s, i64 0\n", S(v.text), ty, S(a.text), lane, S(root));
        return v;
    }
    bool pshufd = ia32 && str_eq(rest, str_lit("pshufd"));
    bool blend = ia32 && (str_eq(rest, str_lit("blendps")) || str_eq(rest, str_lit("blendpd")));
    if ((pshufd && argc == 2) || (blend && argc == 3)) {
        Val a = rvalue(e, args[0]);
        Val b = blend ? rvalue(e, args[1]) : a;
        u64 imm = 0;
        if (e->why != nullptr) return Val{};
        if (!immediate(args[argc - 1], &imm)) return fail(e, "a shuffle whose immediate is not a constant");
        u32 lanes = sc.lanes;
        if (a.scalar.kind != kVector || b.scalar.kind != kVector || a.scalar.lanes != lanes || b.scalar.lanes != lanes || lanes > 8 || (pshufd && lanes != 4)) {
            return fail(e, "a shuffle of these");
        }
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = shufflevector %s %.*s, %s %.*s, <%u x i32> <", S(v.text), ty, S(a.text), ty, S(b.text), static_cast<unsigned>(lanes));
        for (u32 i = 0; i < lanes; ++i) {
            // pshufd: two bits for each place. A blend: one bit, set for the second vector's.
            u32 place = pshufd ? static_cast<u32>((imm >> (2 * i)) & 3) : ((imm >> i) & 1) != 0 ? lanes + i : i;
            putf(e->out, "%si32 %u", i != 0 ? ", " : "", static_cast<unsigned>(place));
        }
        put(e->out, str_lit(">\n"));
        return v;
    }
    bool smaller = str_eq(name, str_lit("__builtin_elementwise_min"));
    bool larger = str_eq(name, str_lit("__builtin_elementwise_max"));
    bool absolute = str_eq(name, str_lit("__builtin_elementwise_abs"));
    if (((smaller || larger) && argc == 2) || (absolute && argc == 1)) {
        Val a = rvalue(e, args[0]);
        Val b = absolute ? Val{} : rvalue(e, args[1]);
        if (e->why != nullptr) return Val{};
        const char* op = absolute ? (sc.lane_float ? "fabs" : "abs")
                                  : sc.lane_float ? (smaller ? "minnum" : "maxnum")
                                                  : sc.is_signed ? (smaller ? "smin" : "smax") : (smaller ? "umin" : "umax");
        char suffix[24] = {};
        std::snprintf(suffix, sizeof(suffix), "v%u%c%u", static_cast<unsigned>(sc.lanes), sc.lane_float ? 'f' : 'i', static_cast<unsigned>(sc.bits));
        const char* more = absolute ? (sc.lane_float ? "" : ", i1") : ", ";
        char* declaration = static_cast<char*>(arena_push(e->scratch, 128, 1));
        std::snprintf(declaration, 128, "%s @llvm.%s.%s(%s%s%s)", ty, op, suffix, ty, more, absolute ? "" : ty);
        use_intrinsic(e, declaration);
        ensure_block(e);
        v.text = temp_name(e);
        if (absolute) {
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s%s)\n", S(v.text), ty, op, suffix, ty, S(a.text), sc.lane_float ? "" : ", i1 false");
        } else {
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s, %s %.*s)\n", S(v.text), ty, op, suffix, ty, S(a.text), ty, S(b.text));
        }
        return v;
    }
    if (str_eq(name, str_lit("__builtin_convertvector")) && argc == 2) {
        // Element by element, as a cast between the elements' types would be.
        Val a = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        Scalar from = a.scalar;
        if (from.kind != kVector || sc.kind != kVector || from.lanes != sc.lanes) return fail(e, "a conversion of vectors of different lengths");
        const char* op = nullptr;
        if (from.lane_float && sc.lane_float) {
            op = from.bits < sc.bits ? "fpext" : from.bits > sc.bits ? "fptrunc" : nullptr;
        } else if (from.lane_float) {
            op = sc.is_signed ? "fptosi" : "fptoui";
        } else if (sc.lane_float) {
            op = from.is_signed ? "sitofp" : "uitofp";
        } else {
            op = from.bits < sc.bits ? (from.is_signed ? "sext" : "zext") : from.bits > sc.bits ? "trunc" : nullptr;
        }
        if (op == nullptr) return a;
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = %s %s %.*s to %s\n", S(v.text), op, reg_type(from), S(a.text), ty);
        return v;
    }
    if (str_eq(name, str_lit("__builtin_nontemporal_store")) && argc == 2) {
        // A store that goes around the cache: the hint is left out.
        Val a = rvalue(e, args[0]);
        Val to = rvalue(e, args[1]);
        if (e->why != nullptr) return Val{};
        if (a.scalar.kind != kVector || to.scalar.kind != kPointer) return fail(e, "a store of this");
        ensure_block(e);
        putf(e->out, "  store %s %.*s, ptr %.*s, align 1\n", reg_type(a.scalar), S(a.text), S(to.text));
        return v;
    }
    if (ia32 && (str_eq(rest, str_lit("pmuludq128")) || str_eq(rest, str_lit("pmuldq128"))) && argc == 2) {
        // The low 32 bits of each 64-bit half, multiplied to 64 bits (as unsigned, or signed for
        // pmuldq): as clang writes it, in the halves, and given back as the first argument's type.
        bool is_signed = str_eq(rest, str_lit("pmuldq128"));
        Val a = rvalue(e, args[0]);
        Val b = rvalue(e, args[1]);
        if (e->why != nullptr) return Val{};
        if (a.scalar.kind != kVector || b.scalar.kind != kVector) return fail(e, "an argument of this type to one of the compiler's own functions");
        ensure_block(e);
        Str halves[2] = {};
        for (u32 i = 0; i < 2; ++i) {
            const Val& arg = i == 0 ? a : b;
            Str wide = temp_name(e);
            halves[i] = temp_name(e);
            putf(e->out, "  %.*s = bitcast %s %.*s to <2 x i64>\n", S(wide), reg_type(arg.scalar), S(arg.text));
            if (is_signed) {
                Str up = temp_name(e);
                putf(e->out, "  %.*s = shl <2 x i64> %.*s, <i64 32, i64 32>\n", S(up), S(wide));
                putf(e->out, "  %.*s = ashr <2 x i64> %.*s, <i64 32, i64 32>\n", S(halves[i]), S(up));
            } else {
                putf(e->out, "  %.*s = and <2 x i64> %.*s, <i64 4294967295, i64 4294967295>\n", S(halves[i]), S(wide));
            }
        }
        Str product = temp_name(e);
        putf(e->out, "  %.*s = mul <2 x i64> %.*s, %.*s\n", S(product), S(halves[0]), S(halves[1]));
        v.scalar = a.scalar;
        v.text = temp_name(e);
        putf(e->out, "  %.*s = bitcast <2 x i64> %.*s to %s\n", S(v.text), S(product), reg_type(a.scalar));
        return v;
    }
    // The rest are LLVM's intrinsics for the instruction, called with the arguments as they
    // are; an immediate is an integer of the size the instruction takes.
    struct Direct {
        const char* name;
        const char* intrinsic;
        u8 immediate_bits;  // of the last argument, if it is an immediate
    };
    static const Direct directs[] = {
        {"roundps", "x86.sse41.round.ps", 32},        {"roundpd", "x86.sse41.round.pd", 32},
        {"roundps256", "x86.avx.round.ps.256", 32},   {"roundpd256", "x86.avx.round.pd.256", 32},
        {"roundss", "x86.sse41.round.ss", 32},        {"roundsd", "x86.sse41.round.sd", 32},
        {"comieq", "x86.sse.comieq.ss", 0},           {"comilt", "x86.sse.comilt.ss", 0},
        {"comile", "x86.sse.comile.ss", 0},           {"comigt", "x86.sse.comigt.ss", 0},
        {"comige", "x86.sse.comige.ss", 0},           {"comineq", "x86.sse.comineq.ss", 0},
        {"ucomieq", "x86.sse.ucomieq.ss", 0},         {"ucomilt", "x86.sse.ucomilt.ss", 0},
        {"ucomile", "x86.sse.ucomile.ss", 0},         {"ucomigt", "x86.sse.ucomigt.ss", 0},
        {"ucomige", "x86.sse.ucomige.ss", 0},         {"ucomineq", "x86.sse.ucomineq.ss", 0},
        {"comisdeq", "x86.sse2.comieq.sd", 0},        {"comisdlt", "x86.sse2.comilt.sd", 0},
        {"comisdle", "x86.sse2.comile.sd", 0},        {"comisdgt", "x86.sse2.comigt.sd", 0},
        {"comisdge", "x86.sse2.comige.sd", 0},        {"comisdneq", "x86.sse2.comineq.sd", 0},
        {"ucomisdeq", "x86.sse2.ucomieq.sd", 0},      {"ucomisdlt", "x86.sse2.ucomilt.sd", 0},
        {"ucomisdle", "x86.sse2.ucomile.sd", 0},      {"ucomisdgt", "x86.sse2.ucomigt.sd", 0},
        {"ucomisdge", "x86.sse2.ucomige.sd", 0},      {"ucomisdneq", "x86.sse2.ucomineq.sd", 0},
        {"minps", "x86.sse.min.ps", 0},               {"maxps", "x86.sse.max.ps", 0},
        {"minpd", "x86.sse2.min.pd", 0},              {"maxpd", "x86.sse2.max.pd", 0},
        {"minss", "x86.sse.min.ss", 0},               {"maxss", "x86.sse.max.ss", 0},
        {"minsd", "x86.sse2.min.sd", 0},              {"maxsd", "x86.sse2.max.sd", 0},
        {"rsqrtps", "x86.sse.rsqrt.ps", 0},           {"rcpps", "x86.sse.rcp.ps", 0},
        {"rsqrtss", "x86.sse.rsqrt.ss", 0},           {"rcpss", "x86.sse.rcp.ss", 0},
        {"movmskps", "x86.sse.movmsk.ps", 0},         {"movmskpd", "x86.sse2.movmsk.pd", 0},
        {"pmovmskb128", "x86.sse2.pmovmskb.128", 0},
        {"cvtss2si", "x86.sse.cvtss2si", 0},          {"cvttss2si", "x86.sse.cvttss2si", 0},
        {"cvtss2si64", "x86.sse.cvtss2si64", 0},      {"cvttss2si64", "x86.sse.cvttss2si64", 0},
        {"cvtsd2si", "x86.sse2.cvtsd2si", 0},         {"cvttsd2si", "x86.sse2.cvttsd2si", 0},
        {"cvtsd2si64", "x86.sse2.cvtsd2si64", 0},     {"cvttsd2si64", "x86.sse2.cvttsd2si64", 0},
        {"cvtps2dq", "x86.sse2.cvtps2dq", 0},         {"cvttps2dq", "x86.sse2.cvttps2dq", 0},
        {"cvtpd2dq", "x86.sse2.cvtpd2dq", 0},         {"cvttpd2dq", "x86.sse2.cvttpd2dq", 0},
        {"cvtpd2ps", "x86.sse2.cvtpd2ps", 0},
        {"pslldi128", "x86.sse2.pslli.d", 32},        {"psrldi128", "x86.sse2.psrli.d", 32},
        {"psradi128", "x86.sse2.psrai.d", 32},        {"psllwi128", "x86.sse2.pslli.w", 32},
        {"psrlwi128", "x86.sse2.psrli.w", 32},        {"psrawi128", "x86.sse2.psrai.w", 32},
        {"psllqi128", "x86.sse2.pslli.q", 32},        {"psrlqi128", "x86.sse2.psrli.q", 32},
        {"pshufb128", "x86.ssse3.pshuf.b.128", 0},    {"insertps128", "x86.sse41.insertps", 8},
        {"dpps", "x86.sse41.dpps", 8},                {"dppd", "x86.sse41.dppd", 8},
        {"packsswb128", "x86.sse2.packsswb.128", 0},  {"packuswb128", "x86.sse2.packuswb.128", 0},
        {"packssdw128", "x86.sse2.packssdw.128", 0},  {"packusdw128", "x86.sse41.packusdw", 0},
        {"phaddw128", "x86.ssse3.phadd.w.128", 0},    {"phaddd128", "x86.ssse3.phadd.d.128", 0},
        {"phaddsw128", "x86.ssse3.phadd.sw.128", 0},  {"phsubw128", "x86.ssse3.phsub.w.128", 0},
        {"phsubd128", "x86.ssse3.phsub.d.128", 0},    {"phsubsw128", "x86.ssse3.phsub.sw.128", 0},
        {"psignb128", "x86.ssse3.psign.b.128", 0},    {"psignw128", "x86.ssse3.psign.w.128", 0},
        {"psignd128", "x86.ssse3.psign.d.128", 0},    {"pmulhrsw128", "x86.ssse3.pmul.hr.sw.128", 0},
        {"pmaddubsw128", "x86.ssse3.pmadd.ub.sw.128", 0},
        {"blendvps", "x86.sse41.blendvps", 0},        {"blendvpd", "x86.sse41.blendvpd", 0},
        {"pblendvb128", "x86.sse41.pblendvb", 0},
    };
    for (const Direct& d : directs) {
        if (!ia32 || !str_eq(rest, str_from_cstr(d.name))) continue;
        if (argc == 0 || argc > 3) break;
        Str texts[3] = {};
        const char* types[3] = {};
        for (u32 i = 0; i < argc; ++i) {
            if (i + 1 == argc && d.immediate_bits != 0) {
                // (An immediate is a constant in the call itself, not an instruction's result:
                // "_MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC" computed here.)
                Value known = {};
                Why known_why = Why::None;
                if (eval_node(s, args[i], e->typer.env, &known, &known_why)) {
                    char* digits = static_cast<char*>(arena_push(e->scratch, 24, 1));
                    u64 mask = d.immediate_bits == 8 ? 0xFFull : 0xFFFFFFFFull;
                    int digits_len = std::snprintf(digits, 24, "%llu", static_cast<unsigned long long>(known.bits & mask));
                    texts[i] = Str{digits, static_cast<u64>(digits_len)};
                    types[i] = d.immediate_bits == 8 ? "i8" : "i32";
                    continue;
                }
            }
            Val arg = rvalue(e, args[i]);
            if (e->why != nullptr) return Val{};
            if (i + 1 == argc && d.immediate_bits != 0) {
                Scalar wide = {kInt, d.immediate_bits, true};
                texts[i] = to_scalar(e, arg, wide, false);
                types[i] = d.immediate_bits == 8 ? "i8" : "i32";
            } else {
                if (arg.scalar.kind != kVector) return fail(e, "an argument of this type to one of the compiler's own functions");
                texts[i] = arg.text;
                types[i] = reg_type(arg.scalar);
            }
            if (e->why != nullptr) return Val{};
        }
        char* declaration = static_cast<char*>(arena_push(e->scratch, 192, 1));
        std::snprintf(declaration, 192, "%s @llvm.%s(%s%s%s%s%s)", ty, d.intrinsic, types[0], argc > 1 ? ", " : "", argc > 1 ? types[1] : "", argc > 2 ? ", " : "",
                      argc > 2 ? types[2] : "");
        use_intrinsic(e, declaration);
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = call %s @llvm.%s(", S(v.text), ty, d.intrinsic);
        for (u32 i = 0; i < argc; ++i) putf(e->out, "%s%s %.*s", i != 0 ? ", " : "", types[i], S(texts[i]));
        put(e->out, str_lit(")\n"));
        return v;
    }
    *handled = false;
    return Val{};
}

// A call of one of the compiler's own functions, which semantic analysis types and names no
// function for. *handled is false if `name` is not one generated here.
Val builtin_expr(Emit* e, u32 node, Str name, QualType type, bool* handled) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 args[4] = {};
    u32 argc = 0;
    for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
        if (argc < 4) args[argc] = arg;
        ++argc;
    }
    *handled = true;
    Val v = {};
    v.type = type;
    v.scalar = scalar_of(s, type);
    {
        // Infinity, and the quiet NaN "__builtin_nan(\"0\")" and "(\"\")" give: constants.
        bool is_inf = str_eq(name, str_lit("__builtin_huge_val")) || str_eq(name, str_lit("__builtin_huge_valf")) || str_eq(name, str_lit("__builtin_inf")) ||
                      str_eq(name, str_lit("__builtin_inff"));
        bool is_nan = str_eq(name, str_lit("__builtin_nan")) || str_eq(name, str_lit("__builtin_nanf"));
        bool signaling = str_eq(name, str_lit("__builtin_nans")) || str_eq(name, str_lit("__builtin_nansf"));
        if (signaling && argc == 1) {
            // The signaling NaN with the payload written in decimal ("1", as <limits> has it),
            // which LLVM writes as a double: a float's payload is 29 bits up.
            const Node& text = p->nodes.data[args[0]];
            Str spelled = text.kind == NodeKind::String ? pp_spelling(p->pp, e->scratch, p->toks.data[text.tok]) : Str{};
            u64 payload = 0;
            bool ok = spelled.len > 2 && spelled.len < 12;
            for (u64 i = 1; ok && i + 1 < spelled.len; ++i) {
                ok = spelled.data[i] >= '0' && spelled.data[i] <= '9';
                payload = payload * 10 + static_cast<u64>(spelled.data[i] - '0');
            }
            bool f32 = v.scalar.kind == kFloat && v.scalar.bits == 32;
            if (!ok || payload == 0 || payload >= (f32 ? (1ull << 22) : (1ull << 51)) || v.scalar.kind != kFloat) return fail(e, "a NaN with this payload");
            u64 bits = 0x7FF0000000000000ull | (f32 ? payload << 29 : payload);
            char* hex = static_cast<char*>(arena_push(e->scratch, 24, 1));
            int len = std::snprintf(hex, 24, "0x%016llX", static_cast<unsigned long long>(bits));
            v.text = Str{hex, static_cast<u64>(len)};
            return v;
        }
        if ((is_inf && argc == 0) || (is_nan && argc == 1)) {
            if (is_nan) {
                // (Only an empty string or "0": other payloads are not followed.)
                const Node& text = p->nodes.data[args[0]];
                Str spelled = text.kind == NodeKind::String ? pp_spelling(p->pp, e->scratch, p->toks.data[text.tok]) : Str{};
                if (!str_eq(spelled, str_lit("\"0\"")) && !str_eq(spelled, str_lit("\"\""))) return fail(e, "a NaN with this payload");
            }
            if (v.scalar.kind != kFloat) return fail(e, "an infinity or NaN of this type");
            v.text = is_inf ? str_lit("0x7FF0000000000000") : str_lit("0x7FF8000000000000");
            return v;
        }
    }
    if (name.len > 10 && std::memcmp(name.data, "__builtin_", 10) == 0) {
        Str rest = Str{name.data + 10, name.len - 10};
        // ceil, floor, trunc, round and copysign: LLVM's own, on a float or a double (a long
        // double is a double here).
        static const char* const rounding[] = {"ceil", "floor", "trunc", "round", "copysign"};
        for (u32 i = 0; i < 5; ++i) {
            Str op = str_from_cstr(rounding[i]);
            bool f32 = rest.len == op.len + 1 && rest.data[op.len] == 'f';
            bool long_double = rest.len == op.len + 1 && rest.data[op.len] == 'l';
            if ((rest.len != op.len && !f32 && !long_double) || std::memcmp(rest.data, op.data, op.len) != 0) continue;
            u32 operands = i == 4 ? 2 : 1;
            if (argc != operands || v.scalar.kind != kFloat) break;
            Scalar wide = {kFloat, static_cast<u8>(f32 ? 32 : 64), true};
            const char* ty = f32 ? "float" : "double";
            Str texts[2] = {};
            for (u32 k = 0; k < operands; ++k) {
                Val x = rvalue(e, args[k]);
                if (e->why != nullptr) return Val{};
                texts[k] = to_scalar(e, x, wide, false);
                if (e->why != nullptr) return Val{};
            }
            char* declaration = static_cast<char*>(arena_push(e->scratch, 96, 1));
            std::snprintf(declaration, 96, "%s @llvm.%s.%s(%s%s%s)", ty, rounding[i], f32 ? "f32" : "f64", ty, operands == 2 ? ", " : "", operands == 2 ? ty : "");
            use_intrinsic(e, declaration);
            ensure_block(e);
            v.text = temp_name(e);
            if (operands == 2) {
                putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s, %s %.*s)\n", S(v.text), ty, rounding[i], f32 ? "f32" : "f64", ty, S(texts[0]), ty, S(texts[1]));
            } else {
                putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s)\n", S(v.text), ty, rounding[i], f32 ? "f32" : "f64", ty, S(texts[0]));
            }
            return v;
        }
        // isnan, isinf, isfinite, isnormal and signbit of a float or a double: an int, 1 or 0.
        bool isnan = str_eq(rest, str_lit("isnan"));
        bool isinf = str_eq(rest, str_lit("isinf"));
        bool isfinite = str_eq(rest, str_lit("isfinite"));
        bool isnormal = str_eq(rest, str_lit("isnormal"));
        bool signbit = str_eq(rest, str_lit("signbit"));
        if ((isnan || isinf || isfinite || isnormal || signbit) && argc == 1) {
            Val x = rvalue(e, args[0]);
            if (e->why != nullptr) return Val{};
            if (x.scalar.kind != kFloat) return fail(e, "a classification of a number that is not floating");
            bool f32 = x.scalar.bits == 32;
            const char* ty = f32 ? "float" : "double";
            Str value = to_scalar(e, x, x.scalar, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str truth = temp_name(e);
            if (signbit) {
                Str as_int = temp_name(e);
                putf(e->out, "  %.*s = bitcast %s %.*s to %s\n", S(as_int), ty, S(value), f32 ? "i32" : "i64");
                putf(e->out, "  %.*s = icmp slt %s %.*s, 0\n", S(truth), f32 ? "i32" : "i64", S(as_int));
            } else if (isnan) {
                putf(e->out, "  %.*s = fcmp uno %s %.*s, %.*s\n", S(truth), ty, S(value), S(value));
            } else {
                char* declaration = static_cast<char*>(arena_push(e->scratch, 64, 1));
                std::snprintf(declaration, 64, "%s @llvm.fabs.%s(%s)", ty, f32 ? "f32" : "f64", ty);
                use_intrinsic(e, declaration);
                Str magnitude = temp_name(e);
                putf(e->out, "  %.*s = call %s @llvm.fabs.%s(%s %.*s)\n", S(magnitude), ty, f32 ? "f32" : "f64", ty, S(value));
                // (Infinity, and the smallest normal number, as doubles' bits as LLVM writes a float's too.)
                const char* inf = "0x7FF0000000000000";
                if (isinf) {
                    putf(e->out, "  %.*s = fcmp oeq %s %.*s, %s\n", S(truth), ty, S(magnitude), inf);
                } else if (isfinite) {
                    putf(e->out, "  %.*s = fcmp olt %s %.*s, %s\n", S(truth), ty, S(magnitude), inf);
                } else {
                    Str small = temp_name(e);
                    Str large = temp_name(e);
                    putf(e->out, "  %.*s = fcmp oge %s %.*s, %s\n", S(small), ty, S(magnitude), f32 ? "0x3810000000000000" : "0x0010000000000000");
                    putf(e->out, "  %.*s = fcmp olt %s %.*s, %s\n", S(large), ty, S(magnitude), inf);
                    putf(e->out, "  %.*s = and i1 %.*s, %.*s\n", S(truth), S(small), S(large));
                }
            }
            v.text = temp_name(e);
            putf(e->out, "  %.*s = zext i1 %.*s to i32\n", S(v.text), S(truth));
            return v;
        }
        // memcpy and memmove: LLVM's own, giving the destination.
        bool memcpy = str_eq(rest, str_lit("memcpy"));
        if ((memcpy || str_eq(rest, str_lit("memmove"))) && argc == 3) {
            Val to = rvalue(e, args[0]);
            Val from = rvalue(e, args[1]);
            Val count = rvalue(e, args[2]);
            if (e->why != nullptr) return Val{};
            Str bytes = to_scalar(e, count, Scalar{kInt, 64, false}, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            if (memcpy) {
                e->m->uses_memcpy = true;
                putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr %.*s, ptr %.*s, i64 %.*s, i1 false)\n", S(to.text), S(from.text), S(bytes));
            } else {
                use_intrinsic(e, "void @llvm.memmove.p0.p0.i64(ptr, ptr, i64, i1)");
                putf(e->out, "  call void @llvm.memmove.p0.p0.i64(ptr %.*s, ptr %.*s, i64 %.*s, i1 false)\n", S(to.text), S(from.text), S(bytes));
            }
            v.text = to.text;
            return v;
        }
        // strlen, wcslen, memcmp and wmemcmp: the C library's.
        struct Library {
            const char* name;
            const char* declaration;
            u32 argc;
            const char* result;
        };
        static const Library library[] = {
            {"strlen", "i64 @strlen(ptr)", 1, "i64"},
            {"wcslen", "i64 @wcslen(ptr)", 1, "i64"},
            {"memcmp", "i32 @memcmp(ptr, ptr, i64)", 3, "i32"},
            {"wmemcmp", "i32 @wmemcmp(ptr, ptr, i64)", 3, "i32"},
        };
        for (const Library& l : library) {
            if (!str_eq(rest, str_from_cstr(l.name))) continue;
            if (argc != l.argc) break;
            Str texts[3] = {};
            for (u32 k = 0; k < argc; ++k) {
                Val a = rvalue(e, args[k]);
                if (e->why != nullptr) return Val{};
                texts[k] = k < 2 ? a.text : to_scalar(e, a, Scalar{kInt, 64, false}, false);
                if (e->why != nullptr) return Val{};
            }
            use_intrinsic(e, l.declaration);
            ensure_block(e);
            v.text = temp_name(e);
            if (argc == 1) {
                putf(e->out, "  %.*s = call %s @%s(ptr %.*s)\n", S(v.text), l.result, l.name, S(texts[0]));
            } else {
                putf(e->out, "  %.*s = call %s @%s(ptr %.*s, ptr %.*s, i64 %.*s)\n", S(v.text), l.result, l.name, S(texts[0]), S(texts[1]), S(texts[2]));
            }
            return v;
        }
    }
    if (str_eq(name, str_lit("__builtin_launder")) && argc == 1) {
        Val pointer = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        return convert(e, pointer, type, false);
    }
    bool c11 = name.len > 13 && std::memcmp(name.data, "__c11_atomic_", 13) == 0;
    if (c11 || (name.len > 9 && std::memcmp(name.data, "__atomic_", 9) == 0)) {
        // An atomic operation on what the first argument points to, always in the strictest
        // order (the one asked for may be weaker, which this satisfies). (C11's are the same,
        // "__c11_atomic_compare_exchange_weak(p, expected, desired, order, order)" taking no
        // "weak" argument.)
        Str rest = c11 ? Str{name.data + 13, name.len - 13} : Str{name.data + 9, name.len - 9};
        if (c11) {
            if (str_eq(rest, str_lit("load"))) rest = str_lit("load_n");
            else if (str_eq(rest, str_lit("store"))) rest = str_lit("store_n");
            else if (str_eq(rest, str_lit("exchange"))) rest = str_lit("exchange_n");
            else if (str_eq(rest, str_lit("compare_exchange_weak")) || str_eq(rest, str_lit("compare_exchange_strong"))) rest = str_lit("compare_exchange_n");
            else if (!str_eq(rest, str_lit("fetch_add")) && !str_eq(rest, str_lit("fetch_sub")) && !str_eq(rest, str_lit("fetch_and")) && !str_eq(rest, str_lit("fetch_or")) &&
                     !str_eq(rest, str_lit("fetch_xor"))) {
                return fail(e, "an atomic operation not generated yet");
            }
        }
        const Type pointer = argc != 0 ? canonical_type(s, body_expr(&e->typer, args[0]).type) : Type{};
        if (pointer.kind != TypeKind::Pointer) return fail(e, "an atomic operation on this");
        QualType held = canonical(s, pointer.a) & ~kQualMask;
        Scalar sc = scalar_of(s, held);
        if (sc.kind != kInt && sc.kind != kPointer) return fail(e, "an atomic operation on this");
        const char* ty = reg_type(sc);
        u32 align = scalar_align(sc);
        const char* operation = str_eq(rest, str_lit("fetch_add")) ? "add" : str_eq(rest, str_lit("fetch_sub")) ? "sub" : str_eq(rest, str_lit("fetch_and")) ? "and"
                                : str_eq(rest, str_lit("fetch_or")) ? "or" : str_eq(rest, str_lit("fetch_xor")) ? "xor" : str_eq(rest, str_lit("exchange_n")) ? "xchg" : nullptr;
        if (operation != nullptr && argc == 3 && (sc.kind == kInt || operation[1] == 'c')) {
            Val place = rvalue(e, args[0]);
            Val operand = convert(e, rvalue(e, args[1]), held, false);
            Val order = rvalue(e, args[2]);
            (void)order;
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = atomicrmw %s ptr %.*s, %s %.*s seq_cst, align %u\n", S(v.text), operation, S(place.text), ty, S(operand.text), align);
            return v;
        }
        if (str_eq(rest, str_lit("load_n")) && argc == 2) {
            Val place = rvalue(e, args[0]);
            Val order = rvalue(e, args[1]);
            (void)order;
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = load atomic %s, ptr %.*s seq_cst, align %u\n", S(v.text), ty, S(place.text), align);
            return v;
        }
        if (str_eq(rest, str_lit("store_n")) && argc == 3) {
            Val place = rvalue(e, args[0]);
            Val operand = convert(e, rvalue(e, args[1]), held, false);
            Val order = rvalue(e, args[2]);
            (void)order;
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            putf(e->out, "  store atomic %s %.*s, ptr %.*s seq_cst, align %u\n", ty, S(operand.text), S(place.text), align);
            return v;
        }
        if (str_eq(rest, str_lit("compare_exchange_n")) && argc == (c11 ? 5u : 6u)) {
            // (p, expected, desired, weak, order if it exchanges, order if not): exchanges if
            // *p is *expected; if not, *expected is given what was there.
            u32 rest_args[3] = {};
            u32 at = 0;
            for (u32 arg = p->nodes.data[args[2]].next; arg != 0 && at < 3; arg = p->nodes.data[arg].next) rest_args[at++] = arg;
            Val place = rvalue(e, args[0]);
            Val expected = rvalue(e, args[1]);
            Val desired = convert(e, rvalue(e, args[2]), held, false);
            for (u32 i = 0; i < at; ++i) {
                Val ignored = rvalue(e, rest_args[i]);
                (void)ignored;
            }
            if (e->why != nullptr) return Val{};
            if (expected.scalar.kind != kPointer) return fail(e, "an atomic operation on this");
            ensure_block(e);
            Str was = temp_name(e);
            Str pair = temp_name(e);
            Str found = temp_name(e);
            Str done = temp_name(e);
            putf(e->out, "  %.*s = load %s, ptr %.*s, align %u\n", S(was), ty, S(expected.text), align);
            putf(e->out, "  %.*s = cmpxchg ptr %.*s, %s %.*s, %s %.*s seq_cst seq_cst, align %u\n", S(pair), S(place.text), ty, S(was), ty, S(desired.text), align);
            putf(e->out, "  %.*s = extractvalue { %s, i1 } %.*s, 0\n", S(found), ty, S(pair));
            putf(e->out, "  %.*s = extractvalue { %s, i1 } %.*s, 1\n", S(done), ty, S(pair));
            u32 differs = e->labels++;
            u32 end = e->labels++;
            branch_if(e, done, end, differs);
            begin_block(e, differs);
            putf(e->out, "  store %s %.*s, ptr %.*s, align %u\n", ty, S(found), S(expected.text), align);
            branch(e, end);
            begin_block(e, end);
            v.text = done;
            return v;
        }
        return fail(e, "an atomic operation not generated yet");
    }
    if (name.len > 12 && std::memcmp(name.data, "_Interlocked", 12) == 0) {
        // An atomic operation on what the first argument points to, which is of the type the
        // function gives: (p, v) exchanges, adds or combines and gives what was there, (p)
        // counts up or down and gives what is there now, and (p, v, expected) exchanges if
        // what is there is `expected` and gives what was there.
        Scalar sc = v.scalar;
        if (sc.kind != kInt && sc.kind != kPointer) return fail(e, "an atomic operation on this");
        Str rest = Str{name.data + 12, name.len - 12};
        while (rest.len != 0 && rest.data[rest.len - 1] >= '0' && rest.data[rest.len - 1] <= '9') --rest.len;
        if (sc.kind == kPointer && rest.len > 7) rest.len -= 7;
        const char* ty = reg_type(sc);
        u32 align = scalar_align(sc);
        const char* operation = str_eq(rest, str_lit("Exchange")) ? "xchg" : str_eq(rest, str_lit("ExchangeAdd")) ? "add" : str_eq(rest, str_lit("And")) ? "and"
                                : str_eq(rest, str_lit("Or")) ? "or" : str_eq(rest, str_lit("Xor")) ? "xor" : nullptr;
        if (operation != nullptr && argc == 2) {
            Val place = rvalue(e, args[0]);
            Val operand = convert(e, rvalue(e, args[1]), type, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = atomicrmw %s ptr %.*s, %s %.*s seq_cst, align %u\n", S(v.text), operation, S(place.text), ty, S(operand.text), align);
            return v;
        }
        bool up = str_eq(rest, str_lit("Increment"));
        if ((up || str_eq(rest, str_lit("Decrement"))) && argc == 1 && sc.kind == kInt) {
            Val place = rvalue(e, args[0]);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str was = temp_name(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = atomicrmw %s ptr %.*s, %s 1 seq_cst, align %u\n", S(was), up ? "add" : "sub", S(place.text), ty, align);
            putf(e->out, "  %.*s = %s %s %.*s, 1\n", S(v.text), up ? "add" : "sub", ty, S(was));
            return v;
        }
        if (str_eq(rest, str_lit("CompareExchange")) && argc == 3) {
            Val place = rvalue(e, args[0]);
            Val desired = convert(e, rvalue(e, args[1]), type, false);
            Val expected = convert(e, rvalue(e, args[2]), type, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str pair = temp_name(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = cmpxchg volatile ptr %.*s, %s %.*s, %s %.*s seq_cst seq_cst, align %u\n", S(pair), S(place.text), ty, S(expected.text), ty, S(desired.text), align);
            putf(e->out, "  %.*s = extractvalue { %s, i1 } %.*s, 0\n", S(v.text), ty, S(pair));
            return v;
        }
        return fail(e, "an atomic operation not generated yet");
    }
    if (name.len > 19 && std::memcmp(name.data, "__iso_volatile_", 15) == 0) {
        // A read or a write of memory that must happen as written, 8 to 64 bits wide.
        bool is_load = std::memcmp(name.data + 15, "load", 4) == 0;
        Str width = Str{name.data + (is_load ? 19 : 20), name.len - (is_load ? 19 : 20)};
        u32 bits = str_eq(width, str_lit("8")) ? 8 : str_eq(width, str_lit("16")) ? 16 : str_eq(width, str_lit("32")) ? 32 : str_eq(width, str_lit("64")) ? 64 : 0;
        if (bits == 0 || argc != (is_load ? 1u : 2u)) return fail(e, "a volatile read or write of this form");
        Scalar held = {kInt, static_cast<u8>(bits), true};
        Val place = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        if (place.scalar.kind != kPointer) return fail(e, "a volatile read or write of this form");
        if (is_load) {
            ensure_block(e);
            v.text = temp_name(e);
            putf(e->out, "  %.*s = load volatile i%u, ptr %.*s, align %u\n", S(v.text), bits, S(place.text), bits / 8);
            return v;
        }
        Str value = to_scalar(e, rvalue(e, args[1]), held, false);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        putf(e->out, "  store volatile i%u %.*s, ptr %.*s, align %u\n", bits, S(value), S(place.text), bits / 8);
        return v;
    }
    if (str_eq(name, str_lit("__builtin_addressof")) && argc == 1) {
        Val object = expr(e, args[0]);
        if (e->why != nullptr) return Val{};
        if (!object.is_lvalue || object.bit_width != 0) return fail(e, "the address of something that has none");
        v.text = object.text;
        return v;
    }
    if (str_eq(name, str_lit("__builtin_expect")) && argc == 2) {
        // The value is the first argument; the second only says what it will likely be.
        Val value = rvalue(e, args[0]);
        Val likely = rvalue(e, args[1]);
        (void)likely;
        if (e->why != nullptr) return Val{};
        return convert(e, value, type, false);
    }
    if (str_eq(name, str_lit("__builtin_is_constant_evaluated")) && argc == 0) {
        v.text = str_lit("false");  // nothing generated runs at compile time
        return v;
    }
    bool wants_file = str_eq(name, str_lit("__builtin_FILE"));
    bool wants_function = str_eq(name, str_lit("__builtin_FUNCTION")) || str_eq(name, str_lit("__builtin_FUNCSIG"));
    bool wants_column = str_eq(name, str_lit("__builtin_COLUMN"));
    if ((wants_file || wants_function || wants_column || str_eq(name, str_lit("__builtin_LINE"))) && argc == 0) {
        // Where the call is written. In what a macro expands to, that is where the macro is
        // used: taken from the nearest token before it that the file itself spells, which is
        // on the line the use starts on or, in a use over several lines, one of its lines.
        // (Written in a default argument, it is where the call that leaves the argument out is.)
        u32 at = e->call_site != 0 ? e->call_site : p->nodes.data[n.first].tok;
        for (u32 steps = 0; at > 0 && steps < 65536 && !(p->toks.data[at].flags & kPpFileLoc); ++steps) --at;
        Str file = {};
        u32 line = 0;
        if (!pp_presumed(p->pp, p->toks.data[at].loc, &file, &line)) return fail(e, "the place of a call that is not known");
        if (wants_column) {
            u32 column = 0;
            if (!pp_column(p->pp, p->toks.data[at].loc, &column)) return fail(e, "the place of a call that is not known");
            return constant(e, type, column);
        }
        if (wants_function) {
            // The function the call is in, by its name alone. (clang writes its whole
            // signature for __builtin_FUNCSIG; that is not composed here.)
            const Decl& in = p->decls.data[e->fn];
            file = in.name != 0 && in.name < kNameSpecial ? ident_text(s, in.name) : str_lit("");
        }
        if (!wants_file && !wants_function) return constant(e, type, line);
        u64 start = arena_pos(e->scratch);
        char* bytes = static_cast<char*>(arena_push(e->scratch, file.len + 1, 1));
        std::memcpy(bytes, file.data, file.len);
        bytes[file.len] = 0;
        u32 index = e->m->strings.push(Str{reinterpret_cast<const char*>(e->scratch->base) + start, file.len + 1});
        e->m->string_units.push(1);
        char* text = static_cast<char*>(arena_push(e->scratch, 24, 1));
        int len = std::snprintf(text, 24, "@.str.%u", index);
        v.text = Str{text, static_cast<u64>(len)};
        return v;
    }
    if (str_eq(name, str_lit("__builtin_char_memchr")) && argc == 3) {
        // memchr, the C library's.
        Val where = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        Str c = to_scalar(e, rvalue(e, args[1]), Scalar{kInt, 32, true}, false);
        if (e->why != nullptr) return Val{};
        Str count = to_scalar(e, rvalue(e, args[2]), Scalar{kInt, 64, false}, false);
        if (e->why != nullptr) return Val{};
        use_intrinsic(e, "ptr @memchr(ptr, i32, i64)");
        ensure_block(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = call ptr @memchr(ptr %.*s, i32 %.*s, i64 %.*s)\n", S(v.text), S(where.text), S(c), S(count));
        return v;
    }
    if ((str_eq(name, str_lit("__builtin_add_overflow")) || str_eq(name, str_lit("__builtin_sub_overflow")) || str_eq(name, str_lit("__builtin_mul_overflow"))) && argc == 3) {
        // "a op b" stored through the third argument, and whether it did not fit: LLVM's
        // op.with.overflow, when the operands are of the type the result is stored as.
        const Type to = canonical_type(s, body_expr(&e->typer, args[2]).type);
        QualType held = to.kind == TypeKind::Pointer ? canonical(s, to.a) & ~kQualMask : 0;
        Scalar sc = held != 0 ? scalar_of(s, held) : Scalar{};
        if (sc.kind != kInt || sc.bits < 8) return fail(e, "an arithmetic with overflow of these types");
        for (u32 k = 0; k < 2; ++k) {
            QualType operand = canonical(s, body_expr(&e->typer, args[k]).type) & ~kQualMask;
            if (operand != held) return fail(e, "an arithmetic with overflow of these types");
        }
        Val a = rvalue(e, args[0]);
        if (e->why != nullptr) return Val{};
        Val b = rvalue(e, args[1]);
        if (e->why != nullptr) return Val{};
        Val out = rvalue(e, args[2]);
        if (e->why != nullptr) return Val{};
        const char* op = name.data[10] == 'a' ? "add" : name.data[10] == 's' ? "sub" : "mul";
        const char* ty = reg_type(sc);
        char declaration[96] = {};  // plain-data-ok: snprintf fills it
        std::snprintf(declaration, sizeof(declaration), "{ %s, i1 } @llvm.%c%s.with.overflow.%s(%s, %s)", ty, sc.is_signed ? 's' : 'u', op, ty, ty, ty);
        use_intrinsic(e, declaration);
        ensure_block(e);
        Str pair = temp_name(e);
        Str sum = temp_name(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = call { %s, i1 } @llvm.%c%s.with.overflow.%s(%s %.*s, %s %.*s)\n", S(pair), ty, sc.is_signed ? 's' : 'u', op, ty, ty, S(a.text), ty, S(b.text));
        putf(e->out, "  %.*s = extractvalue { %s, i1 } %.*s, 0\n  store %s %.*s, ptr %.*s, align %u\n", S(sum), ty, S(pair), ty, S(sum), S(out.text), scalar_align(sc));
        putf(e->out, "  %.*s = extractvalue { %s, i1 } %.*s, 1\n", S(v.text), ty, S(pair));
        return v;
    }
    if ((str_eq(name, str_lit("__builtin_assume")) || str_eq(name, str_lit("__assume"))) && argc == 1) {
        // What the program promises is true: nothing is made of it, and it is not evaluated.
        return v;
    }
    if (str_eq(name, str_lit("_mm_prefetch")) && argc == 2) {
        // A hint to bring memory near: LLVM's prefetch, reading, with the hint's locality.
        Val where = rvalue(e, args[0]);
        Value hint = {};
        Why hint_why = Why::None;
        if (e->why != nullptr) return Val{};
        if (where.scalar.kind != kPointer || !eval_node(s, args[1], e->typer.env, &hint, &hint_why)) return fail(e, "a prefetch with a hint that is not a constant");
        use_intrinsic(e, "void @llvm.prefetch.p0(ptr, i32, i32, i32)");
        ensure_block(e);
        putf(e->out, "  call void @llvm.prefetch.p0(ptr %.*s, i32 %u, i32 %u, i32 1)\n", S(where.text), static_cast<u32>((hint.bits >> 2) & 1), static_cast<u32>(hint.bits & 3));
        return v;
    }
    if ((str_eq(name, str_lit("__va_start")) || str_eq(name, str_lit("__builtin_va_start"))) && argc >= 1) {
        // "va_start(ap, last)": ap (given by its address to __va_start, by itself to the
        // other) points past the parameters written, at those the call gave beyond them.
        bool by_address = str_eq(name, str_lit("__va_start"));
        Val list = by_address ? rvalue(e, args[0]) : with_address(e, expr(e, args[0]));
        if (e->why != nullptr) return Val{};
        if (!(e->s->p->decls.data[e->fn].kind == DeclKind::Function)) return fail(e, "va_start outside a function");
        if ((by_address && list.scalar.kind != kPointer) || (!by_address && !list.is_lvalue)) return fail(e, "va_start of something that is not a list");
        use_intrinsic(e, "void @llvm.va_start.p0(ptr)");
        ensure_block(e);
        putf(e->out, "  call void @llvm.va_start.p0(ptr %.*s)\n", S(list.text));
        return v;
    }
    if (str_eq(name, str_lit("__builtin_va_copy")) && argc == 2) {
        // "va_copy(dest, src)": dest goes on from where src is.
        Val dest = with_address(e, expr(e, args[0]));
        Val src = with_address(e, expr(e, args[1]));
        if (e->why != nullptr) return Val{};
        if (!dest.is_lvalue || !src.is_lvalue) return fail(e, "va_copy of something that is not a list");
        use_intrinsic(e, "void @llvm.va_copy.p0(ptr, ptr)");
        ensure_block(e);
        putf(e->out, "  call void @llvm.va_copy.p0(ptr %.*s, ptr %.*s)\n", S(dest.text), S(src.text));
        return v;
    }
    if (str_eq(name, str_lit("__builtin_va_end")) && argc == 1) {
        // "va_end(ap)": the list is done with.
        Val list = with_address(e, expr(e, args[0]));
        if (e->why != nullptr) return Val{};
        if (!list.is_lvalue) return fail(e, "va_end of something that is not a list");
        use_intrinsic(e, "void @llvm.va_end.p0(ptr)");
        ensure_block(e);
        putf(e->out, "  call void @llvm.va_end.p0(ptr %.*s)\n", S(list.text));
        return v;
    }
    // (__builtin_verbose_trap's two strings say why, for a debugger: the trap is what is generated.)
    bool verbose_trap = str_eq(name, str_lit("__builtin_verbose_trap")) && argc == 2;
    if (verbose_trap) name = str_lit("__builtin_trap");
    if ((str_eq(name, str_lit("__builtin_unreachable")) || str_eq(name, str_lit("__builtin_trap")) || str_eq(name, str_lit("__debugbreak"))) && (argc == 0 || verbose_trap)) {
        ensure_block(e);
        if (str_eq(name, str_lit("__builtin_unreachable"))) {
            put(e->out, str_lit("  unreachable\n"));
            e->terminated = true;
        } else if (str_eq(name, str_lit("__builtin_trap"))) {
            use_intrinsic(e, "void @llvm.trap()");
            put(e->out, str_lit("  call void @llvm.trap()\n  unreachable\n"));
            e->terminated = true;
        } else {
            use_intrinsic(e, "void @llvm.debugtrap()");
            put(e->out, str_lit("  call void @llvm.debugtrap()\n"));
        }
        return v;
    }
    if ((str_eq(name, str_lit("_exception_info")) || str_eq(name, str_lit("_exception_code"))) && argc == 0) {
        // GetExceptionInformation() and GetExceptionCode() in a filter: the EXCEPTION_POINTERS
        // the filter is given, and the code in the EXCEPTION_RECORD it points to first.
        if (!e->seh_filter) return fail(e, "an exception's information outside a filter");
        ensure_block(e);
        if (str_eq(name, str_lit("_exception_info"))) {
            v.text = str_lit("%seh.info");
            return v;
        }
        Str record = temp_name(e);
        v.text = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %%seh.info, align 8\n  %.*s = load i32, ptr %.*s, align 4\n", S(record), S(v.text), S(record));
        return v;
    }
    if ((str_eq(name, str_lit("_ReadWriteBarrier")) || str_eq(name, str_lit("_ReadBarrier")) || str_eq(name, str_lit("_WriteBarrier"))) && argc == 0) {
        // Memory is not to be reordered across it by the compiler: a fence for this thread.
        ensure_block(e);
        put(e->out, str_lit("  fence syncscope(\"singlethread\") seq_cst\n"));
        return v;
    }
    {
        // The processor's fences: "_mm_sfence()" and the others.
        static const char* const fences[][2] = {
            {"_mm_sfence", "llvm.x86.sse.sfence"}, {"_mm_lfence", "llvm.x86.sse2.lfence"}, {"_mm_mfence", "llvm.x86.sse2.mfence"}};
        for (const auto& f : fences) {
            if (!str_eq(name, str_from_cstr(f[0])) || argc != 0) continue;
            char decl[64] = {};
            std::snprintf(decl, sizeof decl, "void @%s()", f[1]);
            use_intrinsic(e, decl);
            ensure_block(e);
            putf(e->out, "  call void @%s()\n", f[1]);
            return v;
        }
    }
    if (str_eq(name, str_lit("_alloca")) && argc == 1) {
        // Memory in the function's frame until it returns.
        Val bytes = rvalue(e, args[0]);
        Str count = to_scalar(e, bytes, Scalar{kInt, 64, false, 0, false}, false);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Val made = {};
        made.type = type;
        made.scalar = Scalar{kPointer, 64, false, 0, false};
        made.text = temp_name(e);
        putf(e->out, "  %.*s = alloca i8, i64 %.*s, align 16\n", S(made.text), S(count));
        return made;
    }
    {
        // "_BitScanForward(&index, mask)": the index of the lowest set bit of the mask
        // (Reverse: the highest) is written and 1 returned, or for no bit 0, the index as it was.
        bool forward32 = str_eq(name, str_lit("_BitScanForward"));
        bool forward64 = str_eq(name, str_lit("_BitScanForward64"));
        bool reverse32 = str_eq(name, str_lit("_BitScanReverse"));
        bool reverse64 = str_eq(name, str_lit("_BitScanReverse64"));
        if ((forward32 || forward64 || reverse32 || reverse64) && argc == 2) {
            u32 width = forward64 || reverse64 ? 64 : 32;
            const char* ty = width == 64 ? "i64" : "i32";
            bool forward = forward32 || forward64;
            Val where = rvalue(e, args[0]);
            Val mask = rvalue(e, args[1]);
            Str value = to_scalar(e, mask, Scalar{kInt, static_cast<u8>(width), false, 0, false}, false);
            if (e->why != nullptr) return Val{};
            if (where.scalar.kind != kPointer) return fail(e, "a bit scan whose index is not given by its address");
            if (forward) {
                use_intrinsic(e, width == 64 ? "i64 @llvm.cttz.i64(i64, i1)" : "i32 @llvm.cttz.i32(i32, i1)");
            } else {
                use_intrinsic(e, width == 64 ? "i64 @llvm.ctlz.i64(i64, i1)" : "i32 @llvm.ctlz.i32(i32, i1)");
            }
            ensure_block(e);
            Str none = temp_name(e);
            Str counted = temp_name(e);
            putf(e->out, "  %.*s = icmp eq %s %.*s, 0\n", S(none), ty, S(value));
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s, i1 true)\n", S(counted), ty, forward ? "cttz" : "ctlz", ty, ty, S(value));
            Str index = counted;
            if (!forward) {
                index = temp_name(e);
                putf(e->out, "  %.*s = sub %s %u, %.*s\n", S(index), ty, width - 1, S(counted));
            }
            if (width == 64) {
                Str narrow = temp_name(e);
                putf(e->out, "  %.*s = trunc i64 %.*s to i32\n", S(narrow), S(index));
                index = narrow;
            }
            Str old = temp_name(e);
            Str kept = temp_name(e);
            putf(e->out, "  %.*s = load i32, ptr %.*s, align 4\n", S(old), S(where.text));
            putf(e->out, "  %.*s = select i1 %.*s, i32 %.*s, i32 %.*s\n", S(kept), S(none), S(old), S(index));
            putf(e->out, "  store i32 %.*s, ptr %.*s, align 4\n", S(kept), S(where.text));
            Val made = {};
            made.scalar = Scalar{kInt, 8, false, 0, false};
            made.text = temp_name(e);
            Str found = temp_name(e);
            putf(e->out, "  %.*s = xor i1 %.*s, true\n", S(found), S(none));
            putf(e->out, "  %.*s = zext i1 %.*s to i8\n", S(made.text), S(found));
            return convert(e, made, type, false);
        }
    }
    if ((str_eq(name, str_lit("__builtin_ia32_addcarryx_u32")) || str_eq(name, str_lit("__builtin_ia32_addcarryx_u64")) ||
         str_eq(name, str_lit("__builtin_ia32_subborrow_u32")) || str_eq(name, str_lit("__builtin_ia32_subborrow_u64"))) &&
        argc == 4) {
        // "addcarryx_u64(carry, x, y, &sum)": x + y + carry, written to *sum, and the carry out;
        // subborrow the same of x - (y + borrow). LLVM's x86 intrinsic gives both.
        bool add = name.data[15] == 'a';
        u8 width = name.data[name.len - 2] == '6' ? 64 : 32;
        Scalar wide = {kInt, width, false, 0, false};
        Scalar byte = {kInt, 8, false, 0, false};
        Val c = rvalue(e, args[0]);
        Str carry = to_scalar(e, c, byte, false);
        Val a = rvalue(e, args[1]);
        Str x = to_scalar(e, a, wide, false);
        Val b = rvalue(e, args[2]);
        Str y = to_scalar(e, b, wide, false);
        Val where = rvalue(e, args[3]);
        if (e->why != nullptr) return Val{};
        if (where.scalar.kind != kPointer) return fail(e, "a carry builtin whose result has no address");
        ensure_block(e);
        const char* ty = width == 64 ? "i64" : "i32";
        const char* op = add ? "addcarry" : "subborrow";
        use_intrinsic(e, add ? (width == 64 ? "{ i8, i64 } @llvm.x86.addcarry.64(i8, i64, i64)" : "{ i8, i32 } @llvm.x86.addcarry.32(i8, i32, i32)")
                             : (width == 64 ? "{ i8, i64 } @llvm.x86.subborrow.64(i8, i64, i64)" : "{ i8, i32 } @llvm.x86.subborrow.32(i8, i32, i32)"));
        Str pair = temp_name(e);
        Str sum = temp_name(e);
        putf(e->out, "  %.*s = call { i8, %s } @llvm.x86.%s.%u(i8 %.*s, %s %.*s, %s %.*s)\n", S(pair), ty, op, unsigned{width}, S(carry), ty, S(x), ty, S(y));
        putf(e->out, "  %.*s = extractvalue { i8, %s } %.*s, 1\n", S(sum), ty, S(pair));
        putf(e->out, "  store %s %.*s, ptr %.*s, align %u\n", ty, S(sum), S(where.text), unsigned{width} / 8);
        Val made = {};
        made.scalar = byte;
        made.text = temp_name(e);
        putf(e->out, "  %.*s = extractvalue { i8, %s } %.*s, 0\n", S(made.text), ty, S(pair));
        return convert(e, made, type, false);
    }
    if ((str_eq(name, str_lit("_umul128")) || str_eq(name, str_lit("_mul128")) || str_eq(name, str_lit("__umulh")) || str_eq(name, str_lit("__mulh"))) &&
        (argc == 2 || argc == 3)) {
        // The whole product of two 64-bit integers: "_umul128(a, b, &high)" returns the low
        // half and writes the high; "__umulh(a, b)" returns the high half.
        bool is_signed = name.data[1] == 'm' || str_eq(name, str_lit("__mulh"));
        bool high_only = name.data[1] == '_';
        if (argc != (high_only ? 2u : 3u)) return fail(e, "a 128-bit product with these arguments");
        Scalar wide = {kInt, 64, is_signed, 0, false};
        Val a = rvalue(e, args[0]);
        Str x = to_scalar(e, a, wide, false);
        Val b = rvalue(e, args[1]);
        Str y = to_scalar(e, b, wide, false);
        Val where = {};
        if (!high_only) where = rvalue(e, args[2]);
        if (e->why != nullptr) return Val{};
        if (!high_only && where.scalar.kind != kPointer) return fail(e, "a 128-bit product whose high half has no address");
        ensure_block(e);
        const char* extend = is_signed ? "sext" : "zext";
        Str xw = temp_name(e);
        Str yw = temp_name(e);
        Str product = temp_name(e);
        Str shifted = temp_name(e);
        Str high = temp_name(e);
        putf(e->out, "  %.*s = %s i64 %.*s to i128\n", S(xw), extend, S(x));
        putf(e->out, "  %.*s = %s i64 %.*s to i128\n", S(yw), extend, S(y));
        putf(e->out, "  %.*s = mul i128 %.*s, %.*s\n", S(product), S(xw), S(yw));
        putf(e->out, "  %.*s = %s i128 %.*s, 64\n", S(shifted), is_signed ? "ashr" : "lshr", S(product));
        putf(e->out, "  %.*s = trunc i128 %.*s to i64\n", S(high), S(shifted));
        Val made = {};
        made.scalar = wide;
        if (high_only) {
            made.text = high;
        } else {
            putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(high), S(where.text));
            made.text = temp_name(e);
            putf(e->out, "  %.*s = trunc i128 %.*s to i64\n", S(made.text), S(product));
        }
        return convert(e, made, type, false);
    }
    if (v.scalar.kind == kVector || (argc != 0 && scalar_of(s, body_expr(&e->typer, args[0]).type).kind == kVector)) {
        bool vector_handled = false;
        Val made = vector_builtin(e, name, type, args, argc, n.first, &vector_handled);
        if (vector_handled) return made;
    }
    // One or two integers in, an integer out: LLVM's intrinsic on the argument's width, and
    // the result brought to the type the function is declared to return.
    struct Bits {
        const char* name;
        u8 bits;
        const char* op;     // the intrinsic, without its width
        u8 operands;        // 1: f(x); 2: f(x, x, n), a rotation; 3: f(x, true), a count that is undefined for 0; 4: f(x), the bytes reversed;
                            // 5: f(x, false), a count that is the width for 0
    };
    static const Bits bits[] = {
        {"__builtin_popcount", 32, "ctpop", 1},     {"__builtin_popcountll", 64, "ctpop", 1},
        {"__popcnt", 32, "ctpop", 1},               {"__popcnt64", 64, "ctpop", 1},
        {"__builtin_clz", 32, "ctlz", 3},           {"__builtin_clzll", 64, "ctlz", 3},
        {"__builtin_ctz", 32, "cttz", 3},           {"__builtin_ctzll", 64, "cttz", 3},
        {"__builtin_rotateleft32", 32, "fshl", 2},  {"__builtin_rotateleft64", 64, "fshl", 2},
        {"__builtin_rotateright32", 32, "fshr", 2}, {"__builtin_rotateright64", 64, "fshr", 2},
        {"__builtin_bswap16", 16, "bswap", 4},      {"__builtin_bswap32", 32, "bswap", 4},
        {"__builtin_bswap64", 64, "bswap", 4},
        {"__lzcnt16", 16, "ctlz", 5},               {"__lzcnt", 32, "ctlz", 5},
        {"__lzcnt64", 64, "ctlz", 5},
        {"__builtin_ia32_tzcnt_u16", 16, "cttz", 5}, {"__builtin_ia32_tzcnt_u32", 32, "cttz", 5},
        {"__builtin_ia32_tzcnt_u64", 64, "cttz", 5},
    };
    for (const Bits& b : bits) {
        if (!str_eq(name, str_from_cstr(b.name))) continue;
        if (argc != (b.operands == 2 ? 2u : 1u)) break;
        Scalar wide = {kInt, b.bits, false};
        Val x = rvalue(e, args[0]);
        Str value = to_scalar(e, x, wide, false);
        Str count = {};
        if (b.operands == 2) {
            Val y = rvalue(e, args[1]);
            count = to_scalar(e, y, wide, false);
        }
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Val made = {};
        made.scalar = wide;
        made.text = temp_name(e);
        const char* ty = b.bits == 16 ? "i16" : b.bits == 32 ? "i32" : "i64";
        // (The declarations are spelled out: there are few.)
        if (b.operands == 4) {
            use_intrinsic(e, b.bits == 16 ? "i16 @llvm.bswap.i16(i16)" : b.bits == 32 ? "i32 @llvm.bswap.i32(i32)" : "i64 @llvm.bswap.i64(i64)");
            putf(e->out, "  %.*s = call %s @llvm.bswap.%s(%s %.*s)\n", S(made.text), ty, ty, ty, S(value));
        } else if (b.operands == 1) {
            use_intrinsic(e, b.bits == 32 ? "i32 @llvm.ctpop.i32(i32)" : "i64 @llvm.ctpop.i64(i64)");
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s)\n", S(made.text), ty, b.op, ty, ty, S(value));
        } else if (b.operands == 5) {
            // (MSVC's "__lzcnt" and the tzcnt builtins: the lzcnt and tzcnt instructions, which
            // give the width for a zero.)
            bool leading = b.op[2] == 'l';
            use_intrinsic(e, leading ? (b.bits == 16 ? "i16 @llvm.ctlz.i16(i16, i1)" : b.bits == 32 ? "i32 @llvm.ctlz.i32(i32, i1)" : "i64 @llvm.ctlz.i64(i64, i1)")
                                     : (b.bits == 16 ? "i16 @llvm.cttz.i16(i16, i1)" : b.bits == 32 ? "i32 @llvm.cttz.i32(i32, i1)" : "i64 @llvm.cttz.i64(i64, i1)"));
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s, i1 false)\n", S(made.text), ty, b.op, ty, ty, S(value));
        } else if (b.operands == 3) {
            bool leading = b.op[2] == 'l';
            use_intrinsic(e, leading ? (b.bits == 32 ? "i32 @llvm.ctlz.i32(i32, i1)" : "i64 @llvm.ctlz.i64(i64, i1)")
                                     : (b.bits == 32 ? "i32 @llvm.cttz.i32(i32, i1)" : "i64 @llvm.cttz.i64(i64, i1)"));
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s, i1 true)\n", S(made.text), ty, b.op, ty, ty, S(value));
        } else {
            bool left = b.op[3] == 'l';
            use_intrinsic(e, left ? (b.bits == 32 ? "i32 @llvm.fshl.i32(i32, i32, i32)" : "i64 @llvm.fshl.i64(i64, i64, i64)")
                                  : (b.bits == 32 ? "i32 @llvm.fshr.i32(i32, i32, i32)" : "i64 @llvm.fshr.i64(i64, i64, i64)"));
            putf(e->out, "  %.*s = call %s @llvm.%s.%s(%s %.*s, %s %.*s, %s %.*s)\n", S(made.text), ty, b.op, ty, ty, S(value), ty, S(value), ty, S(count));
        }
        return convert(e, made, type, false);
    }
    *handled = false;
    return Val{};
}

// Whether the class `type` is, or a base of it, declares the allocation function `name` of
// its own (operator new or delete): those are not called here yet. True too if that is not
// known.
bool own_allocation(Sema* s, QualType type, u32 name) {
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    return lookup_in_class(s, c.a, c.d, name, &found, &inst, &why, 0) != Found::No;
}

// "new T", "new T(args)", "new T{args}", "new T[n]" and "new (p) T(args)". The memory is the
// global operator new's, or for the last the pointer given (the form that allocates nothing,
// "operator new(size_t, void*)"); then the object is made there.
Val new_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0 || canonical_type(s, typed.type).kind != TypeKind::Pointer) return fail(e, "new with no type");
    QualType made = canonical_type(s, typed.type).a & ~kQualMask;
    u32 placement = 0;
    u32 bound = 0;
    u32 init = 0;
    bool has_init = false;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        NodeKind kind = p->nodes.data[child].kind;
        if (kind == NodeKind::NewPlacement) {
            placement = child;
        } else if (kind == NodeKind::ParenInit || kind == NodeKind::InitList) {
            init = child;
            has_init = true;
        } else if (kind != NodeKind::Type) {
            if (bound != 0) return fail(e, "new of an array of arrays");
            bound = child;
        }
    }
    if (canonical_type(s, made).kind == TypeKind::Closure && bound == 0 && init != 0) {
        // A lambda's closure, "new (Storage) TCallable(Forward<F>(F))": the memory, then the
        // closure made in it as a member of that type would be.
        u32 bytes = 0;
        u32 closure_align = 1;
        if (!closure_size(e, made, &bytes, &closure_align)) return Val{};
        Val memory = {};
        memory.type = typed.type;
        memory.scalar = Scalar{kPointer, 64, false};
        if (placement != 0) {
            u32 where = p->nodes.data[placement].first;
            Expr where_typed = where != 0 ? body_expr(&e->typer, where) : Expr{};
            TypeKind where_kind = where_typed.type != 0 ? canonical_type(s, where_typed.type).kind : TypeKind::None;
            if (where == 0 || p->nodes.data[where].next != 0 || (where_kind != TypeKind::Pointer && where_kind != TypeKind::Array)) {
                return fail(e, "new of a closure with these placement arguments");
            }
            memory.text = rvalue(e, where).text;
        } else {
            ensure_block(e);
            memory.text = temp_name(e);
            putf(e->out, "  %.*s = call noundef nonnull ptr @\"??2@YAPEAX_K@Z\"(i64 %u)\n", S(memory.text), bytes);
            e->m->uses_new = true;
        }
        if (e->why != nullptr) return Val{};
        closure_into(e, init, memory.text, made);
        return memory;
    }
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (canonical_type(s, made).kind == TypeKind::Array || !sema_size_align(s, made, &size, &align, &why) || size == 0) return fail(e, "new of this type");
    Scalar sc = scalar_of(s, made);
    bool is_class = canonical_type(s, made).kind == TypeKind::Record;
    if (is_class && plain_layout(s, made) == nullptr) return fail(e, "new of a class that is not plain");
    if (!is_class && (sc.kind == kNone || sc.kind == kVoid)) return fail(e, "new of this type");
    Val v = {};
    v.type = typed.type;
    v.scalar = Scalar{kPointer, 64, false};
    if (placement != 0) {
        // The memory is given: one argument that is a pointer.
        u32 where = p->nodes.data[placement].first;
        if (where == 0) return fail(e, "new with these placement arguments");
        Expr where_typed = body_expr(&e->typer, where);
        TypeKind where_kind = where_typed.type != 0 ? canonical_type(s, where_typed.type).kind : TypeKind::None;
        bool given_memory = p->nodes.data[where].next == 0 && (where_kind == TypeKind::Pointer || where_kind == TypeKind::Array);
        if (bound != 0) {
            // An array, "new (FMemStack::Get()) T[n]", of elements nothing makes or ends: an
            // operator new[] of the program's, given the bytes and what is written.
            u32 allocator = 0;
            u32 allocator_inst = 0;
            bool plain = !has_init && (!is_class || (default_does_nothing(e, made, 0) && !needs_destruction(s, made, 0)));
            if (!plain) return fail(e, "new with these placement arguments");
            if (given_memory) {
                // "new (Buffer) T[n]": the memory given, with nothing in front of the elements.
                Val given = rvalue(e, where);
                if (e->why != nullptr) return Val{};
                v.text = given.text;
                return v;
            }
            if (!body_callee(&e->typer, node, &allocator, &allocator_inst)) return fail(e, "new with these placement arguments");
            u32 given[kMaxCallArgs] = {};
            u32 given_count = 0;
            for (u32 arg = where; arg != 0; arg = p->nodes.data[arg].next) {
                if (given_count == kMaxCallArgs) return fail(e, "new with these placement arguments");
                given[given_count++] = arg;
            }
            Val count = rvalue(e, bound);
            Str elements = to_scalar(e, count, Scalar{kInt, 64, false}, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str bytes = temp_name(e);
            putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(elements), static_cast<unsigned long long>(size));
            e->leading = bytes;
            Val memory = emit_call(e, node, allocator, allocator_inst, 0, false, given, given_count, false);
            if (e->why != nullptr) return Val{};
            if (memory.scalar.kind != kPointer) return fail(e, "new with these placement arguments");
            v.text = memory.text;
            return v;
        }
        u32 allocator = 0;
        u32 allocator_inst = 0;
        if (given_memory) {
            Val given = rvalue(e, where);
            if (e->why != nullptr) return Val{};
            v.text = given.text;
        } else if (body_callee(&e->typer, node, &allocator, &allocator_inst)) {
            // An operator new of the program's, given the size and what is written: the
            // memory is what it returns.
            u32 given[kMaxCallArgs] = {};
            u32 given_count = 0;
            for (u32 arg = where; arg != 0; arg = p->nodes.data[arg].next) {
                if (given_count == kMaxCallArgs) return fail(e, "new with these placement arguments");
                given[given_count++] = arg;
            }
            char* text = static_cast<char*>(arena_push(e->scratch, 24, 1));
            int len = std::snprintf(text, 24, "%llu", static_cast<unsigned long long>(size));
            e->leading = Str{text, static_cast<u64>(len)};
            Val memory = emit_call(e, node, allocator, allocator_inst, 0, false, given, given_count, false);
            if (e->why != nullptr) return Val{};
            if (memory.scalar.kind != kPointer) return fail(e, "new with these placement arguments");
            v.text = memory.text;
        } else {
            return fail(e, "new with these placement arguments");
        }
    } else {
        if (align > 16 && bound != 0) return fail(e, "new of an array of a type aligned more than the allocator aligns");
        u32 allocator = 0;
        u32 allocator_inst = 0;
        if (own_allocation(s, made, bound != 0 ? kNameOperatorNewArray : kNameOperatorNew)) {
            // The class's own "operator new(size_t)": given the size, the memory is what it returns.
            if (bound != 0 || !body_callee(&e->typer, node, &allocator, &allocator_inst) || home_scope(p, allocator).kind != ScopeKind::Class) {
                return fail(e, "new of a class with its own operator new");
            }
            Val alignment = {};
            if (align > 16) {
                // A type aligned more than the allocator aligns: the class's form told the alignment,
                // "operator new(size_t, std::align_val_t)", where it declares one.
                const Decl& ad = p->decls.data[allocator];
                const u32* latest = p->names.find((u64{ad.scope} << 32) | ad.name);
                u32 aligned = 0;
                for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 32 && aligned == 0; x = p->decls.data[x].prev_named, ++steps) {
                    if (p->decls.data[x].scope != ad.scope || p->decls.data[x].kind != DeclKind::Function) continue;
                    QualType xt = decl_type(s, x, allocator_inst);
                    const Type xf = xt != 0 && !is_unresolved(s, xt) ? canonical_type(s, xt) : Type{};
                    if (xf.kind == TypeKind::Function && xf.c == 2 && canonical_type(s, s->type_lists.data[xf.b + 1]).kind == TypeKind::Enum) {
                        aligned = x;
                        alignment.type = s->type_lists.data[xf.b + 1];
                    }
                }
                if (aligned != 0) {
                    allocator = aligned;
                    char* align_text = static_cast<char*>(arena_push(e->scratch, 16, 1));
                    int align_len = std::snprintf(align_text, 16, "%u", align);
                    alignment.text = Str{align_text, static_cast<u64>(align_len)};
                    alignment.scalar = scalar_of(s, alignment.type);
                }
            }
            char* text = static_cast<char*>(arena_push(e->scratch, 24, 1));
            int len = std::snprintf(text, 24, "%llu", static_cast<unsigned long long>(size));
            e->leading = Str{text, static_cast<u64>(len)};
            if (alignment.text.len != 0) {
                e->call_given = &alignment;
                e->call_given_count = 1;
                e->call_type = canonical_type(s, decl_type(s, allocator, allocator_inst)).a;
            }
            Val memory = emit_call(e, node, allocator, allocator_inst, 0, false, nullptr, 0, false);
            if (e->why != nullptr) return Val{};
            if (memory.scalar.kind != kPointer) return fail(e, "new of a class with its own operator new");
            v.text = memory.text;
        } else if (bound != 0) {
            // Objects of a class are each made by its default constructor, unless that does
            // nothing. An array of objects with destructors keeps its length in 8 bytes before
            // it, for delete[].
            bool made_each = false;
            bool counted = false;
            if (is_class) {
                made_each = !default_does_nothing(e, made, 0);
                counted = needs_destruction(s, made, 0);
                if (made_each && has_init) return fail(e, "new of an array of objects with a constructor, with initializers");
            }
            Val count = rvalue(e, bound);
            Str elements = to_scalar(e, count, Scalar{kInt, 64, false}, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str bytes = temp_name(e);
            putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(elements), static_cast<unsigned long long>(size));
            if (counted) {
                Str with_count = temp_name(e);
                putf(e->out, "  %.*s = add i64 %.*s, 8\n", S(with_count), S(bytes));
                Str memory = temp_name(e);
                putf(e->out, "  %.*s = call noundef nonnull ptr @\"??_U@YAPEAX_K@Z\"(i64 %.*s)\n", S(memory), S(with_count));
                putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(elements), S(memory));
                v.text = offset_address(e, memory, 8);
            } else {
                v.text = temp_name(e);
                putf(e->out, "  %.*s = call noundef nonnull ptr @\"??_U@YAPEAX_K@Z\"(i64 %.*s)\n", S(v.text), S(bytes));
            }
            e->m->uses_new_array = true;
            if (made_each) {
                // In order, from the first.
                Str index = temp_slot(e, 8, 8);
                if (e->why != nullptr) return Val{};
                putf(e->out, "  store i64 0, ptr %.*s, align 8\n", S(index));
                u32 head = e->labels++;
                u32 body = e->labels++;
                u32 done = e->labels++;
                branch(e, head);
                begin_block(e, head);
                Str at = temp_name(e);
                Str more = temp_name(e);
                putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(at), S(index));
                putf(e->out, "  %.*s = icmp ult i64 %.*s, %.*s\n", S(more), S(at), S(elements));
                branch_if(e, more, body, done);
                begin_block(e, body);
                Str element = temp_name(e);
                putf(e->out, "  %.*s = getelementptr inbounds [%llu x i8], ptr %.*s, i64 %.*s\n", S(element), static_cast<unsigned long long>(size), S(v.text), S(at));
                construct_into(e, made & ~kQualMask, 0, true, element);
                if (e->why != nullptr) return Val{};
                ensure_block(e);
                Str next = temp_name(e);
                putf(e->out, "  %.*s = add i64 %.*s, 1\n", S(next), S(at));
                putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(next), S(index));
                branch(e, head);
                begin_block(e, done);
            }
            if (has_init) {
                // "new T[n]()": zeros.
                if (p->nodes.data[init].first != 0 && (is_class || p->nodes.data[init].kind != NodeKind::InitList)) return fail(e, "new of an array with initializers");
                e->m->uses_memset = true;
                putf(e->out, "  call void @llvm.memset.p0.i64(ptr align 1 %.*s, i8 0, i64 %.*s, i1 false)\n", S(v.text), S(bytes));
                // "new char[n]{0}" of numbers or pointers: the first elements from the
                // initializers, and the rest zeros.
                u64 at = 0;
                for (u32 item = p->nodes.data[init].first; item != 0 && e->why == nullptr; item = p->nodes.data[item].next, ++at) {
                    NodeKind item_kind = p->nodes.data[item].kind;
                    if (item_kind == NodeKind::Pack || item_kind == NodeKind::InitList || item_kind == NodeKind::Designator) return fail(e, "new of an array with initializers");
                    Val given = rvalue(e, item);
                    if (e->why != nullptr) return Val{};
                    Val value = convert(e, given, made, false);
                    if (e->why != nullptr) return Val{};
                    ensure_block(e);
                    store(e, value, at == 0 ? v.text : offset_address(e, v.text, at * size));
                }
            }
            return v;
        } else {
            // The global operator new. (Not after a class's own: its memory is the object's.)
            ensure_block(e);
            v.text = temp_name(e);
            if (align > 16) {
                // "operator new(size_t, std::align_val_t)": a type aligned more than the allocator aligns.
                putf(e->out, "  %.*s = call noundef nonnull ptr @\"??2@YAPEAX_KW4align_val_t@std@@@Z\"(i64 %llu, i64 %u)\n", S(v.text), static_cast<unsigned long long>(size), align);
                e->m->uses_new_aligned = true;
            } else {
                putf(e->out, "  %.*s = call noundef nonnull ptr @\"??2@YAPEAX_K@Z\"(i64 %llu)\n", S(v.text), static_cast<unsigned long long>(size));
                e->m->uses_new = true;
            }
        }
    }
    if (is_class) {
        construct_into(e, made, init, true, v.text);
        return v;
    }
    if (!has_init) return v;  // a number or a pointer with no initializer is left as it is
    const Node& in = p->nodes.data[init];
    if (in.first != in.last) return fail(e, "new of a number from several initializers");
    // ("new (p) T(std::forward<A>(a)...)" with a pack of no elements: as "new (p) T()", zero.)
    bool none_given = in.first == 0;
    if (!none_given && p->nodes.data[in.first].kind == NodeKind::Pack) {
        PackUse use = {};
        if (body_pack_use(&e->typer, in.first, &use) && use.count == 0) none_given = true;
    }
    Val value = {};
    if (none_given) {
        value.scalar = sc;
        value.text = zero_text(s, made, sc);
    } else {
        // (An object of a class: direct-initialization, an explicit conversion function to the
        // type too, "new bool(SharedPtr)".)
        Val given = expr(e, in.first);
        if (e->why == nullptr && given.is_lvalue && given.scalar.kind == kNone && canonical_type(s, given.type).kind == TypeKind::Record) {
            given = through_conversion_to(e, given, made);
        } else if (given.is_lvalue) {
            given = load(e, given);
        }
        value = convert(e, given, made, false);
    }
    store(e, value, v.text);
    return v;
}

// The mangled name of the destructor "delete" calls for class `type`: "??_G", the class, and
// how a virtual member function with the destructor's access that takes an unsigned int and
// returns a pointer is written. On the module's scratch arena; empty if the class has no name.
Str deleter_name(Module* m, QualType type) {
    Sema* s = m->s;
    const Parser* p = s->p;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, type, &why);
    if (layout == nullptr) return Str{};
    u32 declared = 0;
    for (u32 c = p->decls.data[layout->decl].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Function && p->decls.data[c].name == kNameDestructor && !(p->decls.data[c].flags & kDeclFriend)) declared = c;
    }
    u8 access = declared != 0 ? p->decls.data[declared].reserved & kDeclAccessMask : kDeclPublic;
    u64 start = arena_pos(m->scratch);
    put(m->scratch, str_lit("??_G"));
    if (!sema_mangle_class(s, type, m->scratch)) {
        arena_reset_to(m->scratch, start);
        return Str{};
    }
    put(m->scratch, access == kDeclPrivate ? str_lit("E") : access == kDeclProtected ? str_lit("M") : str_lit("U"));
    put(m->scratch, str_lit("EAAPEAXI@Z"));
    return Str{reinterpret_cast<const char*>(m->scratch->base) + start, arena_pos(m->scratch) - start};
}

// "delete p" and "delete[] p": nothing for a null pointer; else the object is ended and its
// memory given to the global operator delete, with the object's size for the first form.
Val delete_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    bool is_array = n.op == 1;
    Expr operand = n.first != 0 ? body_expr(&e->typer, n.first) : Expr{};
    if (operand.type == 0 || canonical_type(s, operand.type).kind != TypeKind::Pointer) return fail(e, "delete of something that is not a pointer");
    QualType held = canonical_type(s, operand.type).a & ~kQualMask;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    bool is_class = canonical_type(s, held).kind == TypeKind::Record;
    bool by_table = false;
    u32 table_slot = 0;
    u64 table_at = 0;
    if (canonical_type(s, held).kind == TypeKind::Builtin && canonical_type(s, held).builtin == Builtin::Void) return fail(e, "delete of a pointer to void");
    if (canonical_type(s, held).kind == TypeKind::Array || !sema_size_align(s, held, &size, &align, &why) || size == 0) return fail(e, "delete of this type");
    if (align > 16 && is_array) return fail(e, "delete of an array of a type aligned more than the allocator aligns");
    if (is_class) {
        const RecordLayout* layout = plain_layout(s, held);
        if (layout == nullptr) return fail(e, "delete of a class that is not plain");
        if (layout->flags & kLayoutPolymorphic) {
            // Through a virtual destructor the object's own class says what is ended and how
            // much is freed: the function in its table's destructor slot does both.
            // (Its slot is in the first table that has one: the one at the start, but for a
            // class whose destructor overrides a virtual base's.)
            Array<VTableAt> tables = {};
            tables.init(e->scratch);
            if (!sema_vtables(s, layout->decl, layout->inst, &tables)) return fail(e, "delete of an object whose table of virtual functions is not known");
            for (u32 t = 0; t < tables.count && !by_table; ++t) {
                Array<VSlot> slots = {};
                slots.init(e->scratch);
                if (!sema_vtable_at(s, layout->decl, layout->inst, tables.data[t].offset, &slots)) return fail(e, "delete of an object whose table of virtual functions is not known");
                for (u32 i = 0; i < slots.count && !by_table; ++i) {
                    if (slots.data[i].kind != kSlotDestructor) continue;
                    by_table = true;
                    table_slot = i;
                    table_at = tables.data[t].offset;
                }
            }
            if (by_table && is_array) return fail(e, "delete of an array of objects with virtual destructors");
        }
        if (!by_table && own_allocation(s, held, is_array ? kNameOperatorDeleteArray : kNameOperatorDelete)) {
            // The class's own operator delete: through the destructor "delete" calls, which
            // ends the object and calls it (the module defines that one for the class).
            if (is_array) return fail(e, "delete of an array of a class with its own operator delete");
            Str deleter = deleter_name(e->m, held);
            if (deleter.len == 0) return fail(e, "delete of a class with its own operator delete");
            bool listed = false;
            for (u32 k = 0; k < e->m->deleters.count; ++k) listed = listed || e->m->deleters.data[k] == held;
            if (!listed) e->m->deleters.push(held);
            Val pointer = rvalue(e, n.first);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            Str there = temp_name(e);
            u32 yes = e->labels++;
            u32 end = e->labels++;
            putf(e->out, "  %.*s = icmp ne ptr %.*s, null\n", S(there), S(pointer.text));
            branch_if(e, there, yes, end);
            begin_block(e, yes);
            Str ignored = temp_name(e);
            putf(e->out, "  %.*s = call ptr @\"%.*s\"(ptr %.*s, i32 1)\n", S(ignored), S(deleter), S(pointer.text));
            branch(e, end);
            begin_block(e, end);
            Val v = {};
            v.type = type_builtin(s, Builtin::Void);
            v.scalar = Scalar{kVoid, 0, false};
            return v;
        }
    }
    Val pointer = rvalue(e, n.first);
    if (e->why != nullptr) return Val{};
    ensure_block(e);
    Str there = temp_name(e);
    u32 yes = e->labels++;
    u32 end = e->labels++;
    putf(e->out, "  %.*s = icmp ne ptr %.*s, null\n", S(there), S(pointer.text));
    branch_if(e, there, yes, end);
    begin_block(e, yes);
    if (is_array && is_class && needs_destruction(s, held, 0)) {
        // Its length is in the 8 bytes before it: each object is ended, from the last, and
        // the memory freed from there.
        Str memory = temp_name(e);
        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 -8\n", S(memory), S(pointer.text));
        Str length = temp_name(e);
        putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(length), S(memory));
        Str index = temp_slot(e, 8, 8);
        if (e->why != nullptr) return Val{};
        putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(length), S(index));
        u32 head = e->labels++;
        u32 body = e->labels++;
        u32 done = e->labels++;
        branch(e, head);
        begin_block(e, head);
        Str at = temp_name(e);
        Str more = temp_name(e);
        putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(at), S(index));
        putf(e->out, "  %.*s = icmp ne i64 %.*s, 0\n", S(more), S(at));
        branch_if(e, more, body, done);
        begin_block(e, body);
        Str before = temp_name(e);
        Str element = temp_name(e);
        putf(e->out, "  %.*s = sub i64 %.*s, 1\n", S(before), S(at));
        putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(before), S(index));
        putf(e->out, "  %.*s = getelementptr inbounds [%llu x i8], ptr %.*s, i64 %.*s\n", S(element), static_cast<unsigned long long>(size), S(pointer.text), S(before));
        destroy_object(e, element, held, 0);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        branch(e, head);
        begin_block(e, done);
        Str bytes = temp_name(e);
        Str total = temp_name(e);
        putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(length), static_cast<unsigned long long>(size));
        putf(e->out, "  %.*s = add i64 %.*s, 8\n", S(total), S(bytes));
        putf(e->out, "  call void @\"??_V@YAXPEAX_K@Z\"(ptr %.*s, i64 %.*s)\n", S(memory), S(total));
        e->m->uses_delete_array_sized = true;
    } else if (is_array) {
        putf(e->out, "  call void @\"??_V@YAXPEAX@Z\"(ptr %.*s)\n", S(pointer.text));
        e->m->uses_delete_array = true;
    } else if (by_table) {
        Str object = table_at != 0 ? table_address(e, pointer.text, plain_layout(s, held), table_at) : pointer.text;
        if (e->why != nullptr) return Val{};
        Str table = temp_name(e);
        Str place = temp_name(e);
        Str deleter = temp_name(e);
        Str ignored = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(table), S(object));
        putf(e->out, "  %.*s = getelementptr inbounds ptr, ptr %.*s, i64 %u\n", S(place), S(table), table_slot);
        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(deleter), S(place));
        putf(e->out, "  %.*s = call ptr %.*s(ptr %.*s, i32 1)\n", S(ignored), S(deleter), S(object));
    } else {
        if (is_class) destroy_object(e, pointer.text, held, 0);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        if (align > 16) {
            // (A type aligned more than the allocator aligns: the form that is told the alignment.)
            putf(e->out, "  call void @\"??3@YAXPEAX_KW4align_val_t@std@@@Z\"(ptr %.*s, i64 %llu, i64 %u)\n", S(pointer.text), static_cast<unsigned long long>(size), align);
            e->m->uses_delete_aligned = true;
        } else {
            putf(e->out, "  call void @\"??3@YAXPEAX_K@Z\"(ptr %.*s, i64 %llu)\n", S(pointer.text), static_cast<unsigned long long>(size));
            e->m->uses_delete = true;
        }
    }
    branch(e, end);
    begin_block(e, end);
    Val v = {};
    v.type = type_builtin(s, Builtin::Void);
    v.scalar = Scalar{kVoid, 0, false};
    return v;
}

// "f(a, b)", "a.f(b)", "p->f(b)", and "a(b)" where a is an object with operator().

Val call_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    Str into = e->into;
    e->into = Str{};
    if (body_expr(&e->typer, node).type == 0) return fail(e, "a call with no type");
    if (QualType assigned = 0; body_implicit_assignment(&e->typer, node, &assigned)) {
        // "Base::operator=(x)" of the assignment the class is given: *this's part of that class
        // copied from x's (x of that class, or of one derived from it).
        u64 offset = 0;
        u64 from_offset = 0;
        bool down = false;
        if (e->this_class == 0 || !class_offset(s, e->this_class, assigned, &offset, &down) || down) return fail(e, "an assignment by name of a class that is not this one's base");
        Str self = this_pointer(e);
        Str to = offset_address(e, self, offset);
        Val from = expr(e, p->nodes.data[n.first].next);
        if (e->why != nullptr) return Val{};
        if (!from.is_lvalue || !class_offset(s, from.type & ~kQualMask, assigned, &from_offset, &down) || down) return fail(e, "an assignment by name from something else");
        Str source = offset_address(e, from.text, from_offset);
        // (Anything else of the class is moved, where the class is given an operator= that moves.)
        e->moving = body_assignment_moves(&e->typer, node);
        copy_object(e, to, source, assigned, true, 0);
        e->moving = false;
        Val v = {};
        v.text = to;
        v.type = assigned;
        v.is_lvalue = true;
        return v;
    }
    u32 callee = 0;
    u32 callee_inst = 0;
    if (!body_callee(&e->typer, node, &callee, &callee_inst)) {
        Expr called = body_expr(&e->typer, n.first);
        if (called.type != 0 && canonical_type(s, called.type).kind == TypeKind::Closure) return closure_call(e, node);
        {
            // "f.operator()<T>(args)" of a lambda's closure.
            u32 object_node = 0;
            QualType written[4] = {};
            u32 written_count = 0;
            if (body_closure_member_call(&e->typer, node, &object_node, written, &written_count)) return closure_call(e, node, object_node, written, written_count);
        }
        {
            // A call through a pointer to function, "p(args)" or "(*p)(args)": of the function
            // the pointer holds, with the pointer's type saying how the arguments go.
            u32 through = n.first;
            for (;;) {
                const Node& tn = p->nodes.data[through];
                bool deref = tn.kind == NodeKind::Unary && static_cast<Tok>(tn.op) == Tok::Star;
                if ((tn.kind != NodeKind::Paren && !deref) || tn.first == 0) break;
                if (deref) {
                    // ("*p" of a pointer to a function is the function; "*pp" of a pointer to one
                    // is the pointer, called as it is: "(*(void(**)(void*))Thunk)(Thunk)".)
                    Expr operand = body_expr(&e->typer, tn.first);
                    const Type oc = operand.type != 0 ? canonical_type(s, operand.type) : Type{};
                    if (oc.kind != TypeKind::Pointer || canonical_type(s, oc.a).kind != TypeKind::Function) break;
                }
                through = tn.first;
            }
            {
                // "(p->*m)(args)" and "(o.*m)(args)": of the member function m holds, on that object.
                const Node& tn = p->nodes.data[through];
                Tok op = tn.kind == NodeKind::Binary ? static_cast<Tok>(tn.op) : Tok::None;
                u32 right = tn.first != 0 ? p->nodes.data[tn.first].next : 0;
                Expr held = (op == Tok::ArrowStar || op == Tok::PeriodStar) && right != 0 ? body_expr(&e->typer, right) : Expr{};
                if (held.type != 0 && canonical_type(s, held.type).kind == TypeKind::MemberPointer) {
                    const Type mc = canonical_type(s, held.type);
                    Scalar held_scalar = scalar_of(s, held.type);
                    if (canonical_type(s, mc.a).kind != TypeKind::Function || (held_scalar.kind != kPointer && held_scalar.kind != kPair)) {
                        return fail(e, "a call through a pointer to a member of this kind");
                    }
                    Val object = op == Tok::ArrowStar ? rvalue(e, tn.first) : expr(e, tn.first);
                    if (e->why != nullptr) return Val{};
                    QualType object_class = object.type;
                    if (op == Tok::ArrowStar) {
                        if (canonical_type(s, object.type).kind != TypeKind::Pointer) return fail(e, "->* on something that is not a pointer");
                        object_class = canonical_type(s, object.type).a;
                    } else if (!object.is_lvalue) {
                        return fail(e, ".* on a temporary");
                    }
                    // (The member may be a base's: the function is given that part of the object.)
                    // (Found by its layout: the class the member pointer names may be written by
                    // a declaration that is not its definition.)
                    u64 offset = 0;
                    bool down = false;
                    // (A lambda's closure has no base: the pointer is to its own function.)
                    bool same_closure = canonical_type(s, mc.b).kind == TypeKind::Closure &&
                                        (canonical(s, object_class) & ~kQualMask) == (canonical(s, mc.b) & ~kQualMask);
                    if (!same_closure && (!class_offset(s, canonical(s, object_class) & ~kQualMask, canonical(s, mc.b) & ~kQualMask, &offset, &down) || down)) {
                        return fail(e, "a call through a pointer to a member of a base whose place is not known");
                    }
                    Val function = rvalue(e, right);
                    if (e->why != nullptr) return Val{};
                    Str on = offset_address(e, object.text, offset);
                    if (held_scalar.kind == kPair) {
                        // The function, and "this" moved by the adjustment beside it.
                        ensure_block(e);
                        Str address = temp_name(e);
                        Str adjust = temp_name(e);
                        Str wide = temp_name(e);
                        Str moved = temp_name(e);
                        putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 0\n", S(address), S(function.text));
                        putf(e->out, "  %.*s = extractvalue { ptr, i32 } %.*s, 1\n", S(adjust), S(function.text));
                        putf(e->out, "  %.*s = sext i32 %.*s to i64\n", S(wide), S(adjust));
                        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(moved), S(on), S(wide));
                        function.text = address;
                        on = moved;
                    }
                    ClosureCall call = {};
                    call.name = function.text;
                    call.fn_type = canonical(s, mc.a) & ~kQualMask;
                    call.object = on;
                    call.with_this = true;
                    call.pointer = true;
                    call.member = true;
                    u32 args[kMaxCallArgs] = {};
                    u32 argc = 0;
                    for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
                        if (argc == kMaxCallArgs) return fail(e, "a call with this many arguments");
                        args[argc++] = arg;
                    }
                    e->closure = &call;
                    return emit_call(e, node, 0, 0, 0, false, args, argc, false);
                }
            }
            Expr pointed = body_expr(&e->typer, through);
            const Type pc = pointed.type != 0 ? canonical_type(s, pointed.type) : Type{};
            // (Or through a reference to a function, whose value is the function's address.)
            bool by_reference = pc.kind == TypeKind::Function && !(pc.flags & kTypeVariadic);
            if (by_reference || (pc.kind == TypeKind::Pointer && canonical_type(s, pc.a).kind == TypeKind::Function && !(canonical_type(s, pc.a).flags & kTypeVariadic))) {
                Val target = by_reference ? with_address(e, expr(e, through)) : rvalue(e, through);
                if (e->why != nullptr) return Val{};
                if (by_reference && !target.is_lvalue && target.scalar.kind != kPointer) return fail(e, "a call through something that is not a function");
                ClosureCall call = {};
                call.name = target.text;
                call.fn_type = by_reference ? canonical(s, pointed.type) & ~kQualMask : pc.a;
                call.pointer = true;
                u32 args[kMaxCallArgs] = {};
                u32 argc = 0;
                for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
                    if (argc == kMaxCallArgs) return fail(e, "a call with this many arguments");
                    args[argc++] = arg;
                }
                e->closure = &call;
                return emit_call(e, node, 0, 0, 0, false, args, argc, false);
            }
        }
        {
            // "p->~T()", "x.~T()" and "p->T::~T()": the object is ended where it is.
            u32 member = n.first;
            while (p->nodes.data[member].kind == NodeKind::Paren && p->nodes.data[member].first != 0) member = p->nodes.data[member].first;
            const Node& mn = p->nodes.data[member];
            if (mn.kind == NodeKind::Member && mn.tok > 0 && tok_is(s, mn.tok - 1, Tok::Tilde) && mn.first != 0 && p->nodes.data[n.first].next == 0) {
                bool arrow = mn.op == static_cast<u16>(Tok::Arrow);
                bool qualified = mn.tok > 1 && tok_is(s, mn.tok - 2, Tok::ColonColon);
                Val object = arrow ? arrow_object(e, mn.first) : expr(e, mn.first);
                if (e->why != nullptr) return Val{};
                QualType ended = object.type;
                if (arrow) {
                    const Type pc = canonical_type(s, object.type);
                    if (pc.kind != TypeKind::Pointer) return fail(e, "-> on something that is not a pointer");
                    ended = pc.a;
                } else if (!object.is_lvalue) {
                    return fail(e, "a destructor called on a value");
                }
                ended = canonical(s, ended) & ~kQualMask;
                if (canonical_type(s, ended).kind == TypeKind::Record) {
                    const RecordLayout* layout = plain_layout(s, ended);
                    if (layout == nullptr) return fail(e, "a destructor called for a class that is not plain");
                    // (Not named with its class, a virtual destructor is the object's own class's.)
                    bool by_table = false;
                    u32 table_slot = 0;
                    if (!qualified && (layout->flags & kLayoutPolymorphic)) {
                        Array<VSlot> slots = {};
                        slots.init(e->scratch);
                        if (!sema_vtable(s, layout->decl, layout->inst, &slots)) return fail(e, "a destructor called through a table of virtual functions that is not known");
                        for (u32 i = 0; i < slots.count && !by_table; ++i) {
                            if (slots.data[i].kind != kSlotDestructor) continue;
                            by_table = true;
                            table_slot = i;
                        }
                    }
                    if (by_table) {
                        // The function in the table's destructor slot ends the object as its
                        // own class does, and frees nothing when it is given 0.
                        ensure_block(e);
                        Str table = temp_name(e);
                        Str place = temp_name(e);
                        Str ender = temp_name(e);
                        Str ignored = temp_name(e);
                        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(table), S(object.text));
                        putf(e->out, "  %.*s = getelementptr inbounds ptr, ptr %.*s, i64 %u\n", S(place), S(table), table_slot);
                        putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(ender), S(place));
                        putf(e->out, "  %.*s = call ptr %.*s(ptr %.*s, i32 0)\n", S(ignored), S(ender), S(object.text));
                    } else if (qualified) {
                        // "x.Base::~Base()": the part of the object that is the class named,
                        // the object's own or one of its bases', found by its name.
                        // (Any other name, a typedef or a template's parameter, is the object's class.)
                        const PpToken& word = tok_at(s, mn.tok);
                        u64 offset = 0;
                        QualType named = ended;
                        bool found = false;
                        for (u32 steps = 0; steps < 16 && word.kind == Tok::Identifier; ++steps) {
                            const RecordLayout* at = plain_layout(s, named);
                            if (at == nullptr) break;
                            u32 own = at->name_decl != 0 ? at->name_decl : at->decl;
                            if (p->decls.data[own].name == word.ident) {
                                found = true;
                                break;
                            }
                            if (at->base_count != 1 || at->vbase_count != 0) break;
                            const BasePlace& base = s->bases.data[at->first_base];
                            Why base_why = Why::None;
                            const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
                            if (bl == nullptr) break;
                            offset += base.offset;
                            named = layout_type(s, bl);
                        }
                        if (found) {
                            destroy_object(e, offset_address(e, object.text, offset), named, 0);
                        } else {
                            destroy_object(e, object.text, ended, 0);
                        }
                    } else {
                        destroy_object(e, object.text, ended, 0);
                    }
                }
                Val nothing = {};
                nothing.type = type_builtin(s, Builtin::Void);
                nothing.scalar = Scalar{kVoid, 0, false};
                return nothing;
            }
        }
        // One of the compiler's own functions, perhaps.
        u32 named = n.first;
        while (p->nodes.data[named].kind == NodeKind::Paren && p->nodes.data[named].first != 0) named = p->nodes.data[named].first;
        const PpToken& word = tok_at(s, p->nodes.data[named].tok);
        if (p->nodes.data[named].kind == NodeKind::Name && word.kind == Tok::Identifier) {
            bool handled = false;
            Val made = builtin_expr(e, node, ident_text(s, word.ident), body_expr(&e->typer, node).type, &handled);
            if (handled) return made;
        }
        if (p->nodes.data[named].kind == NodeKind::Name && word.kind == Tok::Identifier && p->nodes.data[named].ref != 0 &&
            p->nodes.data[n.first].next == 0 && str_eq(ident_text(s, word.ident), str_lit("AssertFormatStatus"))) {
            // Unreal's check of a format string against its arguments, done while compiling:
            // "AssertFormatStatus<Result.Status, ...>()", whose arguments are what a constexpr
            // parse of the format string gives. A program that compiles has the status Ok,
            // and that specialization does nothing: every other one fails a static_assert.
            // So the call is nothing, whichever it is. (The parse is not run here.)
            const Decl& checker = p->decls.data[p->nodes.data[named].ref];
            const Scope& around = p->scopes.data[checker.scope];
            bool is_checker = checker.kind == DeclKind::FunctionTemplate && around.kind == ScopeKind::Namespace && around.owner != 0 &&
                              p->decls.data[around.owner].name != 0 && p->decls.data[around.owner].name < kNameSpecial &&
                              str_eq(ident_text(s, p->decls.data[around.owner].name), str_lit("FormatStringSan"));
            if (is_checker) {
                Val nothing = {};
                nothing.type = type_builtin(s, Builtin::Void);
                nothing.scalar = Scalar{kVoid, 0, false};
                return nothing;
            }
        }
        // What semantic analysis says stood in the way of choosing the function.
        switch (body_call_why(&e->typer, node)) {
            case kWhyTemplate: return fail(e, "a call of a function template whose arguments are not deduced");
            case kWhyConversion: return fail(e, "a call decided by a conversion that is not judged");
            case kWhyAmbiguous: return fail(e, "a call no candidate is the best for by the rules followed");
            case kWhyNoCandidate: return fail(e, "a call nothing found can take");
            case kWhyTooMany: return fail(e, "a call with more candidates than are looked at");
            default:
                return fail(e, "a call that is not of a function by name");
        }
    }
    {
        // The compiler's own atomic functions, where a header declares them: no such function
        // is anywhere, they are instructions.
        const Decl& cd = p->decls.data[callee];
        if (cd.kind == DeclKind::Function && cd.name != 0 && cd.name < kNameSpecial && home_scope(p, callee).kind != ScopeKind::Class) {
            Str text = ident_text(s, cd.name);
            static const char* const declared[] = {"__va_start", "_ReadWriteBarrier", "_ReadBarrier", "_WriteBarrier", "_mm_sfence", "_mm_lfence",
                                                   "_mm_mfence", "_alloca", "_BitScanForward", "_BitScanForward64", "_BitScanReverse",
                                                   "_BitScanReverse64", "_umul128", "_mul128", "__umulh", "__mulh",
                                                   "_exception_info", "_exception_code"};
            bool is_declared = false;
            for (const char* one : declared) is_declared = is_declared || str_eq(text, str_from_cstr(one));
            if ((text.len > 12 && std::memcmp(text.data, "_Interlocked", 12) == 0) || (text.len > 19 && std::memcmp(text.data, "__iso_volatile_", 15) == 0) ||
                is_declared) {
                bool handled = false;
                Val made = builtin_expr(e, node, text, body_expr(&e->typer, node).type, &handled);
                if (handled) return made;
            }
        }
    }
    if (has_specifier(s, callee, Kw::consteval_)) {
        // A call of a consteval function is its value, worked out here: the function is never
        // generated (as clang has it), unless its value is one we cannot work out yet.
        QualType type = body_expr(&e->typer, node).type;
        Scalar scalar = scalar_of(s, type);
        Value value = {};
        Why why = Why::None;
        if ((scalar.kind == kInt || scalar.kind == kBool) && eval_node(s, node, e->typer.env, &value, &why)) return constant(e, type, value.bits);
    }
    u32 args[kMaxCallArgs] = {};
    u32 argc = 0;
    for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
        if (argc == kMaxCallArgs) return fail(e, "a call with this many arguments");
        args[argc++] = arg;
    }
    u32 called = n.first;
    while (p->nodes.data[called].kind == NodeKind::Paren && p->nodes.data[called].first != 0) called = p->nodes.data[called].first;
    const Node& cn = p->nodes.data[called];
    u32 object = 0;
    bool arrow = false;
    // ("operator()(i)" and "x.operator()(i)" name the function: called as any other by name.)
    bool named_operator = (cn.kind == NodeKind::Name || cn.kind == NodeKind::Member) && kw_at(s, cn.tok) == Kw::operator_;
    if (p->decls.data[callee].name == kNameOperatorCall && !named_operator) {
        object = called;  // the object that is called
    } else if (cn.kind == NodeKind::Member) {
        object = cn.first;
        arrow = cn.op == static_cast<u16>(Tok::Arrow);
        // ("p->Base::f()": that class's function itself, not the object's override.)
        if (cn.tok > 0 && tok_is(s, cn.tok - 1, Tok::ColonColon)) e->direct = true;
    } else if (cn.kind != NodeKind::Name) {
        return fail(e, "a call through an expression");
    } else if (cn.tok > 0 && tok_is(s, cn.tok - 1, Tok::ColonColon)) {
        e->direct = true;
    }
    e->into = into;
    return emit_call(e, node, callee, callee_inst, object, arrow, args, argc, false);
}

// An operator the program overloads, at `node`: a call of its function with the operands. A
// member's first operand is the object it is called on.
Val operator_call(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    Str into = e->into;
    e->into = Str{};
    u32 callee = 0;
    u32 callee_inst = 0;
    if (!body_callee(&e->typer, node, &callee, &callee_inst)) return fail(e, "an operator with no function");
    const Decl& d = p->decls.data[callee];
    // The function must be the operator written: "a != b" may have been decided by an
    // operator==, with its result turned around, and that is not generated yet.
    u32 written = n.kind == NodeKind::Subscript ? u32{kNameOperatorSubscript} : kNameOperatorTok + static_cast<u32>(tok_at(s, n.tok).kind);
    // "a != b" where only an operator== can take the operands is "!(a == b)".
    bool negated = d.kind == DeclKind::Function && n.kind == NodeKind::Binary && written == kNameOperatorTok + static_cast<u32>(Tok::ExclaimEqual) &&
                   d.name == kNameOperatorTok + static_cast<u32>(Tok::EqualEqual);
    // "a < b" where only an operator<=> can take the operands is "(a <=> b) < 0".
    Tok relation = n.kind == NodeKind::Binary ? tok_at(s, n.tok).kind : Tok::None;
    bool three_way = d.kind == DeclKind::Function && d.name == kNameOperatorTok + static_cast<u32>(Tok::Spaceship) &&
                     (relation == Tok::Less || relation == Tok::Greater || relation == Tok::LessEqual || relation == Tok::GreaterEqual);
    // "a == b" (or "a != b") of a class whose operator<=> is defaulted: by the operator== the
    // class is given beside it, the bases and members compared in order.
    bool implicit_equal = d.kind == DeclKind::Function && d.name == kNameOperatorTok + static_cast<u32>(Tok::Spaceship) &&
                          (relation == Tok::EqualEqual || relation == Tok::ExclaimEqual);
    if (d.kind != DeclKind::Function || (d.name != written && !negated && !three_way && !implicit_equal)) return fail(e, "an operator decided by another operator's function");
    u32 operands[2] = {n.first, n.first != n.last ? n.last : 0};
    if (implicit_equal) {
        Val sides[2] = {};
        Str places[2] = {};
        QualType cls = 0;
        for (u32 i = 0; i < 2 && e->why == nullptr; ++i) {
            sides[i] = expr(e, operands[i]);
            if (e->why != nullptr) return Val{};
            QualType type = canonical(s, sides[i].type);
            if (is_reference(s, type)) type = canonical(s, canonical_type(s, type).a);
            if (i == 0) cls = type & ~kQualMask;
            if (canonical_type(s, type).kind != TypeKind::Record || sides[i].scalar.kind != kNone) return fail(e, "an operator== given beside a defaulted operator<=> of operands of this kind");
            places[i] = reference_to(e, sides[i], cls);
        }
        if (e->why != nullptr) return Val{};
        const RecordLayout* found = plain_layout(s, cls);
        if (found == nullptr || (found->flags & (kLayoutUnion | kLayoutVbptr)) || found->vbase_count != 0) return fail(e, "an operator== given beside a defaulted operator<=> of a class of this kind");
        const RecordLayout layout = *found;
        ensure_block(e);
        Str slot = temp_slot(e, 1, 1);
        u32 unequal = e->labels++;
        u32 done = e->labels++;
        compare_members(e, layout, places[0], places[1], unequal);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        putf(e->out, "  store i8 1, ptr %.*s, align 1\n  br label %%L%u\n", S(slot), done);
        begin_block(e, unequal);
        putf(e->out, "  store i8 0, ptr %.*s, align 1\n  br label %%L%u\n", S(slot), done);
        begin_block(e, done);
        Str byte = temp_name(e);
        putf(e->out, "  %.*s = load i8, ptr %.*s, align 1\n", S(byte), S(slot));
        Val made = {};
        made.type = type_builtin(s, Builtin::Bool);
        made.scalar = scalar_of(s, made.type);
        made.text = temp_name(e);
        putf(e->out, "  %.*s = icmp %s i8 %.*s, 0\n", S(made.text), relation == Tok::EqualEqual ? "ne" : "eq", S(byte));
        return made;
    }
    if (three_way) {
        // (Taking b first, "0 < (b <=> a)": the relation turned around.)
        if (body_operator_reversed(&e->typer, node)) {
            u32 first = operands[0];
            operands[0] = operands[1];
            operands[1] = first;
            relation = relation == Tok::Less ? Tok::Greater : relation == Tok::Greater ? Tok::Less : relation == Tok::LessEqual ? Tok::GreaterEqual : Tok::LessEqual;
        }
        QualType fn_type = expr_decl_type(s, callee, callee_inst);
        const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
        if (ft.kind != TypeKind::Function) return fail(e, "an operator<=> of a type not known");
        QualType result = canonical(s, ft.a) & ~kQualMask;
        const Type rc = type_of(s, result);
        // std::strong_ordering, weak_ordering and partial_ordering hold one signed byte first:
        // -1 less, 0 equivalent, 1 greater (and another value for unordered).
        bool ordering = false;
        if (rc.kind == TypeKind::Record && rc.d == 0) {
            const Decl& cd = p->decls.data[rc.a];
            Str name = cd.name != 0 && cd.name < kNameSpecial ? ident_text(s, cd.name) : Str{};
            const Decl* ns = cd.parent != 0 ? &p->decls.data[cd.parent] : nullptr;
            bool in_std = ns != nullptr && ns->kind == DeclKind::Namespace && ns->name != 0 && ns->name < kNameSpecial && str_eq(ident_text(s, ns->name), str_lit("std"));
            ordering = in_std && (str_eq(name, str_lit("strong_ordering")) || str_eq(name, str_lit("weak_ordering")) || str_eq(name, str_lit("partial_ordering")));
        }
        Scalar rs = scalar_of(s, result);
        if (!ordering && rs.kind != kInt) return fail(e, "an operator<=> that gives this type");
        bool member = home_scope(p, callee).kind == ScopeKind::Class && !has_specifier(s, member_declaration(s, callee, callee_inst), Kw::static_);
        Val order = member ? emit_call(e, node, callee, callee_inst, operands[0], false, operands + 1, 1, false) : emit_call(e, node, callee, callee_inst, 0, false, operands, 2, false);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        Val made = {};
        made.type = type_builtin(s, Builtin::Bool);
        made.scalar = scalar_of(s, made.type);
        made.text = temp_name(e);
        if (!ordering) {
            const char* cond = relation == Tok::Less ? "slt" : relation == Tok::Greater ? "sgt" : relation == Tok::LessEqual ? "sle" : "sge";
            if (!rs.is_signed) cond = relation == Tok::Less ? "ult" : relation == Tok::Greater ? "ugt" : relation == Tok::LessEqual ? "ule" : "uge";
            putf(e->out, "  %.*s = icmp %s %s %.*s, 0\n", S(made.text), cond, reg_type(rs), S(order.text));
            return made;
        }
        if (order.scalar.kind != kNone) return fail(e, "an ordering given in registers");
        Str byte = temp_name(e);
        putf(e->out, "  %.*s = load i8, ptr %.*s, align 1\n", S(byte), S(order.text));
        if (relation == Tok::Less || relation == Tok::Greater) {
            putf(e->out, "  %.*s = icmp eq i8 %.*s, %d\n", S(made.text), S(byte), relation == Tok::Less ? -1 : 1);
        } else {
            // ("<=": less or equivalent, -1 or 0; ">=": equivalent or greater, 0 or 1.)
            Str shifted = temp_name(e);
            putf(e->out, "  %.*s = add i8 %.*s, %d\n", S(shifted), S(byte), relation == Tok::LessEqual ? 1 : 0);
            putf(e->out, "  %.*s = icmp ult i8 %.*s, 2\n", S(made.text), S(shifted));
        }
        return made;
    }
    bool one = n.kind == NodeKind::Unary || n.kind == NodeKind::Postfix;
    if (one) operands[1] = 0;
    if (operands[0] == 0 || (!one && operands[1] == 0)) return fail(e, "an operator without its operands");
    // "a == b" by an operator== that takes b first: the operands change places.
    if (body_operator_reversed(&e->typer, node)) {
        if (n.kind != NodeKind::Binary || d.name != kNameOperatorTok + static_cast<u32>(Tok::EqualEqual)) return fail(e, "an operator decided by another operator's function");
        u32 first = operands[0];
        operands[0] = operands[1];
        operands[1] = first;
    }
    if (negated) {
        bool member = home_scope(p, callee).kind == ScopeKind::Class && !has_specifier(s, member_declaration(s, callee, callee_inst), Kw::static_);
        Val equal = member ? emit_call(e, node, callee, callee_inst, operands[0], false, operands + 1, 1, false) : emit_call(e, node, callee, callee_inst, 0, false, operands, 2, false);
        if (e->why != nullptr) return Val{};
        if (equal.scalar.kind != kBool) return fail(e, "an operator== that does not give a bool, turned around");
        ensure_block(e);
        Val differs = equal;
        differs.text = temp_name(e);
        putf(e->out, "  %.*s = xor i1 %.*s, true\n", S(differs.text), S(equal.text));
        return differs;
    }
    bool is_member = home_scope(p, callee).kind == ScopeKind::Class && !has_specifier(s, member_declaration(s, callee, callee_inst), Kw::static_);
    bool postfix = n.kind == NodeKind::Postfix;
    e->into = into;
    if (is_member) return emit_call(e, node, callee, callee_inst, operands[0], false, operands + 1, one ? 0 : 1, postfix);
    return emit_call(e, node, callee, callee_inst, 0, false, operands, one ? 1 : 2, postfix);
}

// The elements of an array from a list of initializers: zeros, then each initializer in its
// element, in order.
u32 array_items_into(Emit* e, u32 first_item, Str to, QualType type, bool elided);
void array_into(Emit* e, u32 list, Str to, QualType type) { array_items_into(e, e->s->p->nodes.data[list].first, to, type, false); }

// The same from the items of a list from `first_item` on. `elided`: the array is a member of
// an aggregate written without its own braces ("std::array<int, 2> a{1, 2}"), and takes as
// many items as it has elements; the item after those is returned, 0 if none is left.
u32 array_items_into(Emit* e, u32 first_item, Str to, QualType type, bool elided) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Type c = canonical_type(s, type);
    u64 size = 0;
    u64 element_size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Array || (c.flags & kTypeIncomplete) || !plain_type(s, type, 0) || !sema_size_align(s, type, &size, &align, &why) ||
        !sema_size_align(s, c.a, &element_size, &align, &why)) {
        fail(e, "a list of initializers for an array of this kind");
        return 0;
    }
    if (e->why != nullptr) return 0;
    ensure_block(e);
    e->m->uses_memset = true;
    putf(e->out, "  call void @llvm.memset.p0.i64(ptr align %u %.*s, i8 0, i64 %llu, i1 false)\n", align, S(to), static_cast<unsigned long long>(size));
    u64 index = 0;
    auto element_from = [&](u32 item) {
        if (index >= c.b || p->nodes.data[item].kind == NodeKind::Designator) {
            fail(e, "a list of initializers of this form");
            return;
        }
        Str address = offset_address(e, to, index * element_size);
        TypeKind kind = canonical_type(s, c.a).kind;
        if (kind == TypeKind::Record) {
            object_into(e, item, address, c.a & ~kQualMask);
        } else if (kind == TypeKind::Array) {
            if (p->nodes.data[item].kind != NodeKind::InitList) {
                fail(e, "an array in an array without its own list");
                return;
            }
            array_into(e, item, address, c.a);
        } else if (p->nodes.data[item].kind == NodeKind::InitList) {
            // "{}" is a number's zero, "{x}" is x.
            const Node& list = p->nodes.data[item];
            QualType element = c.a & ~kQualMask;
            if (list.first == 0) {
                Val zero = {};
                zero.type = element;
                zero.scalar = scalar_of(s, element);
                zero.text = zero_text(s, element, zero.scalar);
                store(e, zero, address);
            } else if (list.first == list.last && p->nodes.data[list.first].kind != NodeKind::InitList) {
                store(e, convert(e, rvalue(e, list.first), element, false), address);
            } else {
                fail(e, "a list of initializers for a number");
            }
        } else {
            Val value = convert(e, rvalue(e, item), c.a & ~kQualMask, false);
            store(e, value, address);
        }
        ++index;
    };
    u32 item = first_item;
    for (; item != 0 && e->why == nullptr && !(elided && index == c.b); item = p->nodes.data[item].next) {
        if (p->nodes.data[item].kind != NodeKind::Pack) {
            element_from(item);
            continue;
        }
        // "pattern...": an element from the pattern for each element of the packs it names.
        PackUse use = {};
        if (!body_pack_use(&e->typer, item, &use)) {
            fail(e, "an initializer that is a pack whose elements are not known");
            return 0;
        }
        for (u32 k = 0; k < use.count && e->why == nullptr; ++k) {
            u32 before = body_pack_begin(&e->typer, use, k);
            element_from(p->nodes.data[item].first);
            flush_temps(e);
            body_pack_end(&e->typer, use, before);
        }
    }
    return item;
}

// The fields of an object of a plain class from a list of initializers: zeros, then each
// initializer in its field, in order. A field that is an object takes a list or an object.
u32 list_items_into(Emit* e, u32 first_item, Str to, QualType type, bool elided);
void list_into(Emit* e, u32 list, Str to, QualType type) {
    const Node& items = e->s->p->nodes.data[list];
    // (A union takes one initializer, for its first member.)
    const RecordLayout* layout = plain_layout(e->s, type);
    if (layout != nullptr && (layout->flags & kLayoutUnion) && items.first != items.last) {
        fail(e, "a list of several initializers for a union");
        return;
    }
    // ("{}" for a class with virtual functions, which is no aggregate: zeros, then what the
    // constructor it is given without declaring one does.)
    if (layout != nullptr && items.first == 0 && (layout->flags & kLayoutPolymorphic) && layout->vbase_count == 0) {
        default_into(e, type, to, true, 0);
        return;
    }
    list_items_into(e, items.first, to, type, false);
}

// Whether a member or base of class type `type`, given `item` that is not a list in braces,
// takes its own members from the list it is in, braces left out ("{ {1, 2}, 3 }" written
// "{ 1, 2, 3 }"): a class with no constructor of its own, given something not of a class.
bool takes_elided(Emit* e, u32 item, QualType type) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (p->nodes.data[item].kind == NodeKind::InitList || p->nodes.data[item].kind == NodeKind::Designator) return false;
    const RecordLayout* layout = plain_layout(s, type);
    if (layout == nullptr || (layout->flags & (kLayoutUserCtorDtor | kLayoutPolymorphic | kLayoutUnion)) || layout->vbase_count != 0) return false;
    if (p->nodes.data[item].kind == NodeKind::Pack) return true;
    Expr written = body_expr(&e->typer, item);
    return written.type != 0 && canonical_type(s, written.type).kind != TypeKind::Record;
}

// The members of an object of a plain class from the items of a list from `first_item` on.
// `elided`: the object is a member or base of an aggregate written without its own braces,
// and takes as many items as it has members; the item after those is returned, 0 if none is
// left.
u32 list_items_into(Emit* e, u32 first_item, Str to, QualType type, bool elided) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const RecordLayout* layout = plain_layout(s, type);
    if (layout == nullptr) {
        fail(e, "a list of initializers for a class that is not plain");
        return 0;
    }
    if (layout->vbase_count != 0 || (layout->flags & kLayoutPolymorphic)) {
        fail(e, "a list of initializers for a class with bases");
        return 0;
    }
    copy_bytes(e, to, Str{}, layout);
    // An aggregate's bases first, each from one initializer: a list in braces, or an object
    // ("{ { base's members }, members }", as UHT's FFunctionParams are written), or the base's
    // members with the braces left out. Each base the list leaves out is made as with nothing.
    for (u32 b = 0; b < layout->base_count && e->why == nullptr; ++b) {
        const BasePlace base = s->bases.data[layout->first_base + b];
        Why base_why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
        if (bl == nullptr) {
            fail(e, "a list of initializers for a class whose base is not laid out");
            return 0;
        }
        QualType base_type = layout_type(s, bl);
        Str at = offset_address(e, to, base.offset);
        // (A list of designators, "{ .Member = x }", names members only: each base is made
        // as with nothing.)
        if (first_item == 0 || p->nodes.data[first_item].kind == NodeKind::Designator) {
            default_into(e, base_type, at, true, 0);
            continue;
        }
        if (takes_elided(e, first_item, base_type)) {
            first_item = list_items_into(e, first_item, at, base_type, true);
            continue;
        }
        Expr written = p->nodes.data[first_item].kind == NodeKind::InitList ? Expr{} : body_expr(&e->typer, first_item);
        bool is_list = p->nodes.data[first_item].kind == NodeKind::InitList;
        bool of_class = written.type != 0 && canonical_type(s, written.type).kind == TypeKind::Record;
        if (!is_list && !of_class) {
            fail(e, "a list of initializers that leaves out the braces around a base");
            return 0;
        }
        object_into(e, first_item, at, base_type);
        first_item = p->nodes.data[first_item].next;
    }
    u32 index = 0;
    // (A union takes one initializer, for its first member.)
    u32 fields = (layout->flags & kLayoutUnion) && layout->field_count != 0 ? 1 : layout->field_count;
    u32 written = first_item;
    for (u32 next = 0; written != 0 && e->why == nullptr && !(elided && index == fields); written = next, ++index) {
        next = p->nodes.data[written].next;
        u32 item = written;
        if (p->nodes.data[written].kind == NodeKind::Pack) {
            // "pattern..." over packs with no elements: no initializer at all, and no member taken.
            PackUse use = {};
            if (body_pack_use(&e->typer, written, &use) && use.count == 0) {
                --index;  // (wraps, and the loop's step brings it back)
                continue;
            }
        }
        if (p->nodes.data[written].kind == NodeKind::Designator && elided) {
            fail(e, "a list of initializers of this form");
            return 0;
        }
        if (p->nodes.data[written].kind == NodeKind::Designator) {
            // ".m = value": the members before m that the list leaves out have their own
            // initializers; the value is m's. (They are written in the members' order.)
            const Node& dn = p->nodes.data[written];
            const PpToken& word = tok_at(s, dn.tok);
            if (word.kind != Tok::Identifier || dn.last == 0) {
                fail(e, "a list of initializers of this form");
                return 0;
            }
            if (layout->flags & kLayoutUnion) {
                // (A union's ".m = value": that member, and no other, is made.)
                index = 0;
                while (index < layout->field_count && p->decls.data[s->field_decls.data[layout->first_field + index]].name != word.ident) ++index;
                item = dn.last;
                if (index >= layout->field_count) {
                    fail(e, "a list of initializers of this form");
                    return 0;
                }
            } else {
            bool inner_done = false;
            while (index < layout->field_count && e->why == nullptr && p->decls.data[s->field_decls.data[layout->first_field + index]].name != word.ident) {
                // (".m" of a member of an unnamed union in the class, "union { struct {...}; uint32 Opaque; }":
                // a number written where that member is.)
                u32 here = s->field_decls.data[layout->first_field + index];
                if (p->decls.data[here].kind == DeclKind::Class && p->decls.data[here].name == 0) {
                    Why inner_why = Why::None;
                    const RecordLayout* inner = layout_of(s, here, layout->inst, &inner_why);
                    for (u32 k = 0; inner != nullptr && k < inner->field_count && !inner_done; ++k) {
                        u32 member = s->field_decls.data[inner->first_field + k];
                        if (p->decls.data[member].kind != DeclKind::Field || p->decls.data[member].name != word.ident) continue;
                        QualType member_type = decl_type(s, member, inner->inst);
                        Scalar sc = member_type != 0 && !is_unresolved(s, member_type) ? scalar_of(s, member_type) : Scalar{};
                        bool bits_field = false;
                        field_bit_width(s, member, inner->inst, &bits_field);
                        u64 outer_bits = s->field_offsets.data[layout->first_field + index];
                        u64 inner_bits = s->field_offsets.data[inner->first_field + k];
                        // (Or an object, ".Statement = { .Cursor = c }": made from what is written.)
                        bool object = sc.kind == kNone && member_type != 0 && !is_unresolved(s, member_type) && canonical_type(s, member_type).kind == TypeKind::Record;
                        if ((!object && (sc.kind == kNone || sc.kind == kVoid || p->nodes.data[dn.last].kind == NodeKind::InitList)) || bits_field || outer_bits % 8 != 0 ||
                            inner_bits % 8 != 0) {
                            fail(e, "a list of initializers for a member of this kind");
                            return 0;
                        }
                        if (object) {
                            object_into(e, dn.last, offset_address(e, to, (outer_bits + inner_bits) / 8), member_type & ~kQualMask);
                        } else {
                            Val value = convert(e, rvalue_for(e, dn.last, member_type & ~kQualMask), member_type & ~kQualMask, false);
                            store(e, value, offset_address(e, to, (outer_bits + inner_bits) / 8));
                        }
                        inner_done = true;
                    }
                    if (inner_done) break;
                }
                default_member(e, layout, index, to);
                ++index;
            }
            if (inner_done) continue;
            item = dn.last;
            }
        }
        // One member from `from` (`own`: the item as written, not an element of a pack).
        auto field_from = [&](u32 from, bool own) -> bool {
            if (index >= layout->field_count) {
                fail(e, "a list of initializers of this form");
                return false;
            }
            u32 field = s->field_decls.data[layout->first_field + index];
            QualType field_type = p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : 0;
            if (p->decls.data[field].kind == DeclKind::Class && p->decls.data[field].name == 0) {
                // An unnamed union or struct in the class, "{ Name, {0} }": an object of its type.
                Why inner_why = Why::None;
                const RecordLayout* inner = layout_of(s, field, layout->inst, &inner_why);
                if (inner != nullptr) field_type = layout_type(s, inner);
            }
            u64 bits = s->field_offsets.data[layout->first_field + index];
            bool is_bit_field = false;
            if (field_type != 0) field_bit_width(s, field, layout->inst, &is_bit_field);
            if (field_type == 0 || is_unresolved(s, field_type) || (bits % 8 != 0 && !is_bit_field)) {
                fail(e, "a list of initializers for a member of this kind");
                return false;
            }
            if (p->nodes.data[from].kind == NodeKind::Pack && canonical_type(s, field_type).kind != TypeKind::Array) {
                fail(e, "a list of initializers for a class with a pack among them");
                return false;
            }
            Str address = offset_address(e, to, bits / 8);
            if (is_reference(s, field_type)) {
                bind_member(e, field_type, from, address);
                return true;
            }
            if (canonical_type(s, field_type).kind == TypeKind::Record) {
                if (own && takes_elided(e, from, field_type & ~kQualMask)) {
                    next = list_items_into(e, from, address, field_type & ~kQualMask, true);
                    return true;
                }
                object_into(e, from, address, field_type & ~kQualMask);
                return true;
            }
            if (canonical_type(s, field_type).kind == TypeKind::Array && p->nodes.data[from].kind == NodeKind::InitList) {
                array_into(e, from, address, field_type);
                return true;
            }
            if (canonical_type(s, field_type).kind == TypeKind::Array && own) {
                // An array member with its braces left out: its elements are the items from here
                // on ("std::array<int, 2> a{1, 2}"). (Not a string, which an array of characters
                // is made from as a whole.)
                Expr given = p->nodes.data[from].kind == NodeKind::Pack ? Expr{} : body_expr(&e->typer, from);
                if (given.type != 0 && canonical_type(s, given.type).kind == TypeKind::Array) {
                    fail(e, "a list of initializers for an array member from an array");
                    return false;
                }
                next = array_items_into(e, from, address, field_type, true);
                return true;
            }
            if (canonical_type(s, field_type).kind == TypeKind::Closure) {
                closure_into(e, from, address, field_type);
                return true;
            }
            Scalar sc = scalar_of(s, field_type);
            if (sc.kind != kNone && sc.kind != kVoid && p->nodes.data[from].kind == NodeKind::InitList && !is_bit_field) {
                // A number or a pointer in braces, ".FirstArraySlice = {}" (zero) or "{v}".
                u32 inner = p->nodes.data[from].first;
                if (inner == 0) {
                    ensure_block(e);
                    putf(e->out, "  store %s zeroinitializer, ptr %.*s, align %u\n", mem_type(sc), S(address), scalar_align(sc));
                    return true;
                }
                if (p->nodes.data[inner].next == 0 && p->nodes.data[inner].kind != NodeKind::InitList && p->nodes.data[inner].kind != NodeKind::Designator) from = inner;
            }
            if (sc.kind == kNone || sc.kind == kVoid || p->nodes.data[from].kind == NodeKind::InitList) {
                fail(e, "a list of initializers for a member that is not a number, a pointer or an object");
                return false;
            }
            Val value = convert(e, rvalue_for(e, from, field_type & ~kQualMask), field_type & ~kQualMask, false);
            store_member(e, value, address, layout, field, bits);
            return true;
        };
        if (p->nodes.data[item].kind == NodeKind::Pack && item == written && index < layout->field_count) {
            // "pattern..." for members that are not an array: a member from the pattern for each
            // element of the packs it names ("T(Forward<A>(Args)...)" of an aggregate).
            u32 at_field = s->field_decls.data[layout->first_field + index];
            QualType at_type = p->decls.data[at_field].kind == DeclKind::Field ? decl_type(s, at_field, layout->inst) : 0;
            if (at_type != 0 && !is_unresolved(s, at_type) && canonical_type(s, at_type).kind != TypeKind::Array) {
                PackUse use = {};
                if (!body_pack_use(&e->typer, item, &use)) {
                    fail(e, "an initializer that is a pack whose elements are not known");
                    return 0;
                }
                for (u32 k = 0; k < use.count && e->why == nullptr; ++k, ++index) {
                    u32 before = body_pack_begin(&e->typer, use, k);
                    bool made = field_from(p->nodes.data[item].first, false);
                    flush_temps(e);
                    body_pack_end(&e->typer, use, before);
                    if (!made) return 0;
                }
                --index;  // (the loop's step brings it back)
                continue;
            }
        }
        if (!field_from(item, item == written)) return 0;
    }
    // The members the list does not reach have their own initializers, if any.
    // (Not a union's: the one member written is the one it holds.)
    bool given = first_item != 0;
    for (; index < layout->field_count && e->why == nullptr && !((layout->flags & kLayoutUnion) && given); ++index) default_member(e, layout, index, to);
    return written;
}

// A member that is a lambda's closure, at `address`, a copy of the closure `init` names
// ("TPass{Lambda}", ": Lambda(InLambda)"): its bytes.
void closure_into(Emit* e, u32 init, Str address, QualType type) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (e->why != nullptr) return;
    if (init != 0) {
        const Node& in = p->nodes.data[init];
        if ((in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit || in.kind == NodeKind::MemInit) && in.first == in.last) init = in.first;
    }
    if (init == 0) {
        fail(e, "a member that is a lambda's closure with no lambda");
        return;
    }
    Expr typed = body_expr(&e->typer, init);
    Val from = expr(e, init);
    if (e->why != nullptr) return;
    if (!from.is_lvalue || canonical(s, from.type & ~kQualMask) != canonical(s, type & ~kQualMask)) {
        fail(e, "a member that is a lambda's closure made from something else");
        return;
    }
    if (closure_with_objects(e->m, s, type) != nullptr && e->temp_count != 0 && str_eq(e->temp_at[e->temp_count - 1], from.text) &&
        e->temp_flag[e->temp_count - 1].len == 0) {
        // The lambda written here: the objects it holds are the member's now, and the
        // temporary is not ended.
        --e->temp_count;
    } else if (closure_with_objects(e->m, s, type) != nullptr) {
        // Another closure: copied, or moved from one that is about to end.
        bool was = e->moving;
        e->moving = typed.category != kLvalue;
        copy_closure(e, address, from.text, type);
        e->moving = was;
        return;
    }
    u32 size = 0;
    u32 align = 1;
    if (const LambdaInfo* held = closure_with_objects(e->m, s, type)) {
        size = held->size;
    } else if (!closure_size(e, type, &size, &align)) {
        return;
    }
    ensure_block(e);
    e->m->uses_memcpy = true;
    putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %.*s, ptr align 1 %.*s, i64 %u, i1 false)\n", S(address), S(from.text), size);
}

// A member that is a reference, at `address`, is bound to what its initializer names.
void bind_member(Emit* e, QualType field_type, u32 init, Str address) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (e->why != nullptr) return;
    if (init != 0) {
        const Node& in = p->nodes.data[init];
        if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit || in.kind == NodeKind::MemInit) {
            if (in.first != in.last) {
                fail(e, "a reference with more than one initializer");
                return;
            }
            init = in.first;
        }
    }
    if (init == 0) {
        fail(e, "a reference with no initializer");
        return;
    }
    Val object = expr(e, init);
    if (e->why != nullptr) return;
    if (!object.is_lvalue) {
        fail(e, "a member that is a reference bound to a temporary");
        return;
    }
    Str bound = reference_to(e, object, canonical_type(s, field_type).a);
    if (e->why != nullptr) return;
    ensure_block(e);
    putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(bound), S(address));
}

void default_member_from(Emit* e, const RecordLayout* layout, u32 field, QualType field_type, TypeKind kind, u64 bits, Str address);

// Member `i` of an object of `layout`'s class at `to`, given no initializer where the object
// is made: its own initializer if it is declared with one; an object is made as one with
// nothing written is.
// Whether making an object of `type` with no initializer does nothing: no constructor of a
// class's own, in it or in its bases and members, no member initializer and no table to point
// to.
bool default_does_nothing(Emit* e, QualType type, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (depth > kMaxObjectNesting) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Array) return default_does_nothing(e, c.a, depth + 1);
    if (c.kind != TypeKind::Record) return true;
    const RecordLayout* layout = plain_layout(s, type);
    if (layout == nullptr || (layout->flags & (kLayoutPolymorphic | kLayoutUserCtorDtor | kLayoutVbptr)) || layout->vbase_count != 0) return false;
    OverloadResult r = body_constructor(&e->typer, type & ~kQualMask, 0, true);
    if (r.kind != Overload::Chosen || r.implicit != kImplicitDefault) return false;
    const RecordLayout copy = *plain_layout(s, type);
    for (u32 child = p->decls.data[copy.decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind != DeclKind::Field) continue;
        if (d.init != 0 || !default_does_nothing(e, decl_type(s, child, copy.inst), depth + 1)) return false;
    }
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr || !default_does_nothing(e, layout_type(s, inner), depth + 1)) return false;
    }
    return true;
}

void default_member(Emit* e, const RecordLayout* layout, u32 i, Str to) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (e->why != nullptr) return;
    u32 field = s->field_decls.data[layout->first_field + i];
    const Decl& fd = p->decls.data[field];
    u64 bits = s->field_offsets.data[layout->first_field + i];
    if (fd.kind != DeclKind::Field) return;  // an unnamed struct or union: its members have no initializers followed here
    QualType field_type = decl_type(s, field, layout->inst);
    if (field_type == 0 || is_unresolved(s, field_type)) {
        fail(e, "a member with no type");
        return;
    }
    TypeKind kind = canonical_type(s, field_type).kind;
    if (fd.init == 0 && kind == TypeKind::Array && !(layout->flags & kLayoutUnion)) {
        // An array of objects: each element made as one declared alone would be, in order.
        QualType element = field_type;
        u64 total = 1;
        while (canonical_type(s, element).kind == TypeKind::Array) {
            total *= canonical_type(s, element).b;
            element = canonical_type(s, element).a;
        }
        if (canonical_type(s, element).kind != TypeKind::Record) return;
        const RecordLayout* el = plain_layout(s, element);
        if (el != nullptr && default_does_nothing(e, element, 0)) return;
        u64 element_size = 0;
        u32 element_align = 0;
        Why size_why = Why::None;
        if (el == nullptr || !sema_size_align(s, element, &element_size, &element_align, &size_why) || element_size == 0) {
            fail(e, "an array member of objects that have a constructor");
            return;
        }
        Str array = offset_address(e, to, bits / 8);
        if (total <= 8) {
            for (u64 k = 0; k < total && e->why == nullptr; ++k) construct_into(e, element & ~kQualMask, 0, true, offset_address(e, array, k * element_size));
            return;
        }
        // (A longer one in a loop.)
        Str index = temp_slot(e, 8, 8);
        if (e->why != nullptr) return;
        ensure_block(e);
        putf(e->out, "  store i64 0, ptr %.*s, align 8\n", S(index));
        u32 head = e->labels++;
        u32 body = e->labels++;
        u32 done = e->labels++;
        branch(e, head);
        begin_block(e, head);
        Str at = temp_name(e);
        Str more = temp_name(e);
        putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(at), S(index));
        putf(e->out, "  %.*s = icmp ult i64 %.*s, %llu\n", S(more), S(at), static_cast<unsigned long long>(total));
        branch_if(e, more, body, done);
        begin_block(e, body);
        Str bytes = temp_name(e);
        Str place = temp_name(e);
        Str next = temp_name(e);
        putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(at), static_cast<unsigned long long>(element_size));
        putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(place), S(array), S(bytes));
        construct_into(e, element & ~kQualMask, 0, true, place);
        ensure_block(e);
        putf(e->out, "  %.*s = add i64 %.*s, 1\n", S(next), S(at));
        putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(next), S(index));
        branch(e, head);
        begin_block(e, done);
        return;
    }
    if (fd.init == 0 && kind != TypeKind::Record) return;
    // (A union's members: only one with an initializer of its own is made, and as a number
    // or a pointer.)
    // (An object with one is made by its constructor: "FSchemaView InnerSchema{NoInit};".)
    if ((layout->flags & kLayoutUnion) && (fd.init == 0 || kind == TypeKind::Array)) {
        if (fd.init != 0) fail(e, "a union's member of this kind with an initializer");
        return;
    }
    Str address = offset_address(e, to, bits / 8);
    // The initializer means what it does in the class (in a class template's instance, there:
    // "Index = kNull"), wherever the object is made: typed there, generated here.
    // ("this" there is the object made, wherever that is.)
    Typer around = e->typer;
    QualType this_before = e->this_class;
    Str at_before = e->this_at;
    if (fd.init != 0) {
        body_begin(s, &e->typer, field, layout->inst);
        e->this_class = type_record(s, tag_key(s, layout->name_decl != 0 ? layout->name_decl : layout->decl), layout->inst);
        e->this_at = to;
    }
    default_member_from(e, layout, field, field_type, kind, bits, address);
    e->typer = around;
    e->this_class = this_before;
    e->this_at = at_before;
}

void default_member_from(Emit* e, const RecordLayout* layout, u32 field, QualType field_type, TypeKind kind, u64 bits, Str address) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Decl& fd = p->decls.data[field];
    if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) {
        bind_member(e, field_type, fd.init, address);
    } else if (kind == TypeKind::Record) {
        const Node* in = fd.init != 0 ? &p->nodes.data[fd.init] : nullptr;
        bool direct = in != nullptr && (in->kind == NodeKind::ParenInit || in->kind == NodeKind::InitList);
        construct_into(e, field_type & ~kQualMask, fd.init, direct, address);
    } else if (kind == TypeKind::Array) {
        if (p->nodes.data[fd.init].kind != NodeKind::InitList) {
            fail(e, "an array member with an initializer that is not a list");
            return;
        }
        array_into(e, fd.init, address, field_type);
    } else {
        u32 init = fd.init;
        const Node& in = p->nodes.data[init];
        Val value = {};
        Scalar sc = scalar_of(s, field_type);
        if (sc.kind == kVector && in.kind == NodeKind::InitList && in.first != in.last) {
            // A vector from its elements.
            store(e, vector_from_list(e, field_type, init), address);
            return;
        }
        if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
            if (in.first != in.last) {
                fail(e, "a member with more than one initializer");
                return;
            }
            init = in.first;
        }
        if (sc.kind == kNone || sc.kind == kVoid || is_reference(s, field_type)) {
            fail(e, "a member of this type with an initializer");
            return;
        }
        if (init == 0) {
            value.scalar = sc;
            value.text = zero_text(s, field_type, sc);
        } else {
            value = convert(e, rvalue_for(e, init, field_type & ~kQualMask), field_type & ~kQualMask, false);
        }
        store_member(e, value, address, layout, field, bits);
    }
}

// An object of a plain class with no constructor called for it: its members that have
// initializers get them, and those that are objects are made the same way. `zero` first fills
// it with zeros ("T()" and "T{}").
void default_into(Emit* e, QualType type, Str to, bool zero, u32 depth) {
    Sema* s = e->s;
    bool part = e->part;
    bool body = e->special_body;
    e->part = false;
    e->special_body = false;
    if (e->why != nullptr) return;
    const RecordLayout* layout = plain_layout(s, type);
    if (layout == nullptr || depth > kMaxObjectNesting) {
        fail(e, "an object of a class that is not plain");
        return;
    }
    if (zero) copy_bytes(e, to, Str{}, layout);
    if (layout->vbase_count != 0 && !body) {
        // (A class with virtual bases: by its default constructor, which makes them.)
        call_special(e, type, kSpecialDefault, to, Str{}, part);
        return;
    }
    for (u32 i = 0; i + layout->vbase_count < layout->base_count && e->why == nullptr; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why base_why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
        if (bl == nullptr) {
            fail(e, "a base whose layout is not known");
            return;
        }
        e->part = true;
        construct_into(e, layout_type(s, bl), 0, true, offset_address(e, to, base.offset));
        layout = plain_layout(s, type);  // (making the base may have laid out more classes)
    }
    store_table(e, to, layout);
    for (u32 i = 0; i < layout->field_count && e->why == nullptr; ++i) {
        default_member(e, layout, i, to);
        layout = plain_layout(s, type);
    }
}

// Makes an object of class `type` at `to` from what is written at `init` (see
// body_constructor): the constructor semantic analysis chose is called with the arguments
// written, or where none is called the object is filled from the list or the value.
bool is_initializer_list(Sema* s, QualType type, QualType* element);
void initializer_list_into(Emit* e, QualType list, QualType element, const u32* nodes, u32 count, Str made);

// Whether the base `base` is the class `home` (a tag key) or has it among its own bases.
bool layout_holds_class(Sema* s, const BasePlace& base, u32 home, u32 depth) {
    Why why = Why::None;
    const RecordLayout* bl = depth < 8 ? layout_of(s, base.decl, base.inst, &why) : nullptr;
    if (bl == nullptr) return false;
    if (tag_key(s, bl->decl) == home || (bl->name_decl != 0 && tag_key(s, bl->name_decl) == home)) return true;
    for (u32 i = 0; i < bl->base_count; ++i) {
        if (layout_holds_class(s, s->bases.data[bl->first_base + i], home, depth + 1)) return true;
    }
    return false;
}

void converted_into(Emit* e, u32 node, const Expr& source, QualType from, QualType type, u32 converter, u32 converter_inst, Str to);

void construct_into(Emit* e, QualType type, u32 init, bool direct, Str to) {
    Sema* s = e->s;
    const Parser* p = s->p;
    // (A base's part: its constructor is told so, and does not make the virtual bases.)
    bool part = e->part;
    e->part = false;
    if (e->why != nullptr) return;
    if (plain_layout(s, type) == nullptr) {
        fail(e, "an object of a class that is not plain");
        return;
    }
    // ("return (T(a));": the parentheses change nothing.)
    while (init != 0 && p->nodes.data[init].kind == NodeKind::Paren && p->nodes.data[init].first != 0 && p->nodes.data[p->nodes.data[init].first].next == 0) {
        init = p->nodes.data[init].first;
    }
    QualType list_element = 0;
    if (init != 0 && p->nodes.data[init].kind == NodeKind::InitList && is_initializer_list(s, type, &list_element)) {
        // "f({a, b})" for a std::initializer_list<E>: made from the elements, by no constructor.
        u32 nodes[256] = {};
        u32 count = 0;
        for (u32 c = p->nodes.data[init].first; c != 0; c = p->nodes.data[c].next) {
            if (count == 256) {
                fail(e, "a list of initializers this long");
                return;
            }
            nodes[count++] = c;
        }
        initializer_list_into(e, canonical(s, type) & ~kQualMask, list_element, nodes, count, to);
        return;
    }
    for (u32 steps = 0; init != 0 && steps < 8; ++steps) {
        // "(T)x" and "static_cast<T>(x)" where T is the class: the object is made from x, as
        // "T(x)" makes it.
        u32 inner = init;
        while (p->nodes.data[inner].kind == NodeKind::Paren && p->nodes.data[inner].first != 0) inner = p->nodes.data[inner].first;
        const Node& cast = p->nodes.data[inner];
        if (cast.kind != NodeKind::CStyleCast && cast.kind != NodeKind::NamedCast) break;
        u32 operand = cast.first != 0 ? p->nodes.data[cast.first].next : 0;
        Expr made = body_expr(&e->typer, inner);
        if (operand == 0 || p->nodes.data[operand].next != 0 || made.type == 0 || made.category != kPrvalue ||
            canonical(s, made.type & ~kQualMask) != canonical(s, type & ~kQualMask)) {
            break;
        }
        init = operand;
        direct = true;
    }
    if (init != 0) {
        // "m(T(a, b))" and "T x(T(a, b))" where T is the class: the object is the one
        // "T(a, b)" makes, as after "=".
        const Node& n = p->nodes.data[init];
        // (Also "T x((T(a, b)))", with parentheses around it.)
        u32 only = (n.kind == NodeKind::ParenInit || n.kind == NodeKind::MemInit) && n.first != 0 && n.first == n.last ? n.first : 0;
        for (u32 steps = 0; only != 0 && steps < 8 && p->nodes.data[only].kind == NodeKind::Paren; ++steps) only = p->nodes.data[only].first;
        if (only != 0 && p->nodes.data[only].kind == NodeKind::Construct) {
            Expr made = body_expr(&e->typer, only);
            if (made.type != 0 && made.category == kPrvalue && canonical(s, made.type & ~kQualMask) == canonical(s, type & ~kQualMask)) {
                init = only;
                direct = false;
            }
        }
    }
    // "T(T(a))" after "=" makes nothing itself: the inner expression's value is the object,
    // as semantic analysis has it.
    for (u32 steps = 0; init != 0 && !direct && steps < 8 && p->nodes.data[init].kind == NodeKind::Construct; ++steps) {
        u32 only = p->nodes.data[init].first != 0 ? p->nodes.data[p->nodes.data[init].first].next : 0;
        if (only == 0 || p->nodes.data[only].next != 0 || p->nodes.data[only].kind != NodeKind::Construct) break;
        Expr outer = body_expr(&e->typer, init);
        Expr inner = body_expr(&e->typer, only);
        if (outer.type == 0 || inner.type == 0 || inner.category != kPrvalue || (canonical(s, inner.type) & ~kQualMask) != (canonical(s, type) & ~kQualMask) ||
            (canonical(s, outer.type) & ~kQualMask) != (canonical(s, type) & ~kQualMask)) {
            break;
        }
        init = only;
    }
    // "m(args...)" and "T x{args...}" where the pack has nothing here: "m()", "T x{}".
    bool empty_pack = false;
    if (init != 0) {
        const Node& n = p->nodes.data[init];
        PackUse use = {};
        empty_pack = (n.kind == NodeKind::ParenInit || n.kind == NodeKind::MemInit || n.kind == NodeKind::InitList) && n.first != 0 && n.first == n.last &&
                     p->nodes.data[n.first].kind == NodeKind::Pack && body_pack_use(&e->typer, n.first, &use) && use.count == 0;
    }
    OverloadResult r = body_constructor(&e->typer, type, init, direct);
    if (r.kind == Overload::Unknown && init != 0 && !(plain_layout(s, type)->flags & kLayoutUserCtorDtor)) {
        // A list with lists inside it, which semantic analysis does not decide: for a class
        // with no constructor of its own it can only fill the members.
        const Node& n = p->nodes.data[init];
        u32 inner = n.kind == NodeKind::Construct && n.first != 0 ? p->nodes.data[n.first].next : 0;
        bool list = n.kind == NodeKind::InitList || (inner != 0 && p->nodes.data[inner].kind == NodeKind::InitList && p->nodes.data[inner].next == 0);
        if (list) r.kind = Overload::None;
        // ("T x({a, b})": the copy or move constructor of a T made from the list, which is the
        // T the list makes.)
        if ((n.kind == NodeKind::ParenInit || n.kind == NodeKind::MemInit) && n.first != 0 && n.first == n.last && p->nodes.data[n.first].kind == NodeKind::InitList) {
            init = n.first;
            r.kind = Overload::None;
        }
    }
    if (r.kind == Overload::None) {
        if (init == 0) {
            fail(e, "an object with no initializer and no constructor");
            return;
        }
        // (Or "{}" for a class with virtual functions and no constructor of its own, which is no
        // aggregate: zeros, then what its constructor given without declaring it does.)
        const Node& braces = p->nodes.data[init];
        bool polymorphic = (plain_layout(s, type)->flags & kLayoutPolymorphic) && plain_layout(s, type)->vbase_count == 0;
        if (empty_pack || (polymorphic && braces.kind == NodeKind::InitList && braces.first == 0)) {
            e->part = part;
            default_into(e, type, to, true, 0);
            return;
        }
        // (A constructor's "m(x)" with no constructor called for m: x itself fills it, as
        // when x is a call that returns an object of m's class.)
        const Node& written = p->nodes.data[init];
        if (written.kind == NodeKind::MemInit && written.first != 0 && written.first == written.last && p->nodes.data[written.first].kind != NodeKind::InitList) {
            init = written.first;
        }
        value_into(e, init, to, type);
        return;
    }
    if (r.kind != Overload::Chosen && r.why == kWhyNoCandidate && init != 0 && (direct || p->nodes.data[init].kind == NodeKind::Construct)) {
        // "T x(v)", "(T)v", "T(v)" and "static_cast<T>(v)" of an object of another class that no
        // constructor of T takes: what v's conversion function to T returns, an explicit one
        // too, as direct-initialization has it ("(FQuat4d)Rotation" of a TQuaternion).
        const Node& n = p->nodes.data[init];
        u32 only = init;
        if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::MemInit) only = n.first != 0 && n.first == n.last ? n.first : 0;
        if (n.kind == NodeKind::InitList) only = 0;
        if (n.kind == NodeKind::Construct) {
            // ("T(v)": its one argument, after the type.)
            u32 arg = n.first != 0 ? p->nodes.data[n.first].next : 0;
            only = arg != 0 && p->nodes.data[arg].next == 0 ? arg : 0;
        }
        NodeKind only_kind = only != 0 ? p->nodes.data[only].kind : NodeKind::None;
        Expr source = only != 0 && only_kind != NodeKind::InitList && only_kind != NodeKind::Pack ? body_expr(&e->typer, only) : Expr{};
        QualType from = source.type != 0 ? canonical(s, source.type) & ~kQualMask : 0;
        if (from != 0 && from != (canonical(s, type) & ~kQualMask) && canonical_type(s, from).kind == TypeKind::Record) {
            u32 converter_inst = 0;
            u32 converter = class_conversion_to(s, from, type, &converter_inst, true);
            if (converter != 0) {
                converted_into(e, only, source, from, type, converter, converter_inst, to);
                return;
            }
        }
    }
    if (r.kind != Overload::Chosen) {
        switch (r.why) {
            case kWhyTemplate: fail(e, "an object whose constructor is a template whose arguments are not deduced"); break;
            case kWhyConversion: fail(e, "an object whose constructor is decided by a conversion that is not judged"); break;
            case kWhyAmbiguous: fail(e, "an object no constructor is the best for by the rules followed"); break;
            case kWhyTooMany: fail(e, "an object with more constructors than are looked at, or whose class's constructors are not found"); break;
            case kWhyNoCandidate: fail(e, "an object no constructor found can take the arguments of"); break;
            case kWhyInherited: fail(e, "an object of a class that inherits its base's constructors"); break;
            case kWhyList: fail(e, "an object from braces, of a class with a constructor from an initializer list"); break;
            case kWhyClass: fail(e, "an object of a class that is not complete"); break;
            default: fail(e, "an object whose constructor is not decided"); break;
        }
        return;
    }
    // What is written: "(a, b)" and "{a, b}" are the arguments; "T(a, b)" after "=" its own;
    // anything else is the one argument.
    u32 args[kMaxCallArgs] = {};
    u32 argc = 0;
    bool empty_list = false;
    u32 first = 0;      // the first argument written, where they are a list
    bool is_list = false;
    if (init != 0) {
        const Node& n = p->nodes.data[init];
        is_list = n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList || n.kind == NodeKind::MemInit;
        if (is_list) {
            first = empty_pack ? 0 : n.first;
            empty_list = first == 0;
        } else if (n.kind == NodeKind::Construct && !direct) {
            Expr made = body_expr(&e->typer, init);
            if (made.type != 0 && (canonical(s, made.type) & ~kQualMask) == (canonical(s, type) & ~kQualMask)) {
                u32 inner = n.first != 0 ? p->nodes.data[n.first].next : 0;
                if (inner != 0 && p->nodes.data[inner].kind == NodeKind::InitList && p->nodes.data[inner].next == 0 && p->toks.data[n.tok].kind != Tok::LParen) {
                    e->part = part;
                    construct_into(e, type, inner, true, to);
                    return;
                }
                PackUse use = {};
                if (inner != 0 && p->nodes.data[inner].kind == NodeKind::Pack && p->nodes.data[inner].next == 0 && body_pack_use(&e->typer, inner, &use) &&
                    use.count == 0) {
                    inner = 0;  // "T(args...)" where the pack has nothing here: "T()"
                }
                first = inner;
                empty_list = inner == 0;
                is_list = true;
            }
        }
        if (is_list && r.list_element != 0 && p->nodes.data[init].kind == NodeKind::InitList) {
            // ("T{a, b, ...}" by the constructor from a std::initializer_list, with more elements
            // than a call has arguments: they are kept where the list's are, however many.)
            u32 count = 0;
            for (u32 arg = first; arg != 0; arg = p->nodes.data[arg].next) ++count;
            if (count > kMaxCallArgs) {
                u32* items = static_cast<u32*>(arena_push(e->scratch, u64{count} * sizeof(u32), alignof(u32)));
                u32 at = 0;
                for (u32 arg = first; arg != 0; arg = p->nodes.data[arg].next) items[at++] = arg;
                e->part_call = part;
                list_constructed(e, r, items, count, to);
                return;
            }
        }
        if (is_list) {
            for (u32 arg = first; arg != 0; arg = p->nodes.data[arg].next) {
                if (argc == kMaxCallArgs) {
                    fail(e, "a constructor called with this many arguments");
                    return;
                }
                args[argc++] = arg;
            }
        } else {
            args[argc++] = init;
        }
    }
    if (r.list_element != 0) {
        // ("T({a, b})": the list's elements, as "T{a, b}" gives them. Not "T{{a, b}}", whose
        // one element is made from {a, b}.)
        if (argc == 1 && p->nodes.data[args[0]].kind == NodeKind::InitList && (init == 0 || p->nodes.data[init].kind != NodeKind::InitList)) {
            u32 list = args[0];
            argc = 0;
            for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next) {
                if (argc == kMaxCallArgs) {
                    fail(e, "a list of initializers of this length for a constructor");
                    return;
                }
                args[argc++] = item;
            }
        }
        e->part_call = part;
        list_constructed(e, r, args, argc, to);
        return;
    }
    if (r.implicit == kImplicitNone) {
        // A constructor declared "= default" is the one the class would have had anyway.
        const DeclSyntax* sx = syntax_or_null(s, r.decl);
        if (sx != nullptr && (sx->extra & kSyntaxDefaulted)) {
            QualType declared = decl_type(s, r.decl, r.inst);
            const Type dt = declared != 0 && !is_unresolved(s, declared) ? canonical_type(s, declared) : Type{};
            bool moves = dt.kind == TypeKind::Function && dt.c == 1 && canonical_type(s, s->type_lists.data[dt.b]).kind == TypeKind::RValueRef;
            r.implicit = argc == 0 ? kImplicitDefault : moves ? kImplicitMove : kImplicitCopy;
            if (r.implicit == kImplicitDefault) {
                // Its members' initializers are read as the constructor's own would be: in the
                // class's instance ("T def = T();" of a class template).
                Typer around = e->typer;
                body_begin(s, &e->typer, r.decl, r.inst);
                e->part = part;
            default_into(e, type, to, empty_list, 0);
                e->typer = around;
                return;
            }
        }
    }
    if (r.implicit == kImplicitAggregate) {
        // "T(a, b)" of an aggregate: its members from the arguments, as from "{a, b}".
        if (!is_list || first == 0) {
            fail(e, "an aggregate made from parentheses written this way");
            return;
        }
        list_items_into(e, first, to, type & ~kQualMask, false);
        return;
    }
    if (r.implicit == kImplicitDefault) {
        // No constructor of the class's own: its members' initializers, after zeros if the
        // parentheses or braces are written.
        e->part = part;
            default_into(e, type, to, empty_list, 0);
        return;
    }
    if (r.implicit == kImplicitCopy || r.implicit == kImplicitMove) {
        // A plain class's copy is its bytes.
        if (argc != 1) {
            fail(e, "a copy from something that is not one expression");
            return;
        }
        // ("T({x})" with x a T: x is what is copied, [dcl.init.list]/3.9.)
        u32 from = args[0];
        const Node& braces = p->nodes.data[from];
        if (braces.kind == NodeKind::InitList && braces.first != 0 && p->nodes.data[braces.first].next == 0 && p->nodes.data[braces.first].kind != NodeKind::InitList &&
            p->nodes.data[braces.first].kind != NodeKind::Designator) {
            Expr element = body_expr(&e->typer, braces.first);
            if (element.type != 0 && !is_unresolved(s, element.type) && canonical_type(s, element.type).kind == TypeKind::Record &&
                (canonical(s, element.type) & ~kQualMask) == (canonical(s, type) & ~kQualMask)) {
                from = braces.first;
            }
        }
        // (A move: each member that is an object by its class's own constructor that moves, if it has one.)
        if (plain_layout(s, type)->vbase_count != 0) {
            // (A class with virtual bases: copied by its special member, from the object.)
            Val source = expr(e, from);
            if (e->why != nullptr) return;
            if (!source.is_lvalue) return (void)fail(e, "a copy of a class with virtual bases from a value");
            bool moving = e->moving;
            e->moving = r.implicit == kImplicitMove;
            call_special(e, type, e->moving ? kSpecialMove : kSpecialCopy, to, source.text, part);
            e->moving = moving;
            return;
        }
        e->move_value = r.implicit == kImplicitMove;
        value_into(e, from, to, type);
        e->move_value = false;
        return;
    }
    {
        // A constructor the class inherits from its base ("using Base::Base;"), or that base
        // from its own: the constructor makes the part of the object that is its class, and
        // each class on the way out is finished as a constructor of its own with nothing
        // written would: its table of virtual functions, then its members' own initializers.
        QualType steps[8] = {};
        u64 offsets[8] = {};
        u32 depth = 0;
        QualType at = type & ~kQualMask;
        u64 offset = 0;
        u32 home = tag_key(s, home_scope(p, r.decl).owner);
        for (;;) {
            const RecordLayout* layout = plain_layout(s, at);
            if (layout == nullptr) {
                fail(e, "an object of a class that is not plain");
                return;
            }
            if (tag_key(s, layout->decl) == home || (layout->name_decl != 0 && tag_key(s, layout->name_decl) == home)) break;
            // (Of several bases, the first must be the one the constructor is of: the others
            // are made after it as with nothing written, below.)
            if (depth == 8 || layout->base_count == 0 || layout->vbase_count != 0 ||
                (layout->base_count != 1 && !layout_holds_class(s, s->bases.data[layout->first_base], home, 0))) {
                fail(e, "an object of a class that inherits its base's constructors");
                return;
            }
            steps[depth] = at;
            offsets[depth] = offset;
            ++depth;
            const BasePlace& base = s->bases.data[layout->first_base];
            Why base_why = Why::None;
            const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
            if (bl == nullptr) {
                fail(e, "a base whose layout is not known");
                return;
            }
            offset += base.offset;
            at = layout_type(s, bl);
        }
        if (depth != 0) {
            emit_call(e, 0, r.decl, r.inst, 0, false, args, argc, false, offset_address(e, to, offset));
            while (depth != 0 && e->why == nullptr) {
                --depth;
                Str base_part = offset_address(e, to, offsets[depth]);
                const RecordLayout* layout = plain_layout(s, steps[depth]);
                for (u32 b = 1; b < layout->base_count && e->why == nullptr; ++b) {
                    const BasePlace& other = s->bases.data[layout->first_base + b];
                    Why other_why = Why::None;
                    const RecordLayout* ol = layout_of(s, other.decl, other.inst, &other_why);
                    if (ol == nullptr) {
                        fail(e, "a base whose layout is not known");
                        return;
                    }
                    construct_into(e, layout_type(s, ol), 0, true, offset_address(e, base_part, other.offset));
                    layout = plain_layout(s, steps[depth]);
                }
                store_table(e, base_part, layout);
                for (u32 i = 0; i < layout->field_count && e->why == nullptr; ++i) {
                    default_member(e, layout, i, base_part);
                    layout = plain_layout(s, steps[depth]);
                }
            }
            return;
        }
    }
    e->part_call = part;
    emit_call(e, 0, r.decl, r.inst, 0, false, args, argc, false, to);
}

// A constructor that takes a std::initializer_list, `r`, called for the object at `to` with
// what is written in braces: the elements are made in an array that lasts as long as the
// expression, and the list is where that begins and ends (or how many it has, if the class is
// written so).
void initializer_list_into(Emit* e, QualType list, QualType element, const u32* nodes, u32 count, Str made);

void list_constructed(Emit* e, const OverloadResult& r, const u32* nodes, u32 count, Str to) {
    Sema* s = e->s;
    // (Kept for the constructor's call: making the elements calls others first.)
    bool part_call = e->part_call;
    e->part_call = false;
    QualType element = canonical(s, r.list_element) & ~kQualMask;
    QualType declared = decl_type(s, r.decl, r.inst);
    const Type ft = declared != 0 && !is_unresolved(s, declared) ? canonical_type(s, declared) : Type{};
    QualType list = ft.kind == TypeKind::Function && ft.c != 0 ? canonical(s, s->type_lists.data[ft.b]) & ~kQualMask : 0;
    // (Taken by reference, "const std::initializer_list<T>&": the list made is what it refers to.)
    if (list != 0 && is_reference(s, list)) list = canonical(s, canonical_type(s, list).a) & ~kQualMask;
    Str made = temp_slot(e, 16, 8);
    if (e->why != nullptr) return;
    initializer_list_into(e, list, element, nodes, count, made);
    if (e->why != nullptr) return;
    Val given = {};
    given.text = made;
    given.type = list;
    given.is_lvalue = true;
    e->call_given = &given;
    e->call_given_count = 1;
    e->part_call = part_call;
    emit_call(e, 0, r.decl, r.inst, 0, false, nullptr, 0, false, to);
}

// The std::initializer_list<element> of type `list` at `made`, of what is written in braces:
// the elements are made in an array that lasts as long as the expression, and the list is
// where that begins and ends (or how many it has, if the class is written so).
void initializer_list_into(Emit* e, QualType list, QualType element, const u32* nodes, u32 count, Str made) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const RecordLayout* layout = list != 0 && canonical_type(s, list).kind == TypeKind::Record ? plain_layout(s, list) : nullptr;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (layout == nullptr || layout->size != 16 || layout->field_count != 2 || layout->base_count != 0 || !sema_size_align(s, element, &size, &align, &why) || size == 0) {
        fail(e, "a list of initializers for a constructor whose list is not of a known form");
        return;
    }
    QualType second = decl_type(s, s->field_decls.data[layout->first_field + 1], layout->inst);
    bool ends = second != 0 && !is_unresolved(s, second) && canonical_type(s, second).kind == TypeKind::Pointer;
    // How many elements: a pack written among them is one for each of its own.
    PackUse uses[4] = {};
    u32 use_count = 0;
    u32 total = 0;
    for (u32 i = 0; i < count; ++i) {
        if (p->nodes.data[nodes[i]].kind != NodeKind::Pack) {
            ++total;
            continue;
        }
        if (use_count == 4 || !body_pack_use(&e->typer, nodes[i], &uses[use_count])) {
            fail(e, "an argument that is a pack whose elements are not known");
            return;
        }
        total += uses[use_count++].count;
    }
    if (total > 4096) {
        fail(e, "a list of initializers of this length for a constructor");
        return;
    }
    if (total == 0) {
        // "{}": an empty list, which points at nothing.
        ensure_block(e);
        putf(e->out, "  store ptr null, ptr %.*s, align 8\n", S(made));
        Str after = offset_address(e, made, 8);
        putf(e->out, ends ? "  store ptr null, ptr %.*s, align 8\n" : "  store i64 0, ptr %.*s, align 8\n", S(after));
        return;
    }
    // (The list a static variable is: its elements are a variable of the module that lasts as
    // long as it does, "?$RT1@" and the variable's name without its "?", as clang names it.)
    Str backing = e->list_backing;
    e->list_backing = Str{};
    Str array = {};
    if (backing.len != 0) {
        bool named = backing.len > 3 && backing.data[2] == '?';  // ("@\"?v@...\"", not "@\"static.<n>.<n>\"")
        u64 name_at = arena_pos(e->scratch);
        if (named) {
            putf(e->scratch, "@\"?$RT1@%.*s", static_cast<int>(backing.len - 3), backing.data + 3);
        } else {
            putf(e->scratch, "%.*s.list\"", static_cast<int>(backing.len - 1), backing.data);
        }
        array = Str{reinterpret_cast<const char*>(e->scratch->base) + name_at, arena_pos(e->scratch) - name_at};
        u64 text_at = arena_pos(e->scratch);
        if (named) putf(e->scratch, "$%.*s = comdat any\n\n", static_cast<int>(array.len - 1), array.data + 1);
        putf(e->scratch, "%.*s = %s global [%llu x i8] zeroinitializer%s, align %u\n\n", S(array), named ? "linkonce_odr dso_local" : "internal",
             static_cast<unsigned long long>(size * total), named ? ", comdat" : "", align);
        e->m->static_definitions.push(Str{reinterpret_cast<const char*>(e->scratch->base) + text_at, arena_pos(e->scratch) - text_at});
    } else {
        array = temp_slot(e, static_cast<u32>(size * total), align);
    }
    if (e->why != nullptr) return;
    Scalar sc = scalar_of(s, element);
    bool is_class = canonical_type(s, element).kind == TypeKind::Record;
    if (!is_class && (sc.kind == kNone || sc.kind == kVoid)) {
        fail(e, "a list of initializers whose elements are of this type");
        return;
    }
    u32 at = 0;
    u32 use = 0;
    for (u32 i = 0; i < count && e->why == nullptr; ++i) {
        bool pack = p->nodes.data[nodes[i]].kind == NodeKind::Pack;
        u32 node = pack ? p->nodes.data[nodes[i]].first : nodes[i];
        u32 times = pack ? uses[use].count : 1;
        for (u32 k = 0; k < times && e->why == nullptr; ++k) {
            u32 before = pack ? body_pack_begin(&e->typer, uses[use], k) : 0;
            Str place = at == 0 ? array : offset_address(e, array, size * at);
            if (is_class) {
                construct_into(e, element, node, false, place);
                if (backing.len == 0) push_temp(e, place, element);
            } else {
                Val value = convert(e, rvalue_for(e, node, element), element, false);
                store(e, value, place);
            }
            if (pack) body_pack_end(&e->typer, uses[use], before);
            ++at;
        }
        if (pack) ++use;
    }
    if (e->why != nullptr) return;
    ensure_block(e);
    if (backing.len != 0 && needs_destruction(s, element, 0)) {
        // (Elements that are ended, when the program ends, as the list's variable is.)
        Str registered = temp_name(e);
        putf(e->out, "  %.*s = call i32 @atexit(ptr @\"static.end.%u\")\n", S(registered), e->m->static_end_names.count);
        e->m->static_end_names.push(array);
        e->m->static_end_types.push(type_array(s, element, total, false));
        e->m->uses_atexit = true;
    }
    putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(array), S(made));
    Str after = offset_address(e, made, 8);
    if (ends) {
        Str end = offset_address(e, array, size * total);
        putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(end), S(after));
    } else {
        putf(e->out, "  store i64 %u, ptr %.*s, align 8\n", total, S(after));
    }
}

// Whether `type` is a std::initializer_list; its element type in *element.
bool is_initializer_list(Sema* s, QualType type, QualType* element) {
    const Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (c.kind != TypeKind::Record || c.d == 0) return false;
    const Inst& in = s->insts.data[c.d];
    const Decl& td = s->p->decls.data[in.tmpl];
    Str name = in.tmpl != 0 && td.name != 0 && td.name < kNameSpecial ? ident_text(s, td.name) : Str{};
    if (name.len != 16 || std::memcmp(name.data, "initializer_list", 16) != 0 || in.arg_count != 1 || s->targs.data[in.first_arg].kind != ArgKind::Type) return false;
    *element = canonical(s, s->targs.data[in.first_arg].type) & ~kQualMask;
    return true;
}

// Makes the object of class `type` that the expression at `node` is, at `to`, as a parameter
// or a result is made from its argument or returned expression.
void object_into(Emit* e, u32 node, Str to, QualType type) { construct_into(e, type, node, false, to); }

// Fills the object of class `type` at `to` from the expression at `node` where no constructor
// is called: a list of initializers fills an aggregate, a call writes its result there, and
// another object's bytes are copied.
// Makes an object of class `type` at `to` from the value at `node` (`source` its type, of
// class `from`) by conversion function `converter` of that class, in `converter_inst`.
void converted_into(Emit* e, u32 node, const Expr& source, QualType from, QualType type, u32 converter, u32 converter_inst, Str to) {
    Sema* s = e->s;
    QualType target = conversion_target(s, converter, converter_inst);
    if (is_reference(s, target)) {
        // (One that returns a reference to an object of the class: a copy of that.)
        if ((canonical(s, canonical_type(s, target).a) & ~kQualMask) != (canonical(s, type) & ~kQualMask) || source.category == kPrvalue) {
            fail(e, "an object made by a conversion function that returns a reference");
            return;
        }
        Val object = expr(e, node);
        if (e->why != nullptr) return;
        Val referred = call_given(e, node, converter, converter_inst, target, &object, 1, Str{});
        if (e->why != nullptr) return;
        copy_object(e, to, referred.text, type & ~kQualMask, false, 0);
        return;
    }
    Val object = {};
    if (source.category == kPrvalue) {
        const RecordLayout* whole = plain_layout(s, from);
        if (whole == nullptr) {
            fail(e, "an object of a class that is not plain");
            return;
        }
        object.text = temp_slot(e, whole->size, whole->align);
        object.type = from;
        object.is_lvalue = true;
        push_temp(e, object.text, from);
        object_into(e, node, object.text, from);
    } else {
        object = expr(e, node);
    }
    if (e->why != nullptr) return;
    Val made = call_given(e, node, converter, converter_inst, type & ~kQualMask, &object, 1, to);
    (void)made;
}

void value_into(Emit* e, u32 node, Str to, QualType type) {
    Sema* s = e->s;
    const Parser* p = s->p;
    // (Whether this object is moved from what it is given: asked for by whoever calls, and
    // not passed on to what the expression itself makes.)
    bool moving = e->move_value;
    e->move_value = false;
    if (e->why != nullptr) return;
    const RecordLayout* layout = plain_layout(s, type);
    if (layout == nullptr) {
        fail(e, "an object of a class that is not plain");
        return;
    }
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Conditional) {
        // "c ? a : b" that makes an object of the class: whichever is chosen makes this one.
        Expr typed = body_expr(&e->typer, node);
        if (typed.type != 0 && typed.category == kPrvalue && canonical(s, typed.type & ~kQualMask) == canonical(s, type & ~kQualMask)) {
            conditional_made(e, node, to);
            return;
        }
    }
    if (n.kind == NodeKind::InitList || n.kind == NodeKind::ParenInit) {
        // "{}" is zeros, "{x}" with x of the class is x, anything else the fields.
        if (n.first != 0 && n.first == n.last) {
            Expr only = body_expr(&e->typer, n.first);
            if (only.type != 0 && canonical(s, only.type & ~kQualMask) == canonical(s, type & ~kQualMask)) {
                value_into(e, n.first, to, type);
                return;
            }
        }
        if (n.kind == NodeKind::ParenInit && n.first != 0) {
            fail(e, "an object made from arguments in parentheses");
            return;
        }
        list_into(e, node, to, type);
        return;
    }
    {
        // A value of a class derived from this one: the object is a copy of its base's part
        // ("Base b = Derived(x);", and a Derived given where a Base is taken by value).
        Expr source = body_expr(&e->typer, node);
        QualType from = source.type != 0 ? canonical(s, source.type) & ~kQualMask : 0;
        u64 offset = 0;
        bool down = false;
        if (from != 0 && from != (canonical(s, type) & ~kQualMask) && canonical_type(s, from).kind == TypeKind::Record &&
            class_offset(s, from, canonical(s, type) & ~kQualMask, &offset, &down) && !down) {
            const RecordLayout* whole = plain_layout(s, from);
            if (whole == nullptr) {
                fail(e, "an object of a class that is not plain");
                return;
            }
            Str made = {};
            if (source.category == kPrvalue) {
                made = temp_slot(e, whole->size, whole->align);
                push_temp(e, made, from);
                object_into(e, node, made, from);
            } else {
                made = expr(e, node).text;
            }
            if (e->why != nullptr) return;
            copy_object(e, to, offset_address(e, made, offset), type, false, 0);
            return;
        }
        // A value of another class that converts itself to this one: the object is what its
        // conversion function returns.
        u32 converter_inst = 0;
        u32 converter = from != 0 && from != (canonical(s, type) & ~kQualMask) && canonical_type(s, from).kind == TypeKind::Record
                            ? class_conversion_to(s, from, type, &converter_inst, false) : 0;
        if (converter != 0) {
            converted_into(e, node, source, from, type, converter, converter_inst, to);
            return;
        }
    }
    if (n.kind == NodeKind::Construct) {
        // "T{...}" and "T()": the type, then the list or the arguments.
        Expr typed = body_expr(&e->typer, node);
        if (typed.type == 0 || canonical(s, typed.type & ~kQualMask) != canonical(s, type & ~kQualMask)) {
            fail(e, "a temporary of another class");
            return;
        }
        u32 after = n.first != 0 ? p->nodes.data[n.first].next : 0;
        if (after == 0) {
            copy_bytes(e, to, Str{}, layout);
        } else if (p->nodes.data[after].kind == NodeKind::InitList && p->nodes.data[after].next == 0) {
            value_into(e, after, to, type);
        } else {
            // "T(x)": x, where it is of the class; else, and "T(a, b)", by its constructor.
            Expr only = p->nodes.data[after].next == 0 && p->nodes.data[after].kind != NodeKind::Pack ? body_expr(&e->typer, after) : Expr{};
            if (only.type != 0 && canonical(s, only.type & ~kQualMask) == canonical(s, type & ~kQualMask)) {
                value_into(e, after, to, type);
            } else if (body_constructor(&e->typer, type, node, false).kind != Overload::None) {
                construct_into(e, type, node, false, to);
            } else if (p->nodes.data[after].next == 0) {
                value_into(e, after, to, type);  // (converted by a conversion function of x's)
            } else {
                fail(e, "a temporary made by no constructor from what it is given");
            }
        }
        return;
    }
    Expr typed = body_expr(&e->typer, node);
    if (typed.type != 0 && canonical(s, typed.type & ~kQualMask) != canonical(s, type & ~kQualMask) &&
        canonical_type(s, typed.type).kind == TypeKind::Record) {
        // An object of a derived class: the copy is of its part that is this class.
        Val whole = expr(e, node);
        if (e->why != nullptr) return;
        Str part = whole.is_lvalue ? reference_to(e, whole, type) : Str{};
        if (e->why != nullptr) return;
        if (part.len == 0) {
            fail(e, "an object made from a value that has no address");
            return;
        }
        e->moving = moving;
        copy_bytes(e, to, part, plain_layout(s, type));
        e->moving = false;
        return;
    }
    if (typed.type == 0 || canonical(s, typed.type & ~kQualMask) != canonical(s, type & ~kQualMask)) {
        fail(e, "an object made from something that is not one of its class");
        return;
    }
    bool calls = n.kind == NodeKind::Call || ((n.kind == NodeKind::Binary || n.kind == NodeKind::Unary || n.kind == NodeKind::Postfix) &&
                                             is_overloaded(e, node));
    if (calls && typed.category == kPrvalue) {
        e->into = to;
        Val made = expr(e, node);
        e->into = Str{};
        if (e->why == nullptr && !str_eq(made.text, to)) copy_bytes(e, to, made.text, layout);
        return;
    }
    Val from = expr(e, node);
    if (e->why != nullptr) return;
    if (!from.is_lvalue) {
        fail(e, "an object made from a value that has no address");
        return;
    }
    e->moving = moving;
    copy_bytes(e, to, from.text, layout);
    e->moving = false;
}

Val cast_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a cast with no type");
    if (n.kind == NodeKind::NamedCast && kw_at(s, n.tok) == Kw::dynamic_cast_) {
        // To the class itself or one of its bases, which needs no type information: the same
        // as static_cast ("*dynamic_cast<const IMeshMergeUtilities*>(&Utilities)"). A cast down
        // or across asks the object's type at run time, which Unreal builds without.
        Expr operand = n.last != 0 ? body_expr(&e->typer, n.last) : Expr{};
        if (operand.type == 0) return fail(e, "dynamic_cast");
        QualType from = canonical(s, operand.type) & ~kQualMask;
        QualType to = canonical(s, typed.type) & ~kQualMask;
        const Type tc = canonical_type(s, to);
        if (tc.kind == TypeKind::Pointer) {
            const Type fc = canonical_type(s, from);
            if (fc.kind != TypeKind::Pointer) return fail(e, "dynamic_cast");
            from = canonical(s, fc.a) & ~kQualMask;
            to = canonical(s, tc.a) & ~kQualMask;
        }
        bool up = from == to;
        if (!up && canonical_type(s, from).kind == TypeKind::Record && canonical_type(s, to).kind == TypeKind::Record) {
            const Type fr = canonical_type(s, from);
            const Type tr = canonical_type(s, to);
            bool derived = false;
            Why why = Why::None;
            up = is_base_of(s, Entity{tr.a, tr.d}, Entity{fr.a, fr.d}, &derived, &why, 0) && derived;
        }
        if (!up) return fail(e, "dynamic_cast to a class that is not a base, which asks the type at run time");
    }
    if (n.last == 0 || n.last == n.first) return fail(e, "a cast without an operand");
    if (scalar_of(s, typed.type).kind == kVoid) {
        // "(void)x": x is worked out, whatever it is, and nothing is made of it.
        Val ignored = expr(e, n.last);
        (void)ignored;
        Val nothing = {};
        nothing.type = typed.type;
        nothing.scalar = Scalar{kVoid, 0, false};
        return nothing;
    }
    {
        // "static_cast<int (*)(int)>(lambda)": the function the lambda converts to.
        Expr operand = body_expr(&e->typer, n.last);
        if (operand.type != 0 && canonical_type(s, operand.type).kind == TypeKind::Closure && canonical_type(s, typed.type).kind == TypeKind::Pointer) {
            return closure_pointer(e, n.last, typed.type);
        }
    }
    if (typed.category == kPrvalue && canonical_type(s, typed.type).kind == TypeKind::Record) {
        // A cast to a class: a temporary of it, made from the operand as "T(x)" makes one.
        const RecordLayout* layout = plain_layout(s, typed.type);
        if (layout == nullptr) return fail(e, "a cast to a class that is not plain");
        Val made = {};
        made.text = temp_slot(e, layout->size, layout->align);
        made.type = typed.type & ~kQualMask;
        made.is_lvalue = true;
        if (e->why != nullptr) return Val{};
        push_temp(e, made.text, typed.type & ~kQualMask);
        construct_into(e, typed.type & ~kQualMask, node, true, made.text);
        return made;
    }
    if (typed.category != kPrvalue && n.kind == NodeKind::NamedCast && kw_at(s, n.tok) == Kw::static_cast_) {
        // "static_cast<const T&>(p)" of an object of a class T is not related to: a temporary T
        // made from it, as "const T& t(p);" binds ([expr.static.cast]/4).
        Expr operand = body_expr(&e->typer, n.last);
        QualType from = operand.type != 0 ? canonical(s, operand.type) & ~kQualMask : 0;
        QualType to = canonical(s, typed.type) & ~kQualMask;
        const Type fc = from != 0 ? canonical_type(s, from) : Type{};
        const Type tc = canonical_type(s, to);
        if (from != to && fc.kind == TypeKind::Record && tc.kind == TypeKind::Record && (typed.category == kXvalue || (qt_quals(canonical(s, typed.type)) & kQualConst))) {
            bool up = false;
            bool down = false;
            Why why = Why::None;
            bool known = is_base_of(s, Entity{tc.a, tc.d}, Entity{fc.a, fc.d}, &up, &why, 0) && is_base_of(s, Entity{fc.a, fc.d}, Entity{tc.a, tc.d}, &down, &why, 0);
            bool related = !known || up || down;
            if (!related) {
                Str holder = converted_for_reference(e, n.last, to);
                if (e->why != nullptr) return Val{};
                if (holder.len == 0) return fail(e, "a cast to a reference to a class that is not a base");
                Val v = {};
                v.text = holder;
                v.type = typed.type;
                v.scalar = scalar_of(s, typed.type);
                v.is_lvalue = true;
                return v;
            }
        }
    }
    if (typed.category != kPrvalue) {
        // A cast to a reference names the same object: "static_cast<T&&>(x)" is x. To a base
        // class, the base's part of it.
        Val object = expr(e, n.last);
        if (e->why != nullptr) return Val{};
        if (!object.is_lvalue) return fail(e, "a cast of a value to a reference");
        QualType from = canonical(s, object.type) & ~kQualMask;
        QualType to = canonical(s, typed.type) & ~kQualMask;
        Val v = object;
        if (from != to) {
            if (canonical_type(s, from).kind == TypeKind::Record && canonical_type(s, to).kind == TypeKind::Record) {
                Why why = Why::None;
                const RecordLayout* layout = sema_type_layout(s, from, &why);
                const RecordLayout* base = sema_type_layout(s, to, &why);
                u64 offset = 0;
                bool named = n.kind == NodeKind::NamedCast;
                bool down = false;
                if (layout != nullptr && base != nullptr && (base_layout_place(s, layout, base, &offset, 0) || base_place(s, layout, base->decl, &offset, 0))) {
                    v.text = offset_address(e, object.text, offset);
                } else if (class_offset(s, from, to, &offset, &down) && down && !(named && kw_at(s, n.tok) == Kw::reinterpret_cast_)) {
                    // To a class derived from the object's: the object the base is part of.
                    ensure_block(e);
                    v.text = temp_name(e);
                    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 -%llu\n", S(v.text), S(object.text), static_cast<unsigned long long>(offset));
                } else if (named && kw_at(s, n.tok) != Kw::reinterpret_cast_) {
                    return fail(e, "a cast to a reference to a class that is not a base");
                }
                // (Otherwise "(T&)x" and reinterpret_cast: the same bytes, taken for a T.)
            } else if (n.kind == NodeKind::NamedCast && kw_at(s, n.tok) == Kw::static_cast_) {
                return fail(e, "a static_cast to a reference to another type");
            }
        }
        v.type = typed.type;
        v.scalar = scalar_of(s, typed.type);
        return v;
    }
    Val operand = expr(e, n.last);
    if (e->why != nullptr) return Val{};
    if (operand.is_lvalue && operand.scalar.kind == kNone && canonical_type(s, operand.type).kind == TypeKind::Record) {
        // An object cast to a number or a pointer: its conversion function, an explicit one too.
        operand = through_conversion_to(e, operand, typed.type);
    } else if (operand.is_lvalue) {
        operand = load(e, operand);
    }
    if (e->why != nullptr) return Val{};
    return convert(e, operand, typed.type, true);
}

Val subscript_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Node& n = s->p->nodes.data[node];
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a subscript with no type");
    if (is_overloaded(e, node)) return operator_call(e, node);
    {
        // An element of a vector: the vector in memory is its elements one after another.
        Expr whole = body_expr(&e->typer, n.first);
        if (whole.type != 0 && canonical_type(s, whole.type).kind == TypeKind::Vector) {
            Val vector = expr(e, n.first);
            Val index = rvalue(e, n.last);
            if (e->why != nullptr) return Val{};
            if (vector.scalar.kind != kVector) return fail(e, "an element of something that is not a vector");
            Str offset = to_scalar(e, index, Scalar{kInt, 64, index.scalar.is_signed}, false);
            if (e->why != nullptr) return Val{};
            ensure_block(e);
            if (!vector.is_lvalue) {
                // Of a vector that is a value: that element of it.
                Val element = {};
                element.text = temp_name(e);
                element.type = typed.type & ~kQualMask;
                element.scalar = scalar_of(s, typed.type);
                Scalar lane = element.scalar;
                if ((lane.kind != kInt && lane.kind != kFloat) || lane.bits != vector.scalar.bits) return fail(e, "an element of a vector of this type");
                putf(e->out, "  %.*s = extractelement %s %.*s, i64 %.*s\n", S(element.text), reg_type(vector.scalar), S(vector.text), S(offset));
                return element;
            }
            Str scaled = temp_name(e);
            Str place = temp_name(e);
            putf(e->out, "  %.*s = mul i64 %.*s, %u\n", S(scaled), S(offset), vector.scalar.bits / 8u);
            putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(place), S(vector.text), S(scaled));
            Val element = {};
            element.text = place;
            element.type = typed.type;
            element.scalar = scalar_of(s, typed.type);
            element.is_lvalue = true;
            return element;
        }
    }
    Val a = {};
    Expr whole = body_expr(&e->typer, n.first);
    Expr converted = {};
    if (whole.type != 0 && canonical_type(s, whole.type).kind == TypeKind::Record) {
        // Of an object whose class converts to a pointer, "operator T*()": what that gives.
        if (class_scalar_conversion(s, whole, false, &converted) != 1) return fail(e, "a subscript of an object of a class with no conversion to a pointer");
        a = through_conversion(e, expr(e, n.first), false);
        if (e->why == nullptr && a.scalar.kind != kPointer) a = convert(e, a, converted.type, false);
    } else {
        a = rvalue(e, n.first);
    }
    Val b = rvalue(e, n.last);
    if (e->why != nullptr) return Val{};
    // "p[i]" and "i[p]" are both *(p + i).
    if (a.scalar.kind != kPointer) {
        Val swap = a;
        a = b;
        b = swap;
    }
    if (a.scalar.kind != kPointer || b.scalar.kind == kPointer) return fail(e, "a subscript of this");
    Val v = {};
    v.text = pointer_add(e, a, b, false);
    v.type = typed.type;
    v.scalar = scalar_of(s, typed.type);
    v.is_lvalue = true;
    return v;
}

}  // namespace
Val throw_expr(Emit* e, u32 node);  // (below, with the special members it makes)
void try_statement(Emit* e, u32 node);
void seh_try_statement(Emit* e, u32 node);
namespace {

Val expr(Emit* e, u32 node) {
    if (e->why != nullptr) return Val{};
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.tok != 0) e->at_tok = n.tok;
    switch (n.kind) {
        case NodeKind::Paren: return n.first != 0 ? expr(e, n.first) : fail(e, "empty parentheses");
        case NodeKind::Extension:
            // "__extension__ x" is x.
            if (n.first == 0 || kw_at(s, n.tok) != Kw::extension) return fail(e, "the real or imaginary part of a number");
            return expr(e, n.first);
        case NodeKind::Number: {
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "a literal with no type");
            if (scalar_of(s, typed.type).kind == kFloat) return float_literal(e, n.tok, typed.type);
            return constant_expr(e, node, typed.type);
        }
        case NodeKind::SizeofPack: {
            Expr counted = body_expr(&e->typer, node);
            if (counted.type == 0) return fail(e, "a constant with no type");
            // ("sizeof...(Values)" of a lambda's own parameter pack: how many this call has.)
            for (u32 tok = n.tok; e->pack_param != 0 && tok < n.tok + 6 && tok < p->toks.count; ++tok) {
                if (tok_at(s, tok).kind != Tok::Identifier) continue;
                u32 named = p->tok_ref.data[tok];
                if (named == e->pack_param) return constant(e, counted.type, e->pack_count);
                // (Or of its own template parameter pack that pack's type expands, "sizeof...(TArgs)"
                // of "TArgs&&... Args".)
                if (named != 0 && p->decls.data[named].kind == DeclKind::TemplateTypeParam && (p->decls.data[named].flags & kDeclPack)) {
                    const DeclSyntax* sx = syntax_or_null(s, e->pack_param);
                    for (u32 k = sx != nullptr ? sx->spec_first : 0; sx != nullptr && k < sx->decl_end; ++k) {
                        if (p->tok_ref.data[k] == named) return constant(e, counted.type, e->pack_count);
                    }
                }
            }
            return constant_expr(e, node, counted.type);
        }
        case NodeKind::Sizeof: {
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "a constant with no type");
            Value value = {};
            Why why = Why::None;
            if (e->typer.lambda_count != 0 && n.first != 0 && p->nodes.data[n.first].kind != NodeKind::Type) {
                // (In a lambda, of an expression: its type as it is typed there, which the
                // evaluator, outside the lambda, may not have: "sizeof(__FUNCTION__)".)
                Expr inside = body_expr(&e->typer, n.first);
                u64 bytes = 0;
                u32 bytes_align = 0;
                if (inside.type != 0 && sema_size_align(s, inside.type, &bytes, &bytes_align, &why)) return constant(e, typed.type, bytes);
            }
            {
                // (In a lambda with "auto" parameters or template parameters of its own, a type
                // that names them is read with this call's types: "sizeof(V)".)
                u32 pushed = (e->typer.auto_count != 0 || e->typer.own_value_count != 0) && e->typer.pack_at == 0 ? bind_auto_subs(&e->typer) : 0;
                bool evaluated = eval_node(s, node, e->typer.env, &value, &why);
                s->pack_subs.truncate(s->pack_subs.count - pushed);
                if (evaluated) return constant(e, typed.type, value.bits);
            }
            // Of an expression the evaluator does not follow (a string literal): its type's size.
            Expr operand = n.first != 0 && p->nodes.data[n.first].kind != NodeKind::Type ? body_expr(&e->typer, n.first) : Expr{};
            u64 size = 0;
            u32 align = 0;
            if (operand.type == 0 || !sema_size_align(s, operand.type, &size, &align, &why)) return fail(e, "a sizeof with no value here");
            return constant(e, typed.type, size);
        }
        case NodeKind::Char:
        case NodeKind::Bool:
        case NodeKind::Alignof:
        case NodeKind::TypeTrait:
        case NodeKind::Noexcept: {
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "a constant with no type");
            return constant_expr(e, node, typed.type);
        }
        case NodeKind::Nullptr: {
            Val v = {};
            v.text = str_lit("null");
            v.type = type_builtin(s, Builtin::NullPtr);
            v.scalar = Scalar{kPointer, 64, false};
            return v;
        }
        case NodeKind::Name: return name_expr(e, node);
        case NodeKind::Unary: return unary_expr(e, node);
        case NodeKind::Postfix: {
            if (body_expr(&e->typer, node).type == 0) return fail(e, "an operator with no type");
            if (is_overloaded(e, node)) return operator_call(e, node);
            Val old = {};
            increment(e, n.first, tok_at(s, n.tok).kind == Tok::PlusPlus, &old);
            return old;
        }
        case NodeKind::Binary: return binary_expr(e, node);
        case NodeKind::Assign: return assign_expr(e, node);
        case NodeKind::Conditional: return conditional_expr(e, node);
        case NodeKind::Fold: return fold_expr(e, node);
        case NodeKind::Comma: {
            if (is_overloaded(e, node)) return operator_call(e, node);
            u32 operands[2] = {n.first, n.last};
            bool objects = false;
            for (u32 operand : operands) {
                Expr typed = body_expr(&e->typer, operand);
                TypeKind kind = typed.type != 0 ? canonical_type(s, typed.type).kind : TypeKind::None;
                if (kind == TypeKind::None) return fail(e, "a comma with an operand that has no type");
                objects = objects || kind == TypeKind::Record || kind == TypeKind::Enum;
            }
            // (With an operand of class or enum type where the program declares an operator
            // comma, the built-in one only where semantic analysis found no function for it.)
            if (objects && declares_comma_operator(s) && !body_builtin_comma(&e->typer, node)) {
                return fail(e, "a comma with an operand of class or enum type");
            }
            expr(e, n.first);
            return expr(e, n.last);
        }
        case NodeKind::Call: return call_expr(e, node);
        case NodeKind::CStyleCast:
        case NodeKind::NamedCast: return cast_expr(e, node);
        case NodeKind::Subscript: return subscript_expr(e, node);
        case NodeKind::String: return string_literal(e, node);
        case NodeKind::Typeid: return kw_at(s, n.tok) == Kw::typeid_ ? typeid_expr(e, node) : uuid_expr(e, node);
        case NodeKind::Member: return member_expr(e, node);
        case NodeKind::This: {
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "this with no type");
            Val v = {};
            v.text = this_pointer(e);
            v.type = typed.type;
            v.scalar = Scalar{kPointer, 64, false};
            return v;
        }
        case NodeKind::Construct: {
            // "T{...}" of a plain class: made in a temporary slot. Of a number, a cast.
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "a temporary with no type");
            Scalar scalar = scalar_of(s, typed.type);
            // ("R(Forward<A>(Args)...)" of a number or void: the pack's one element, or none.)
            PackUse one_pack = {};
            u32 first_operand = n.first != 0 ? p->nodes.data[n.first].next : 0;
            bool packed = scalar.kind != kNone && !is_reference(s, typed.type) && first_operand != 0 &&
                          p->nodes.data[first_operand].kind == NodeKind::Pack && p->nodes.data[first_operand].next == 0;
            if (packed && (!body_pack_use(&e->typer, first_operand, &one_pack) || one_pack.count > 1)) return fail(e, "a number made from a pack whose elements are not known");
            if (scalar.kind != kNone && scalar.kind != kVoid && !is_reference(s, typed.type)) {
                // "T()" and "T(x)" of a number or a pointer: zero, or x converted.
                u32 operand = n.first != 0 ? p->nodes.data[n.first].next : 0;
                if (packed) operand = one_pack.count == 0 ? 0 : p->nodes.data[first_operand].first;
                if (operand != 0 && !packed && p->nodes.data[operand].kind == NodeKind::InitList) {
                    const Node& list = p->nodes.data[operand];
                    if (scalar.kind == kVector && list.first != list.last && p->nodes.data[operand].next == 0) return vector_from_list(e, typed.type, operand);
                    if (list.first != list.last || p->nodes.data[operand].next != 0) return fail(e, "a number made from a list of several");
                    operand = list.first;
                } else if (operand != 0 && !packed && p->nodes.data[operand].next != 0) {
                    return fail(e, "a number made from several arguments");
                }
                if (operand == 0) {
                    Val zero = {};
                    zero.type = typed.type;
                    zero.scalar = scalar;
                    zero.text = zero_text(s, typed.type, scalar);
                    return zero;
                }
                // (Of an object, its conversion function, an explicit one too: "bool(x)".)
                u32 before = packed ? body_pack_begin(&e->typer, one_pack, 0) : 0;
                Val value = expr(e, operand);
                if (packed) body_pack_end(&e->typer, one_pack, before);
                if (e->why != nullptr) return Val{};
                if (value.is_lvalue && value.scalar.kind == kNone && canonical_type(s, value.type).kind == TypeKind::Record) {
                    value = through_conversion_to(e, value, typed.type);
                } else if (value.is_lvalue) {
                    value = load(e, value);
                }
                if (e->why != nullptr) return Val{};
                return convert(e, value, typed.type, true);
            }
            if (scalar.kind == kVoid) {
                // "void()", "R()" for an R that is void: nothing. ("void(x)": x, its value
                // discarded.)
                u32 operand = first_operand;
                if (packed) operand = one_pack.count == 0 ? 0 : p->nodes.data[first_operand].first;
                if (operand != 0 && !packed && (p->nodes.data[operand].next != 0 || p->nodes.data[operand].kind == NodeKind::InitList ||
                                                p->nodes.data[operand].kind == NodeKind::Pack)) {
                    return fail(e, "a void made from arguments of this form");
                }
                if (operand != 0) {
                    u32 before = packed ? body_pack_begin(&e->typer, one_pack, 0) : 0;
                    expr(e, operand);
                    if (packed) body_pack_end(&e->typer, one_pack, before);
                    if (e->why != nullptr) return Val{};
                }
                Val none = {};
                none.type = typed.type;
                none.scalar = scalar;
                return none;
            }
            const RecordLayout* layout = plain_layout(s, typed.type);
            if (layout == nullptr) return fail(e, "a temporary object of a class that is not plain");
            Val v = {};
            v.text = temp_slot(e, layout->size, layout->align);
            v.type = typed.type;
            v.is_lvalue = true;
            push_temp(e, v.text, typed.type & ~kQualMask);
            {
                // "T(a, b)" and "T{a, b}": the type, then the arguments or the list.
                u32 after = n.first != 0 ? p->nodes.data[n.first].next : 0;
                // ("T({a, b})" is not "T{a, b}": the list is the one argument of a constructor.)
                bool list = after != 0 && p->nodes.data[after].kind == NodeKind::InitList && p->nodes.data[after].next == 0 && p->toks.data[n.tok].kind != Tok::LParen;
                if (list) {
                    construct_into(e, typed.type & ~kQualMask, after, true, v.text);
                } else {
                    construct_into(e, typed.type & ~kQualMask, node, false, v.text);
                }
            }
            return v;
        }
        case NodeKind::CompoundLiteral: {
            // "(T){a, b}", which the vector headers are written with: a vector with those
            // elements and zeros after them, a number, or a plain class in a temporary slot.
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "a compound literal with no type");
            u32 list = n.first != 0 ? p->nodes.data[n.first].next : 0;
            if (list == 0 || p->nodes.data[list].kind != NodeKind::InitList) return fail(e, "a compound literal of this form");
            Scalar scalar = scalar_of(s, typed.type);
            if (scalar.kind == kVector) return vector_from_list(e, typed.type, list);
            if (scalar.kind != kNone && scalar.kind != kVoid && !is_reference(s, typed.type)) {
                const Node& items = p->nodes.data[list];
                if (items.first == 0 || items.first != items.last) return fail(e, "a number made from a list of several");
                Val value = rvalue(e, items.first);
                if (e->why != nullptr) return Val{};
                return convert(e, value, typed.type & ~kQualMask, true);
            }
            const RecordLayout* layout = plain_layout(s, typed.type);
            if (layout == nullptr) return fail(e, "a temporary object of a class that is not plain");
            Val v = {};
            v.text = temp_slot(e, layout->size, layout->align);
            v.type = typed.type;
            v.is_lvalue = true;
            push_temp(e, v.text, typed.type & ~kQualMask);
            construct_into(e, typed.type & ~kQualMask, list, true, v.text);
            return v;
        }
        case NodeKind::Lambda: return lambda_expr(e, node);
        case NodeKind::New: return new_expr(e, node);
        case NodeKind::Delete: return delete_expr(e, node);
        case NodeKind::InitList: return fail(e, "a list of initializers");
        case NodeKind::Throw: return throw_expr(e, node);
        case NodeKind::Pack: {
            // "pattern..." where one value is wanted: the one element, if the packs have one.
            PackUse use = {};
            if (!body_pack_use(&e->typer, node, &use) || use.count != 1) return fail(e, "a pack where one value is wanted");
            u32 before = body_pack_begin(&e->typer, use, 0);
            Val only = expr(e, n.first);
            body_pack_end(&e->typer, use, before);
            return only;
        }
        case NodeKind::Builtin: {
            if (kw_at(s, n.tok) == Kw::builtin_offsetof && n.first != 0 && n.first == n.last) {
                // "offsetof(T, m)": how far into a T its member m is, which is where m would
                // be in a T at address 0.
                const Node& tn = s->p->nodes.data[n.first];
                QualType cls = read_type_id(s, tn.tok, tn.extra, e->typer.env);
                const Type cc = cls != 0 && !is_unresolved(s, cls) ? canonical_type(s, cls) : Type{};
                const PpToken& name = tok_at(s, tn.extra + 1);
                u32 member = 0;
                u32 member_inst = 0;
                Why why = Why::None;
                if (cc.kind != TypeKind::Record || !tok_is(s, tn.extra, Tok::Comma) || name.kind != Tok::Identifier || !tok_is(s, tn.extra + 2, Tok::RParen) ||
                    lookup_in_class(s, cc.a, cc.d, name.ident, &member, &member_inst, &why, 0) != Found::Yes ||
                    s->p->decls.data[member].kind != DeclKind::Field) {
                    return fail(e, "an offsetof of this form");
                }
                QualType member_type = decl_type(s, member, member_inst);
                if (member_type == 0 || is_unresolved(s, member_type)) return fail(e, "an offsetof of this form");
                Val at = field_of(e, str_lit("null"), cls & ~kQualMask, member, member_type, 0);
                if (e->why != nullptr) return Val{};
                ensure_block(e);
                Val offset = {};
                offset.text = temp_name(e);
                offset.type = type_builtin(s, Builtin::ULongLong);
                offset.scalar = Scalar{kInt, 64, false};
                putf(e->out, "  %.*s = ptrtoint ptr %.*s to i64\n", S(offset.text), S(at.text));
                return offset;
            }
            if (kw_at(s, n.tok) == Kw::builtin_va_arg && n.first != 0) {
                // "__builtin_va_arg(ap, T)": ap points at the next argument's 8 bytes and moves
                // past them. An argument of more than 8 bytes, or of a size that is not a power
                // of two, is there as the address of a copy.
                Expr typed = body_expr(&e->typer, node);
                if (typed.type == 0) return fail(e, "a va_arg with no type");
                Val list = with_address(e, expr(e, n.first));
                if (e->why != nullptr) return Val{};
                if (!list.is_lvalue || list.scalar.kind != kPointer) return fail(e, "a va_arg of something that is not a list");
                u64 size = 0;
                u32 align = 1;
                Why why = Why::None;
                if (!sema_size_align(s, typed.type, &size, &align, &why)) return fail(e, "a va_arg of a type with no size");
                ensure_block(e);
                Str slot = temp_name(e);
                Str next = temp_name(e);
                putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(slot), S(list.text));
                putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 8\n", S(next), S(slot));
                putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(next), S(list.text));
                Str at = slot;
                if (size > 8 || (size & (size - 1)) != 0) {
                    at = temp_name(e);
                    putf(e->out, "  %.*s = load ptr, ptr %.*s, align 8\n", S(at), S(slot));
                }
                Val arg = {};
                arg.type = canonical(s, typed.type) & ~kQualMask;
                arg.scalar = scalar_of(s, typed.type);
                arg.is_lvalue = true;
                arg.text = at;
                if (arg.scalar.kind == kNone) return arg;  // (an object: where it is)
                if (arg.scalar.kind == kVoid) return fail(e, "a va_arg of this type");
                return load(e, arg);
            }
            if (kw_at(s, n.tok) != Kw::builtin_bit_cast || n.first == 0 || s->p->nodes.data[n.first].next == 0) return fail(e, "an expression not generated yet");
            // "__builtin_bit_cast(T, x)": x's bytes, read as a T. Both are as many bytes.
            Expr typed = body_expr(&e->typer, node);
            if (typed.type == 0) return fail(e, "a bit cast with no type");
            Val from = expr(e, s->p->nodes.data[n.first].next);
            if (e->why != nullptr) return Val{};
            Scalar to = scalar_of(s, typed.type);
            u64 size_to = 0;
            u64 size_from = 0;
            u32 align = 0;
            Why why = Why::None;
            u32 align_to = 1;
            if (to.kind == kVoid || !sema_size_align(s, typed.type, &size_to, &align_to, &why) || !sema_size_align(s, from.type, &size_from, &align, &why) ||
                size_to != size_from || from.bit_width != 0) {
                return fail(e, "a bit cast between these types");
            }
            if (to.kind == kNone) {
                // To an object of a class (a trivially copyable one, "BitCast<VFloat>(Bits)"):
                // a temporary of it, given x's bytes.
                if (canonical_type(s, typed.type).kind != TypeKind::Record) return fail(e, "a bit cast between these types");
                Str source = from.text;
                if (!from.is_lvalue) {
                    if (from.scalar.kind == kNone || from.scalar.kind == kVoid) return fail(e, "a bit cast of a temporary object");
                    source = temp_slot(e, static_cast<u32>(size_from), align);
                    store(e, from, source);
                }
                Val made = {};
                made.type = canonical(s, typed.type) & ~kQualMask;
                made.is_lvalue = true;
                made.text = temp_slot(e, static_cast<u32>(size_to), align_to);
                ensure_block(e);
                e->m->uses_memcpy = true;
                putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align 1 %.*s, i64 %llu, i1 false)\n", align_to, S(made.text), S(source),
                     static_cast<unsigned long long>(size_to));
                return made;
            }
            Val bytes = {};
            bytes.type = typed.type;
            bytes.scalar = to;
            bytes.is_lvalue = true;
            if (from.is_lvalue) {
                bytes.text = from.text;
            } else {
                if (from.scalar.kind == kNone || from.scalar.kind == kVoid) return fail(e, "a bit cast of a temporary object");
                bytes.text = temp_slot(e, static_cast<u32>(size_from), align);
                store(e, from, bytes.text);
            }
            return load(e, bytes);
        }
        default: return fail(e, "an expression not generated yet");
    }
}

// ---- statements ------------------------------------------------------------------------------

void statement(Emit* e, u32 node);
void switch_statement(Emit* e, const Node& n);
bool decided_branch(Emit* e, u32 node, u32* taken, u32* init);

// ---- debug information ----------------------------------------------------------------------
//
// With IrOptions' default the module carries CodeView debug information, as clang-cl's /Z7
// has it: each function a DISubprogram, and each instruction the line it comes from. While a
// function is generated, its text holds a line ";dbgfn <index>" before its definition and
// "  ;loc <line>" lines where the line changes; debug_finish turns those into the metadata.

// The operator a name of kNameOperatorTok stands for, as written after "operator".
static const char* operator_spelling(Tok tok) {
    switch (tok) {
        case Tok::Plus: return "+";
        case Tok::Minus: return "-";
        case Tok::Star: return "*";
        case Tok::Slash: return "/";
        case Tok::Percent: return "%";
        case Tok::Caret: return "^";
        case Tok::Amp: return "&";
        case Tok::Pipe: return "|";
        case Tok::Tilde: return "~";
        case Tok::Exclaim: return "!";
        case Tok::Equal: return "=";
        case Tok::Less: return "<";
        case Tok::Greater: return ">";
        case Tok::PlusEqual: return "+=";
        case Tok::MinusEqual: return "-=";
        case Tok::StarEqual: return "*=";
        case Tok::SlashEqual: return "/=";
        case Tok::PercentEqual: return "%=";
        case Tok::CaretEqual: return "^=";
        case Tok::AmpEqual: return "&=";
        case Tok::PipeEqual: return "|=";
        case Tok::LessLess: return "<<";
        case Tok::GreaterGreater: return ">>";
        case Tok::LessLessEqual: return "<<=";
        case Tok::GreaterGreaterEqual: return ">>=";
        case Tok::EqualEqual: return "==";
        case Tok::ExclaimEqual: return "!=";
        case Tok::LessEqual: return "<=";
        case Tok::GreaterEqual: return ">=";
        case Tok::Spaceship: return "<=>";
        case Tok::AmpAmp: return "&&";
        case Tok::PipePipe: return "||";
        case Tok::PlusPlus: return "++";
        case Tok::MinusMinus: return "--";
        case Tok::Comma: return ",";
        case Tok::ArrowStar: return "->*";
        case Tok::Arrow: return "->";
        case Tok::LSquare: return "[]";
        default: return nullptr;
    }
}

static void put_own_name(Sema* s, u32 fn, Arena* arena);

// Whether `decl` is declared "[[gnu::nodebug]]" or "__attribute__((nodebug))": it has no debug
// information, and its code is its callers' lines.
static bool has_nodebug(Sema* s, u32 decl) {
    const DeclSyntax* sx = decl != 0 ? syntax_or_null(s, decl) : nullptr;
    if (sx == nullptr) return false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        const PpToken& word = tok_at(s, tok);
        if (word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), str_lit("nodebug"))) return true;
    }
    return false;
}

// Function `fn`'s name with the namespaces and classes around it, "N::C::f", on `arena`.
static Str debug_name(Sema* s, u32 fn, Arena* arena) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    u32 owner = p->scopes.data[d.scope].kind == ScopeKind::Class ? p->scopes.data[d.scope].owner : 0;
    u32 chain[32] = {};
    u32 count = 0;
    for (u32 sc = d.scope; sc != 0 && p->scopes.data[sc].parent != 0 && count < 32; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind != ScopeKind::Namespace && scope.kind != ScopeKind::Class) continue;
        if (scope.owner != 0) chain[count++] = scope.owner;
    }
    u64 start = arena_pos(arena);
    for (u32 i = count; i-- > 0;) {
        u32 name = p->decls.data[chain[i]].name;
        if (name == kNameAnonNamespace) {
            put(arena, str_lit("`anonymous namespace'::"));
        } else if (name != 0 && name < kNameSpecial) {
            put(arena, ident_text(s, name));
            put(arena, str_lit("::"));
        }
    }
    (void)owner;
    put_own_name(s, fn, arena);
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena_pos(arena) - start};
}

// Function `fn`'s own name: "f", "C", "~C", "operator+".
static void put_own_name(Sema* s, u32 fn, Arena* arena) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    u32 owner = p->scopes.data[d.scope].kind == ScopeKind::Class ? p->scopes.data[d.scope].owner : 0;
    if (d.name != 0 && d.name < kNameSpecial) {
        put(arena, ident_text(s, d.name));
    } else if ((d.name == kNameConstructor || d.name == kNameDestructor) && owner != 0 && p->decls.data[owner].name != 0 && p->decls.data[owner].name < kNameSpecial) {
        if (d.name == kNameDestructor) put(arena, str_lit("~"));
        put(arena, ident_text(s, p->decls.data[owner].name));
    } else if (d.name == kNameOperatorCall) {
        put(arena, str_lit("operator()"));
    } else if (d.name == kNameOperatorNew || d.name == kNameOperatorNewArray) {
        put(arena, d.name == kNameOperatorNew ? str_lit("operator new") : str_lit("operator new[]"));
    } else if (d.name == kNameOperatorDelete || d.name == kNameOperatorDeleteArray) {
        put(arena, d.name == kNameOperatorDelete ? str_lit("operator delete") : str_lit("operator delete[]"));
    } else if (d.name >= kNameOperatorTok && d.name < kNameOperatorTok + static_cast<u32>(Tok::Count) && operator_spelling(static_cast<Tok>(d.name - kNameOperatorTok)) != nullptr) {
        put(arena, str_lit("operator"));
        put(arena, str_from_cstr(operator_spelling(static_cast<Tok>(d.name - kNameOperatorTok))));
    } else {
        put(arena, str_lit("operator"));
    }
}

static u32 debug_file_index(Module* m, Str file) {
    for (u32 i = 0; i < m->debug_files.count; ++i) {
        if (str_eq(m->debug_files.data[i], file)) return i;
    }
    m->debug_files.push(file);
    return m->debug_files.count - 1;
}

// Before a function's definition: its debug information, from the token it is declared at.
static void debug_begin(Emit* e, u32 tok, Str name, Str linkage, u32 decl = 0, u32 inst = 0) {
    Module* m = e->m;
    if (!m->debug || tok == 0 || name.len == 0) return;
    Str file = {};
    u32 line = 0;
    parse_token_place(e->s->p, tok, &file, &line);
    if (line == 0) return;
    DebugFn f = {};
    f.file = debug_file_index(m, file);
    f.line = line;
    f.name = name;
    f.linkage = linkage;
    f.decl = decl;
    f.inst = inst;
    m->debug_fns.push(f);
    e->debug_fn = m->debug_fns.count;
    e->debug_file = file;
    e->debug_line = line;
    putf(e->out, ";dbgfn %u\n", m->debug_fns.count - 1);
}

// What is generated next comes from the token `tok`: its line, if it is in the function's file
// (a token of a macro's body is where the macro was used: the line before stays).
static void debug_at(Emit* e, u32 tok) {
    if (e->debug_fn == 0 || tok == 0 || e->why != nullptr) return;
    Str file = {};
    u32 line = 0;
    parse_token_place(e->s->p, tok, &file, &line);
    if (line == 0 || line == e->debug_line || !str_eq(file, e->debug_file)) return;
    e->debug_line = line;
    putf(e->out, "  ;loc %u\n", line);
}

// After the slot of a parameter or local variable `decl` (0 for "this"): its debug information.
static void debug_var(Emit* e, u32 decl, QualType type, u32 arg, bool deref) {
    if (e->debug_fn == 0 || e->why != nullptr || type == 0 || is_unresolved(e->s, type)) return;
    const Parser* p = e->s->p;
    if (decl != 0 && (decl >= p->decls.count || p->decls.data[decl].name == 0 || p->decls.data[decl].name >= kNameSpecial)) return;
    DebugVar v = {};
    v.decl = decl;
    v.type = type;
    v.arg = arg;
    v.deref = deref;
    if (decl != 0) {
        Str file = {};
        u32 line = 0;
        parse_token_place(e->s->p, p->decls.data[decl].tok, &file, &line);
        if (str_eq(file, e->debug_file)) v.line = line;
    }
    e->m->debug_vars.push(v);
    putf(e->out, "  ;var %u\n", e->m->debug_vars.count - 1);
}

// "!<id>": a metadata node's number. (The descriptions are mostly these: written without a
// format string's cost.)
static void put_node(Arena* out, u32 id) {
    char digits[12];
    u32 n = 0;
    do {
        digits[n++] = static_cast<char>('0' + id % 10);
        id /= 10;
    } while (id != 0);
    char* at = static_cast<char*>(arena_push(out, n + 1, 1));
    at[0] = '!';
    for (u32 i = 0; i < n; ++i) at[1 + i] = digits[n - 1 - i];
}

// A string in metadata: backslashes and quotes escaped.
static void put_metadata_string(Arena* out, Str text) {
    for (u64 i = 0; i < text.len; ++i) {
        char c = text.data[i];
        if (c == '\\' || c == '"' || static_cast<u8>(c) < 0x20 || static_cast<u8>(c) >= 0x7F) {
            putf(out, "\\%02X", static_cast<u8>(c));
        } else {
            *static_cast<char*>(arena_push(out, 1, 1)) = c;
        }
    }
}

// The descriptions of types, scopes and files written once the module is done (debug_finish):
// each a metadata node, numbered as it is first needed. A class is described in full
// wherever it is named, as clang-cl's -fstandalone-debug has it: its members, bases and the
// declarations of its functions.
struct DebugTypes {
    Module* m;
    Sema* s;
    Arena* out;
    u32 next;
    HashMap<u64, u32> types;   // a QualType to its node
    HashMap<u64, u32> scopes;  // a namespace's or class's declaration | instance << 32 to its node
    HashMap<u64, u32> functions;  // a function type and the class whose member it is (<< 32) to its node
    HashMap<u64, u32> this_types; // a class to the type of "this" in its member functions
    HashMap<u64, u32> files;   // a file's index in Module::debug_files + 1 to its node
    Array<u32> file_list;      //   and the same as pairs (index, node), for writing them
    u32 vtable_pointer;        // "__vtbl_ptr_type"
    u32 depth;
    Array<u32> pending;        // the classes and enums named and not yet described: (QualType, node) pairs
    Array<u32> retained;       // classes described that nothing here may name (the compile unit's retainedTypes)
};
UC_ASSERT_PLAIN_DATA(DebugTypes);

static u32 debug_type(DebugTypes* t, QualType q);

static u32 debug_file_id(DebugTypes* t, Str file) {
    u32 index = debug_file_index(t->m, file);
    u32* id = t->files.find_or_add(u64{index} + 1, 0);
    if (*id == 0) {
        *id = t->next++;
        t->file_list.push(index);
        t->file_list.push(*id);
    }
    return *id;
}

// The file and line of the token `tok`: the file's node, or 0.
static u32 debug_place(DebugTypes* t, u32 tok, u32* line) {
    *line = 0;
    if (tok == 0) return 0;
    Str file = {};
    parse_token_place(t->s->p, tok, &file, line);
    return *line != 0 ? debug_file_id(t, file) : 0;
}

// A name in metadata: name: "..." with the text escaped.
static void put_debug_name(Arena* out, const char* field, Str name) {
    putf(out, "%s: \"", field);
    put_metadata_string(out, name);
    put(out, str_lit("\""));
}

// The class's own name as CodeView shows it, its template's arguments with it: "TArray<int,FDefaultAllocator>".
static Str debug_class_name(DebugTypes* t, QualType record, Arena* arena) {
    char text[2048] = {};
    u32 len = sema_print_type_to(t->s, canonical(t->s, record) & ~kQualMask, text, sizeof(text));
    if (len == 0 || len >= sizeof(text)) return Str{};
    Str printed = Str{text, len};
    const Str keys[4] = {str_lit("class "), str_lit("struct "), str_lit("union "), str_lit("enum ")};
    for (const Str& key : keys) {
        if (printed.len > key.len && std::memcmp(printed.data, key.data, key.len) == 0) {
            printed = Str{printed.data + key.len, printed.len - key.len};
            break;
        }
    }
    // (The last name at the top level, after the namespaces and classes around it.)
    u64 own = 0;
    u32 depth = 0;
    for (u64 i = 0; i + 1 < printed.len; ++i) {
        char c = printed.data[i];
        if (c == '<') ++depth;
        if (c == '>' && depth != 0) --depth;
        if (depth == 0 && c == ':' && printed.data[i + 1] == ':') own = i + 2;
    }
    Str name = Str{printed.data + own, printed.len - own};
    u64 at = arena_pos(arena);
    put(arena, name);
    return Str{reinterpret_cast<const char*>(arena->base) + at, name.len};
}

// The type of class `owner` (the declaration whose scope its members are in) in instance
// `inst`. (A class template's instance is named by the template's class, not by the pattern
// the instance was made from, as its type is everywhere else.)
static QualType debug_class_type(Sema* s, u32 owner, u32 inst) {
    const Parser* p = s->p;
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate && in.pattern == owner) owner = p->decls.data[in.tmpl].target;
    }
    return type_record(s, tag_key(s, owner), inst);
}

// The node of the scope `sc` (a parser scope) as its things are in instance `inst`: the
// namespace or class, or 0 for the global namespace.
static u32 debug_scope(DebugTypes* t, u32 sc, u32 inst) {
    const Parser* p = t->s->p;
    if (sc == 0 || p->scopes.data[sc].parent == 0) return 0;
    const Scope& scope = p->scopes.data[sc];
    if (scope.owner == 0) return 0;
    if (scope.kind == ScopeKind::Class) {
        u32 owner = scope.owner;
        QualType cls = debug_class_type(t->s, owner, inst);
        return debug_type(t, cls);
    }
    if (scope.kind != ScopeKind::Namespace) return debug_scope(t, scope.parent, inst);
    u64 key = u64{scope.owner};
    if (const u32* known = t->scopes.find(key)) return *known;
    u32 parent = debug_scope(t, scope.parent, 0);
    u32 id = t->next++;
    t->scopes.put(key, id);
    const Decl& d = p->decls.data[scope.owner];
    putf(t->out, "!%u = !DINamespace(", id);
    if (d.name != 0 && d.name < kNameSpecial) {
        put_debug_name(t->out, "name", ident_text(t->s, d.name));
        put(t->out, str_lit(", "));
    }
    if (parent != 0) {
        putf(t->out, "scope: !%u)\n", parent);
    } else {
        put(t->out, str_lit("scope: null)\n"));
    }
    return id;
}

static const char* debug_access(u8 reserved) {
    u8 access = reserved & kDeclAccessMask;
    return access == kDeclPrivate ? "DIFlagPrivate" : access == kDeclProtected ? "DIFlagProtected" : "DIFlagPublic";
}

// A function type: its result, "this" for a member function (`self` the class), its parameters.
static u32 debug_function_type(DebugTypes* t, QualType function, QualType self) {
    Sema* s = t->s;
    const Type ft = function != 0 && !is_unresolved(s, function) ? canonical_type(s, function) : Type{};
    if (ft.kind != TypeKind::Function) return 3;  // void()
    // (One node for each function type, and each class's members of it.)
    u64 key = (u64{self != 0 ? canonical(s, self) & ~kQualMask : 0u} << 32) | canonical(s, function);
    if (const u32* known = t->functions.find(key)) return *known;
    u32* ids = push_array_zero<u32>(t->m->scratch, ft.c + 2);
    Scalar result = scalar_of(s, ft.a);
    ids[0] = result.kind == kVoid ? 0 : debug_type(t, ft.a);
    u32 count = 1;
    u32 this_id = 0;
    if (self != 0) {
        QualType self_key = canonical(s, self) & ~kQualMask;
        if (const u32* known = t->this_types.find(self_key)) {
            this_id = *known;
        } else {
            u32 cls = debug_type(t, self);
            this_id = t->next++;
            putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !%u, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)\n", this_id, cls);
            t->this_types.put(self_key, this_id);
        }
        ids[count++] = this_id;
    }
    for (u32 i = 0; i < ft.c; ++i) ids[count++] = debug_type(t, s->type_lists.data[ft.b + i]);
    u32 id = t->next++;
    put_node(t->out, id);
    put(t->out, str_lit(" = !DISubroutineType(types: !{"));
    for (u32 i = 0; i < count; ++i) {
        if (i != 0) put(t->out, str_lit(", "));
        if (ids[i] == 0) {
            put(t->out, str_lit("null"));
        } else {
            put_node(t->out, ids[i]);
        }
    }
    put(t->out, str_lit("})\n"));
    t->functions.put(key, id);
    return id;
}

// The basic type `b`: its name as CodeView knows it, size and encoding.
static u32 debug_basic(DebugTypes* t, Builtin b) {
    const char* name = nullptr;
    u32 bits = 0;
    const char* encoding = "DW_ATE_signed";
    switch (b) {
        case Builtin::Bool: name = "bool"; bits = 8; encoding = "DW_ATE_boolean"; break;
        case Builtin::Char: name = "char"; bits = 8; encoding = "DW_ATE_signed_char"; break;
        case Builtin::SChar: name = "signed char"; bits = 8; encoding = "DW_ATE_signed_char"; break;
        case Builtin::UChar: name = "unsigned char"; bits = 8; encoding = "DW_ATE_unsigned_char"; break;
        case Builtin::WChar: name = "wchar_t"; bits = 16; encoding = "DW_ATE_unsigned"; break;
        case Builtin::Char8: name = "char8_t"; bits = 8; encoding = "DW_ATE_UTF"; break;
        case Builtin::Char16: name = "char16_t"; bits = 16; encoding = "DW_ATE_UTF"; break;
        case Builtin::Char32: name = "char32_t"; bits = 32; encoding = "DW_ATE_UTF"; break;
        case Builtin::Short: name = "short"; bits = 16; break;
        case Builtin::UShort: name = "unsigned short"; bits = 16; encoding = "DW_ATE_unsigned"; break;
        case Builtin::Int: name = "int"; bits = 32; break;
        case Builtin::UInt: name = "unsigned int"; bits = 32; encoding = "DW_ATE_unsigned"; break;
        case Builtin::Long: name = "long"; bits = 32; break;
        case Builtin::ULong: name = "unsigned long"; bits = 32; encoding = "DW_ATE_unsigned"; break;
        case Builtin::LongLong: name = "long long"; bits = 64; break;
        case Builtin::ULongLong: name = "unsigned long long"; bits = 64; encoding = "DW_ATE_unsigned"; break;
        case Builtin::Int128: name = "__int128"; bits = 128; break;
        case Builtin::UInt128: name = "unsigned __int128"; bits = 128; encoding = "DW_ATE_unsigned"; break;
        case Builtin::Float16: name = "_Float16"; bits = 16; encoding = "DW_ATE_float"; break;
        case Builtin::Float: name = "float"; bits = 32; encoding = "DW_ATE_float"; break;
        case Builtin::Double: name = "double"; bits = 64; encoding = "DW_ATE_float"; break;
        case Builtin::LongDouble: name = "long double"; bits = 64; encoding = "DW_ATE_float"; break;
        case Builtin::NullPtr: {
            u32 id = t->next++;
            putf(t->out, "!%u = !DIBasicType(tag: DW_TAG_unspecified_type, name: \"decltype(nullptr)\")\n", id);
            return id;
        }
        default: return 0;
    }
    u32 id = t->next++;
    putf(t->out, "!%u = !DIBasicType(name: \"%s\", size: %u, encoding: %s)\n", id, name, bits, encoding);
    return id;
}

// The class's key: struct, class or union, by the word that declares it.
static const char* debug_tag(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (p->decls.data[decl].flags & kDeclUnion) return "DW_TAG_union_type";
    u32 name_tok = p->decls.data[decl].tok;
    for (u32 tok = name_tok; tok > 0 && name_tok - tok < 64;) {
        --tok;
        Kw k = kw_at(s, tok);
        if (k == Kw::class_) return "DW_TAG_class_type";
        if (k == Kw::struct_) return "DW_TAG_structure_type";
        if (k == Kw::union_) return "DW_TAG_union_type";
    }
    return "DW_TAG_structure_type";
}

// A record: in full where it is laid out, else declared.
// Whether class `decl` (no instance's) is defined in the precompiled prefix, whose object
// describes it for the debugger (IrOptions::prefix_decls): a module made from that prefix does
// not.
static bool in_prefix_object(Module* m, u32 decl) {
    if (m->pch_object || m->prefix_decls == 0) return false;
    u32 def = tag_definition(m->s, decl);
    return def != 0 && def < m->prefix_decls;
}

static void debug_record(DebugTypes* t, QualType record, u32 id) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Type rc = canonical_type(s, record);
    Arena* scratch = t->m->scratch;
    Str name = debug_class_name(t, record, scratch);
    // Its unique name, as the Microsoft ABI names the type: ".?AUS@N@@".
    u64 unique_at = arena_pos(scratch);
    const char* tag = debug_tag(s, rc.a);
    put(scratch, str_lit(".?A"));
    put(scratch, str_lit(tag[7] == 'c' ? "V" : tag[7] == 'u' ? "T" : "U"));
    // (A class declared in a function has none: its name is the function's, which may name it
    // in turn, "auto f() { struct S {}; return S(); }".)
    bool local = false;
    for (u32 up = rc.a; up != 0 && !local; up = p->decls.data[up].parent) local = (p->decls.data[up].flags & kDeclLocal) != 0;
    bool unique = !local && sema_mangle_class(s, canonical(s, record) & ~kQualMask, scratch);
    Str identifier = unique ? Str{reinterpret_cast<const char*>(scratch->base) + unique_at, arena_pos(scratch) - unique_at} : Str{};
    u32 scope = debug_scope(t, p->decls.data[rc.a].scope, rc.d != 0 ? s->insts.data[rc.d].parent : 0);
    u32 line = 0;
    u32 file = debug_place(t, p->decls.data[rc.a].tok, &line);
    // In full where the program has the class complete: one that is no template's, or an
    // instance that was made (a class of an instance, where that instance was); else declared.
    bool complete = true;
    // (A precompiled prefix's object describes the instances its classes name in full, made or
    // not: the modules made from it do not reach them through those classes.)
    for (u32 inst = rc.d; inst != 0 && complete && !t->m->pch_object; inst = s->insts.data[inst].parent) complete = (s->insts.data[inst].flags & kInstChosen) != 0;
    // (A class the precompiled prefix defines is described in the prefix's object, and declared
    // here: the debugger finds it by its unique name.)
    if (complete && unique && rc.d == 0 && in_prefix_object(t->m, rc.a)) complete = false;
    Why why = Why::None;
    const RecordLayout* found = complete ? sema_type_layout(s, record, &why) : nullptr;
    Array<u32> elements = {};
    elements.init(scratch, 16);
    if (found != nullptr) {
        ++t->depth;
        const RecordLayout layout = *found;
        // Bases, then the pointer to the table of virtual functions, members and functions.
        for (u32 i = 0; i < layout.base_count; ++i) {
            const BasePlace base = s->bases.data[layout.first_base + i];
            Why base_why = Why::None;
            const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
            if (bl == nullptr) continue;
            u32 base_type = debug_type(t, layout_type(s, bl));
            u32 node = t->next++;
            bool is_virtual = i + layout.vbase_count >= layout.base_count;
            putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_inheritance, scope: !%u, baseType: !%u, offset: %llu, flags: DIFlagPublic%s)\n", node, id, base_type,
                 is_virtual ? 0ull : static_cast<unsigned long long>(base.offset) * 8, is_virtual ? " | DIFlagVirtual" : "");
            elements.push(node);
        }
        if ((layout.flags & kLayoutPolymorphic) && layout.primary_base.decl == 0) {
            if (t->vtable_pointer == 0) {
                u32 vtable_type = t->next++;
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_pointer_type, name: \"__vtbl_ptr_type\", baseType: null, size: 64)\n", vtable_type);
                t->vtable_pointer = t->next++;
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !%u, size: 64)\n", t->vtable_pointer, vtable_type);
            }
            u32 node = t->next++;
            putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_member, ", node);
            u64 vptr_at = arena_pos(scratch);
            put(scratch, str_lit("_vptr$"));
            put(scratch, name);
            put_debug_name(t->out, "name", Str{reinterpret_cast<const char*>(scratch->base) + vptr_at, arena_pos(scratch) - vptr_at});
            putf(t->out, ", scope: !%u, baseType: !%u, size: 64, flags: DIFlagArtificial)\n", id, t->vtable_pointer);
            elements.push(node);
        }
        for (u32 i = 0; i < layout.field_count; ++i) {
            u32 field = s->field_decls.data[layout.first_field + i];
            u64 bits = s->field_offsets.data[layout.first_field + i];
            const Decl& fd = p->decls.data[field];
            QualType field_type = fd.kind == DeclKind::Class ? type_record(s, tag_key(s, field), layout.inst) : decl_type(s, field, layout.inst);
            if (field_type == 0 || is_unresolved(s, field_type)) continue;
            u32 type_node = debug_type(t, field_type);
            u64 size = 0;
            u32 align = 0;
            Why size_why = Why::None;
            sema_size_align(s, field_type, &size, &align, &size_why);
            bool is_bit_field = false;
            u32 width = fd.kind == DeclKind::Field ? field_bit_width(s, field, layout.inst, &is_bit_field) : 0;
            u32 node = t->next++;
            putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_member, ", node);
            if (fd.kind == DeclKind::Field && fd.name != 0 && fd.name < kNameSpecial) {
                put_debug_name(t->out, "name", ident_text(s, fd.name));
                put(t->out, str_lit(", "));
            }
            putf(t->out, "scope: !%u, ", id);
            if (is_bit_field) {
                u64 unit = size * 8;
                u64 storage = unit != 0 ? bits / unit * unit : bits;
                putf(t->out, "baseType: !%u, size: %u, offset: %llu, flags: %s | DIFlagBitField, extraData: i64 %llu)\n", type_node, width,
                     static_cast<unsigned long long>(bits), debug_access(fd.reserved), static_cast<unsigned long long>(storage));
            } else {
                putf(t->out, "baseType: !%u, size: %llu, offset: %llu, flags: %s)\n", type_node, static_cast<unsigned long long>(size * 8), static_cast<unsigned long long>(bits),
                     debug_access(fd.reserved));
            }
            elements.push(node);
        }
        QualType self = canonical(s, record) & ~kQualMask;
        for (u32 child = p->decls.data[layout.decl].first_child; child != 0; child = p->decls.data[child].next) {
            const Decl& cd = p->decls.data[child];
            if (cd.kind == DeclKind::Var && !(cd.flags & kDeclTemplated) && cd.name != 0 && cd.name < kNameSpecial) {
                // A static member.
                QualType var_type = decl_type(s, child, layout.inst);
                if (var_type == 0 || is_unresolved(s, var_type)) continue;
                u32 type_node = debug_type(t, var_type);
                u32 node = t->next++;
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_member, ", node);
                put_debug_name(t->out, "name", ident_text(s, cd.name));
                putf(t->out, ", scope: !%u, baseType: !%u, flags: %s | DIFlagStaticMember)\n", id, type_node, debug_access(cd.reserved));
                elements.push(node);
                continue;
            }
            if (cd.kind != DeclKind::Function || (cd.flags & (kDeclTemplated | kDeclFriend))) continue;
            // A function's declaration. (Not one declared [[gnu::nodebug]], as Unreal's
            // UE_REWRITE functions are: clang leaves those out.)
            if (has_nodebug(s, child)) continue;
            QualType fn_type = decl_type(s, child, layout.inst);
            if (fn_type == 0 || is_unresolved(s, fn_type)) continue;
            const DeclSyntax* fx = syntax_or_null(s, child);
            bool is_static = fx != nullptr && (fx->extra & kSyntaxStatic) != 0;
            bool is_virtual = fx != nullptr && (fx->extra & (kSyntaxVirtual | kSyntaxOverride | kSyntaxFinal)) != 0;
            u32 type_node = debug_function_type(t, fn_type, is_static ? 0 : self);
            u64 name_at = arena_pos(scratch);
            put_own_name(s, child, scratch);
            Str fn_name = Str{reinterpret_cast<const char*>(scratch->base) + name_at, arena_pos(scratch) - name_at};
            // (No file or line: CodeView's record of a member function has neither.)
            u32 node = t->next++;
            put_node(t->out, node);
            put(t->out, str_lit(" = !DISubprogram("));
            put_debug_name(t->out, "name", fn_name);
            put(t->out, str_lit(", scope: "));
            put_node(t->out, id);
            put(t->out, str_lit(", type: "));
            put_node(t->out, type_node);
            put(t->out, str_lit(", flags: "));
            put(t->out, str_from_cstr(debug_access(cd.reserved)));
            if (is_static) put(t->out, str_lit(" | DIFlagStaticMember"));
            put(t->out, is_virtual ? str_lit(", spFlags: DISPFlagVirtual)\n") : str_lit(", spFlags: 0)\n"));
            elements.push(node);
        }
        --t->depth;
    }
    putf(t->out, "!%u = distinct !DICompositeType(tag: %s, ", id, tag);
    if (name.len != 0) {
        put_debug_name(t->out, "name", name);
        put(t->out, str_lit(", "));
    }
    if (scope != 0) putf(t->out, "scope: !%u, ", scope);
    if (file != 0) putf(t->out, "file: !%u, line: %u, ", file, line);
    if (found != nullptr) {
        putf(t->out, "size: %llu, flags: DIFlagTypePassByValue, elements: !{", static_cast<unsigned long long>(found->size) * 8);
        for (u32 i = 0; i < elements.count; ++i) {
            if (i != 0) put(t->out, str_lit(", "));
            put_node(t->out, elements.data[i]);
        }
        put(t->out, str_lit("}"));
    } else {
        put(t->out, str_lit("flags: DIFlagFwdDecl"));
    }
    if (identifier.len != 0) {
        put(t->out, str_lit(", "));
        put_debug_name(t->out, "identifier", identifier);
    }
    put(t->out, str_lit(")\n"));
}

static void debug_enum(DebugTypes* t, QualType type, u32 id) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Type ec = canonical_type(s, type);
    Arena* scratch = t->m->scratch;
    Str name = debug_class_name(t, type, scratch);
    u64 unique_at = arena_pos(scratch);
    put(scratch, str_lit(".?AW4"));
    bool local = false;
    for (u32 up = ec.a; up != 0 && !local; up = p->decls.data[up].parent) local = (p->decls.data[up].flags & kDeclLocal) != 0;
    bool unique = !local && sema_mangle_class(s, canonical(s, type) & ~kQualMask, scratch);
    Str identifier = unique ? Str{reinterpret_cast<const char*>(scratch->base) + unique_at, arena_pos(scratch) - unique_at} : Str{};
    u32 scope = debug_scope(t, p->decls.data[ec.a].scope, ec.d);
    u32 line = 0;
    u32 file = debug_place(t, p->decls.data[ec.a].tok, &line);
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    bool sized = sema_size_align(s, type, &size, &align, &why);
    Array<u32> elements = {};
    elements.init(scratch, 16);
    u32 def = tag_definition(s, ec.a);
    for (u32 child = def != 0 ? p->decls.data[def].first_child : 0; child != 0; child = p->decls.data[child].next) {
        const Decl& cd = p->decls.data[child];
        if (cd.kind != DeclKind::Enumerator || cd.name == 0 || cd.name >= kNameSpecial) continue;
        Value value = {};
        Why value_why = Why::None;
        if (!decl_value(s, child, ec.d, &value, &value_why)) continue;
        u32 node = t->next++;
        putf(t->out, "!%u = !DIEnumerator(", node);
        put_debug_name(t->out, "name", ident_text(s, cd.name));
        putf(t->out, ", value: %lld)\n", static_cast<long long>(value.bits));
        elements.push(node);
    }
    putf(t->out, "!%u = distinct !DICompositeType(tag: DW_TAG_enumeration_type, ", id);
    if (name.len != 0) {
        put_debug_name(t->out, "name", name);
        put(t->out, str_lit(", "));
    }
    if (scope != 0) putf(t->out, "scope: !%u, ", scope);
    if (file != 0) putf(t->out, "file: !%u, line: %u, ", file, line);
    putf(t->out, "size: %llu, flags: DIFlagEnumClass, elements: !{", sized ? static_cast<unsigned long long>(size) * 8 : 32ull);
    for (u32 i = 0; i < elements.count; ++i) putf(t->out, "%s!%u", i != 0 ? ", " : "", elements.data[i]);
    put(t->out, str_lit("}"));
    if (identifier.len != 0) {
        put(t->out, str_lit(", "));
        put_debug_name(t->out, "identifier", identifier);
    }
    put(t->out, str_lit(")\n"));
}

static u32 debug_type(DebugTypes* t, QualType q) {
    Sema* s = t->s;
    if (q == 0 || is_unresolved(s, q)) return 0;
    if (const u32* known = t->types.find(q)) return *known;
    const Type ty = type_of(s, q);  // (a copy: describing it may make more types)
    u32 quals = qt_quals(q);
    u32 id = 0;
    if (quals & (kQualConst | kQualVolatile)) {
        // The qualifiers around the type without them.
        u32 inner = debug_type(t, q & ~kQualMask);
        if (quals & kQualVolatile) {
            u32 v = t->next++;
            if (inner != 0) {
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !%u)\n", v, inner);
            } else {
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: null)\n", v);
            }
            inner = v;
        }
        if (quals & kQualConst) {
            id = t->next++;
            if (inner != 0) {
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_const_type, baseType: !%u)\n", id, inner);
            } else {
                putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)\n", id);
            }
        } else {
            id = inner;
        }
        t->types.put(q, id);
        return id;
    }
    switch (ty.kind) {
        case TypeKind::Builtin:
            if (ty.builtin == Builtin::Void) return 0;
            id = debug_basic(t, ty.builtin);
            break;
        case TypeKind::Written: return debug_type(t, ty.a);
        case TypeKind::Typedef: {
            u32 base = debug_type(t, ty.b);
            const Decl& d = s->p->decls.data[ty.a];
            if (d.name == 0 || d.name >= kNameSpecial) return base;
            u32 scope = debug_scope(t, d.scope, ty.d);
            u32 line = 0;
            u32 file = debug_place(t, d.tok, &line);
            id = t->next++;
            putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_typedef, ", id);
            put_debug_name(t->out, "name", ident_text(s, d.name));
            if (scope != 0) putf(t->out, ", scope: !%u", scope);
            if (file != 0) putf(t->out, ", file: !%u, line: %u", file, line);
            if (base != 0) {
                putf(t->out, ", baseType: !%u)\n", base);
            } else {
                put(t->out, str_lit(", baseType: null)\n"));
            }
            break;
        }
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: {
            // (Put in the table first: a class may point to itself.)
            u32 self = t->next++;
            t->types.put(q, self);
            u32 base = debug_type(t, ty.a);
            const char* tag = ty.kind == TypeKind::Pointer ? "DW_TAG_pointer_type" : ty.kind == TypeKind::LValueRef ? "DW_TAG_reference_type" : "DW_TAG_rvalue_reference_type";
            if (base != 0) {
                putf(t->out, "!%u = !DIDerivedType(tag: %s, baseType: !%u, size: 64)\n", self, tag, base);
            } else {
                putf(t->out, "!%u = !DIDerivedType(tag: %s, baseType: null, size: 64)\n", self, tag);
            }
            return self;
        }
        case TypeKind::MemberPointer: {
            u32 base = debug_type(t, ty.a);
            u32 cls = debug_type(t, ty.b);
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            sema_size_align(s, q, &size, &align, &why);
            id = t->next++;
            putf(t->out, "!%u = !DIDerivedType(tag: DW_TAG_ptr_to_member_type, baseType: %s%u, size: %llu, extraData: !%u)\n", id, base != 0 ? "!" : "", base,
                 static_cast<unsigned long long>(size) * 8, cls);
            break;
        }
        case TypeKind::Array: {
            u32 base = debug_type(t, ty.a);
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            sema_size_align(s, q, &size, &align, &why);
            u32 range = t->next++;
            if (ty.flags & kTypeIncomplete) {
                putf(t->out, "!%u = !DISubrange(count: -1)\n", range);
            } else {
                putf(t->out, "!%u = !DISubrange(count: %u)\n", range, ty.b);
            }
            id = t->next++;
            putf(t->out, "!%u = !DICompositeType(tag: DW_TAG_array_type, baseType: %s%u, size: %llu, elements: !{!%u})\n", id, base != 0 ? "!" : "", base,
                 static_cast<unsigned long long>(size) * 8, range);
            break;
        }
        case TypeKind::Vector: {
            u32 base = debug_type(t, ty.a);
            u64 element = 0;
            u32 align = 0;
            Why why = Why::None;
            sema_size_align(s, ty.a, &element, &align, &why);
            u32 range = t->next++;
            putf(t->out, "!%u = !DISubrange(count: %llu)\n", range, element != 0 ? static_cast<unsigned long long>(ty.b / element) : 0ull);
            id = t->next++;
            putf(t->out, "!%u = !DICompositeType(tag: DW_TAG_array_type, baseType: %s%u, size: %u, flags: DIFlagVector, elements: !{!%u})\n", id, base != 0 ? "!" : "", base,
                 ty.b * 8, range);
            break;
        }
        case TypeKind::Function: return debug_function_type(t, q, 0);
        case TypeKind::Record: {
            QualType c = canonical(s, q) & ~kQualMask;
            if (c != q) {
                id = debug_type(t, c);
                break;
            }
            // (Described later, from debug_finish's list: one class's members name others.)
            id = t->next++;
            t->types.put(q, id);
            t->pending.push(q);
            t->pending.push(id);
            return id;
        }
        case TypeKind::Enum: {
            QualType c = canonical(s, q) & ~kQualMask;
            if (c != q) {
                id = debug_type(t, c);
                break;
            }
            id = t->next++;
            t->types.put(q, id);
            t->pending.push(q);
            t->pending.push(id);
            return id;
        }
        case TypeKind::Closure: {
            // A lambda's class: so many bytes.
            const u64* known = s->closure_sizes.find(closure_key(ty.a, ty.d, ty.b));
            id = t->next++;
            putf(t->out, "!%u = distinct !DICompositeType(tag: DW_TAG_class_type, name: \"<lambda>\", size: %llu, flags: DIFlagTypePassByValue, elements: !{})\n", id,
                 known != nullptr ? static_cast<unsigned long long>(*known & 0xFFFFFFFFull) * 8 : 8ull);
            break;
        }
        default: return 0;
    }
    if (id != 0) t->types.put(q, id);
    return id;
}

// The module's text from `start` on, its markers turned into "!dbg" attachments, and the
// metadata after it.
static void debug_finish(Module* m, u64 start) {
    Arena* out = m->out;
    Arena* scratch = m->scratch;
    u64 len = arena_pos(out) - start;
    u64 copy_at = arena_pos(scratch);
    char* text = static_cast<char*>(arena_push(scratch, len + 1, 1));
    std::memcpy(text, out->base + start, len);
    arena_reset_to(out, start);
    Sema* s = m->s;
    Str main_file = s->p->pp != nullptr ? s->p->pp->options.main_file : Str{};
    Str directory = s->p->pp != nullptr ? s->p->pp->options.cwd : Str{};
    u32 next = 4;
    u32* fn_ids = push_array_zero<u32>(scratch, m->debug_fns.count + 1);
    HashMap<u64, u32> locations = {};
    locations.init(scratch, 256);
    u32 fn = 0;          // the function being written: its DebugFn + 1
    u32 fn_id = 0;
    u32 line = 0;
    bool in_switch = false;
    u32 pending = 0;
    // The text goes to `out`; the locations are listed (id, line, scope) for the metadata after it.
    Array<u32> listed = {};
    listed.init(scratch, 256);
    Array<u32> declared_vars = {};  // (DebugVar index, node, scope) for each variable declared
    declared_vars.init(scratch, 256);
    bool uses_declare = false;
    for (u64 at = 0; at < len;) {
        u64 end = at;
        while (end < len && text[end] != '\n') ++end;
        Str l = Str{text + at, end - at};
        u64 next_at = end < len ? end + 1 : end;
        if (l.len > 7 && std::memcmp(l.data, ";dbgfn ", 7) == 0) {
            pending = static_cast<u32>(std::strtoul(l.data + 7, nullptr, 10)) + 1;
            at = next_at;
            continue;
        }
        if (l.len > 7 && std::memcmp(l.data, "  ;var ", 7) == 0) {
            u32 index = static_cast<u32>(std::strtoul(l.data + 7, nullptr, 10));
            if (fn != 0 && index < m->debug_vars.count) {
                // "call void @llvm.dbg.declare(metadata ptr <slot>, metadata !var, metadata !expr)"
                const DebugVar v = m->debug_vars.data[index];
                u32 var_id = next++;
                u32 at_line = v.line != 0 ? v.line : m->debug_fns.data[fn - 1].line;
                u64 key = (u64{fn} << 32) | at_line;
                u32* loc = locations.find_or_add(key, 0);
                if (*loc == 0) {
                    *loc = next++;
                    listed.push(*loc);
                    listed.push(at_line);
                    listed.push(fn_id);
                }
                declared_vars.push(index);
                declared_vars.push(var_id);
                declared_vars.push(fn_id);
                if (v.decl == 0) {
                    put(out, str_lit("  call void @llvm.dbg.declare(metadata ptr %this.addr"));
                } else {
                    putf(out, "  call void @llvm.dbg.declare(metadata ptr %%v%u", v.decl);
                }
                putf(out, ", metadata !%u, metadata !DIExpression(%s)), !dbg !%u\n", var_id, v.deref ? "DW_OP_deref" : "", *loc);
                uses_declare = true;
            }
            at = next_at;
            continue;
        }
        if (l.len > 7 && std::memcmp(l.data, "  ;loc ", 7) == 0) {
            line = static_cast<u32>(std::strtoul(l.data + 7, nullptr, 10));
            at = next_at;
            continue;
        }
        if (l.len > 7 && std::memcmp(l.data, "define ", 7) == 0) {
            fn = 0;
            if (pending != 0 && pending <= m->debug_fns.count && l.len > 2 && l.data[l.len - 1] == '{') {
                fn = pending;
                fn_id = next++;
                fn_ids[fn] = fn_id;
                line = m->debug_fns.data[fn - 1].line;
                put(out, Str{l.data, l.len - 1});
                putf(out, "!dbg !%u {\n", fn_id);
                pending = 0;
                at = next_at;
                continue;
            }
            pending = 0;
        } else if (l.len == 1 && l.data[0] == '}') {
            fn = 0;
            in_switch = false;
        } else if (fn != 0 && l.len > 2 && l.data[0] == ' ' && l.data[1] == ' ' && l.data[2] != ' ' && l.data[2] != ';') {
            bool switch_start = l.len > 9 && std::memcmp(l.data, "  switch ", 9) == 0;
            bool switch_end = in_switch && l.len == 3 && l.data[2] == ']';
            if (switch_start) {
                in_switch = true;
            } else if (!in_switch || switch_end) {
                in_switch = false;
                u64 key = (u64{fn} << 32) | line;
                u32* id = locations.find_or_add(key, 0);
                if (*id == 0) {
                    *id = next++;
                    listed.push(*id);
                    listed.push(line);
                    listed.push(fn_id);
                }
                put(out, l);
                putf(out, ", !dbg !%u\n", *id);
                at = next_at;
                continue;
            }
        }
        put(out, l);
        put(out, str_lit("\n"));
        at = next_at;
    }
    // The metadata: the compile unit !0, the flags !1 and !2, the subroutine type !3; the rest
    // numbered as it is first needed.
    u32 ghash = next++;
    DebugTypes t = {};
    t.m = m;
    t.s = s;
    t.out = out;
    t.next = next;
    t.types.init(scratch, 1024);
    t.scopes.init(scratch, 64);
    t.files.init(scratch, 64);
    t.functions.init(scratch, 1024);
    t.this_types.init(scratch, 256);
    t.file_list.init(scratch, 64);
    t.pending.init(scratch, 256);
    t.retained.init(scratch, 256);
    putf(out, "!llvm.dbg.cu = !{!0}\n!llvm.module.flags = !{!1, !2, !%u}\n\n", ghash);
    u32 main_id = debug_file_id(&t, main_file);
    // (A precompiled prefix's object describes every class the prefix defines, used here or not:
    // the modules made from it only declare them.)
    u32 retained = m->prefix_decls != 0 ? t.next++ : 0;
    putf(out, "!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !%u, producer: \"uc\", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None", main_id);
    if (retained != 0) putf(out, ", retainedTypes: !%u", retained);
    put(out, str_lit(")\n"));
    put(out, str_lit("!1 = !{i32 2, !\"CodeView\", i32 1}\n!2 = !{i32 2, !\"Debug Info Version\", i32 3}\n!3 = !DISubroutineType(types: !{null})\n"));
    // (With the global hashes of the types, .debug$H, as clang-cl's /Z7 has them.)
    putf(out, "!%u = !{i32 2, !\"CodeViewGHash\", i32 1}\n", ghash);
    for (u32 i = 1; i <= m->debug_fns.count; ++i) {
        if (fn_ids[i] == 0) continue;
        const DebugFn f = m->debug_fns.data[i - 1];
        u32 file = debug_file_id(&t, m->debug_files.data[f.file]);
        u32 scope = file;
        u32 type = 3;
        Str shown = f.name;
        if (f.decl != 0) {
            const Parser* p = s->p;
            const Decl& d = p->decls.data[f.decl];
            const Scope& home = p->scopes.data[d.scope];
            // A member of a class template's instance is in that instance; a function
            // template's instance, in the one around it.
            u32 own_template = f.inst != 0 ? s->insts.data[f.inst].tmpl : 0;
            bool function_template = own_template != 0 && p->decls.data[own_template].kind == DeclKind::FunctionTemplate;
            u32 class_inst = function_template ? s->insts.data[f.inst].parent : f.inst;
            u32 around = debug_scope(&t, d.scope, class_inst);
            if (around != 0) scope = around;
            QualType self = 0;
            if (home.kind == ScopeKind::Class && home.owner != 0) {
                const DeclSyntax* fx = syntax_or_null(s, member_declaration(s, f.decl, f.inst));
                bool is_static = fx != nullptr && (fx->extra & kSyntaxStatic) != 0;
                if (!is_static) self = debug_class_type(s, home.owner, class_inst);
            }
            type = debug_function_type(&t, decl_type(s, f.decl, f.inst), self);
            // (Its own name: the scope says the rest.)
            u64 own = 0;
            u32 angle = 0;
            for (u64 k = 0; k + 1 < shown.len; ++k) {
                if (shown.data[k] == '<') ++angle;
                if (shown.data[k] == '>' && angle != 0) --angle;
                if (angle == 0 && shown.data[k] == ':' && shown.data[k + 1] == ':') own = k + 2;
            }
            if (around != 0) shown = Str{shown.data + own, shown.len - own};
        }
        putf(out, "!%u = distinct !DISubprogram(", fn_ids[i]);
        put_debug_name(out, "name", shown);
        put(out, str_lit(", "));
        put_debug_name(out, "linkageName", f.linkage);
        putf(out, ", scope: !%u, file: !%u, line: %u, type: !%u, scopeLine: %u, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)\n",
             scope, file, f.line, type, f.line);
    }
    if (retained != 0) {
        // The prefix's object: every class the prefix defines. A module made from the prefix:
        // every class it declares and this compile defines, which the prefix's classes may name
        // and its object cannot describe.
        const Parser* p = s->p;
        u32 from = m->pch_object ? 1 : m->prefix_decls;
        u32 to = m->pch_object ? m->prefix_decls : p->decls.count;
        for (u32 decl = from; decl < to && decl < p->decls.count; ++decl) {
            const Decl& d = p->decls.data[decl];
            if (d.kind != DeclKind::Class || !(d.flags & kDeclDefinition) || d.name == 0) continue;
            if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal | kDeclHidden)) continue;
            ScopeKind where = p->scopes.data[d.scope].kind;
            if ((where != ScopeKind::Namespace && where != ScopeKind::Class) || decl_is_dependent(s, decl)) continue;
            u32 key = tag_key(s, decl);
            if (!m->pch_object && key >= m->prefix_decls) continue;
            u32 node = debug_type(&t, type_record(s, key, 0));
            if (node != 0) t.retained.push(node);
        }
    }
    // The classes and enums named, each described once; describing one may name more.
    u32 described = 0;
    for (; described + 1 < t.pending.count; described += 2) {
        QualType named = t.pending.data[described];
        if (canonical_type(s, named).kind == TypeKind::Enum) {
            debug_enum(&t, named, t.pending.data[described + 1]);
        } else {
            debug_record(&t, named, t.pending.data[described + 1]);
        }
    }
    for (u32 i = 0; i + 2 < declared_vars.count; i += 3) {
        const DebugVar v = m->debug_vars.data[declared_vars.data[i]];
        u32 type = debug_type(&t, v.type);
        putf(out, "!%u = !DILocalVariable(", declared_vars.data[i + 1]);
        put_debug_name(out, "name", v.decl != 0 ? ident_text(s, s->p->decls.data[v.decl].name) : str_lit("this"));
        if (v.arg != 0) putf(out, ", arg: %u", v.arg);
        putf(out, ", scope: !%u", declared_vars.data[i + 2]);
        if (type != 0) {
            putf(out, ", type: !%u", type);
        } else {
            put(out, str_lit(", type: null"));
        }
        put(out, v.decl == 0 ? str_lit(", flags: DIFlagArtificial | DIFlagObjectPointer)\n") : str_lit(")\n"));
    }
    // (Classes the variables name: described too.)
    for (u32 i = described; i + 1 < t.pending.count; i += 2) {
        QualType named = t.pending.data[i];
        if (canonical_type(s, named).kind == TypeKind::Enum) {
            debug_enum(&t, named, t.pending.data[i + 1]);
        } else {
            debug_record(&t, named, t.pending.data[i + 1]);
        }
    }
    if (retained != 0) {
        putf(out, "!%u = !{", retained);
        for (u32 i = 0; i < t.retained.count; ++i) putf(out, "%s!%u", i != 0 ? ", " : "", t.retained.data[i]);
        put(out, str_lit("}\n"));
    }
    if (uses_declare) put(out, str_lit("declare void @llvm.dbg.declare(metadata, metadata, metadata)\n"));
    for (u32 i = 0; i + 2 < listed.count; i += 3) putf(out, "!%u = !DILocation(line: %u, scope: !%u)\n", listed.data[i], listed.data[i + 1], listed.data[i + 2]);
    for (u32 i = 0; i + 1 < t.file_list.count; i += 2) {
        putf(out, "!%u = !DIFile(", t.file_list.data[i + 1]);
        put_debug_name(out, "filename", m->debug_files.data[t.file_list.data[i]]);
        put(out, str_lit(", "));
        put_debug_name(out, "directory", directory);
        put(out, str_lit(")\n"));
    }
    arena_reset_to(scratch, copy_at);
}

// The slot of a local variable or a parameter.
void put_slot(Emit* e, u32 decl) { putf(e->out, "%%v%u", decl); }

// A variable's declaration: its initializer is stored in its slot.
// Whether an expression under `node` names the declaration `decl`. (What a declaration's own
// initializer names counts: the nodes of a DeclStmt's variables are looked into.)
bool names_declaration(const Parser* p, u32 node, u32 decl, u32 depth) {
    if (node == 0 || depth > 400) return node != 0;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name && n.ref == decl) return true;
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 other = n.ref; other < n.extra; ++other) {
            const Decl& d = p->decls.data[other];
            if (d.kind == DeclKind::Var && d.init != 0 && other != decl && names_declaration(p, d.init, decl, depth + 1)) return true;
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (names_declaration(p, child, decl, depth + 1)) return true;
    }
    return false;
}

void declare_local(Emit* e, u32 decl, bool made_now = false) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (e->body != 0 && has_specifier(s, decl, Kw::constexpr_) && !names_declaration(p, e->body, decl, 0)) {
        // A constexpr variable no expression of the function names: it is only read while
        // compiling (in a template's arguments, a static_assert), its initializer has no
        // effect, and it is not made.
        return;
    }
    if (!made_now && (has_specifier(s, decl, Kw::static_) || has_specifier(s, decl, Kw::thread_local_) || has_specifier(s, decl, Kw::extern_))) {
        // A static one is in the module. With a first value known while compiling, nothing is
        // done here. Otherwise it is made the first time through, by whichever thread comes
        // first, as the C++ runtime's guard functions arrange: the guard is 0 until then,
        // _Init_thread_header waits for another thread that is making it and says (-1) if
        // this one must, and _Init_thread_footer marks it made.
        Str guard = {};
        u32 bit = 0;
        Str name = static_local(e, decl, &guard, &bit);
        if (e->why != nullptr || guard.len == 0) return;
        Module* m = e->m;
        if (bit != 0) {
            // A thread_local one: this thread's bit for it, set when it is made; no other
            // thread can be making this thread's.
            Str word_at = thread_address(e, guard);
            Str word = temp_name(e);
            Str taken = temp_name(e);
            Str unmade = temp_name(e);
            u32 make = e->labels++;
            u32 done = e->labels++;
            putf(e->out, "  %.*s = load i32, ptr %.*s, align 4\n", S(word), S(word_at));
            putf(e->out, "  %.*s = and i32 %.*s, %u\n", S(taken), S(word), bit);
            putf(e->out, "  %.*s = icmp eq i32 %.*s, 0\n", S(unmade), S(taken));
            branch_if(e, unmade, make, done);
            begin_block(e, make);
            Str marked = temp_name(e);
            putf(e->out, "  %.*s = or i32 %.*s, %u\n", S(marked), S(word), bit);
            putf(e->out, "  store i32 %.*s, ptr %.*s, align 4\n", S(marked), S(word_at));
            putf(e->out, "  %%v%u = getelementptr inbounds i8, ptr %.*s, i64 0\n", decl, S(name));
            u32 alive = e->clean_count;
            declare_local(e, decl, true);
            if (e->why != nullptr) return;
            e->clean_count = alive;  // it is ended when the thread is, not with the block
            ensure_block(e);
            QualType made = declared_type(e, decl);
            if (needs_destruction(s, made, 0)) {
                // (Ended by a function of its own, which the thread's end calls.)
                u64 key = (u64{e->inst} << 32) | decl;
                Str global = {};
                for (u32 i = 0; i < m->static_keys.count; ++i) {
                    if (m->static_keys.data[i] == key) global = m->static_names.data[i];
                }
                Str registered = temp_name(e);
                putf(e->out, "  %.*s = call i32 @__tlregdtor(ptr @\"static.end.%u\")\n", S(registered), m->static_end_names.count);
                m->static_end_names.push(global);
                m->static_end_types.push(made & ~kQualMask);
                m->uses_tlregdtor = true;
            }
            branch(e, done);
            begin_block(e, done);
            return;
        }
        use_intrinsic(e, "nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)");
        ensure_block(e);
        Str state = temp_name(e);
        Str epoch_at = temp_name(e);
        Str epoch = temp_name(e);
        Str newer = temp_name(e);
        u32 attempt = e->labels++;
        u32 make = e->labels++;
        u32 done = e->labels++;
        putf(e->out, "  %.*s = load atomic i32, ptr %.*s unordered, align 4\n", S(state), S(guard));
        putf(e->out, "  %.*s = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)\n", S(epoch_at));
        putf(e->out, "  %.*s = load i32, ptr %.*s, align 4\n", S(epoch), S(epoch_at));
        putf(e->out, "  %.*s = icmp sgt i32 %.*s, %.*s\n", S(newer), S(state), S(epoch));
        branch_if(e, newer, attempt, done);
        begin_block(e, attempt);
        Str again = temp_name(e);
        Str mine = temp_name(e);
        putf(e->out, "  call void @_Init_thread_header(ptr %.*s)\n", S(guard));
        putf(e->out, "  %.*s = load atomic i32, ptr %.*s unordered, align 4\n", S(again), S(guard));
        putf(e->out, "  %.*s = icmp eq i32 %.*s, -1\n", S(mine), S(again));
        branch_if(e, mine, make, done);
        begin_block(e, make);
        // (Made as a local of the frame would be, in the module's variable instead of a slot.)
        putf(e->out, "  %%v%u = getelementptr inbounds i8, ptr %.*s, i64 0\n", decl, S(name));
        u32 alive = e->clean_count;
        QualType element = 0;
        if (is_initializer_list(s, declared_type(e, decl), &element)) e->list_backing = name;
        declare_local(e, decl, true);
        e->list_backing = Str{};
        if (e->why != nullptr) return;
        e->clean_count = alive;  // it is ended when the program is, not with the block
        QualType made = declared_type(e, decl);
        ensure_block(e);
        if (needs_destruction(s, made, 0)) {
            Str registered = temp_name(e);
            putf(e->out, "  %.*s = call i32 @atexit(ptr @\"static.end.%u\")\n", S(registered), m->static_end_names.count);
            m->static_end_names.push(name);
            m->static_end_types.push(made & ~kQualMask);
            m->uses_atexit = true;
        }
        putf(e->out, "  call void @_Init_thread_footer(ptr %.*s)\n", S(guard));
        branch(e, done);
        begin_block(e, done);
        return;
    }
    QualType type = declared_type(e, decl);
    if (type == 0 || is_unresolved(s, type)) {
        fail(e, "a local variable with no type");
        return;
    }
    if (canonical_type(s, type).kind == TypeKind::Closure) {
        // "auto f = [...] { ... };": the closure, whose bytes are what it captures.
        u32 size = 0;
        u32 align = 1;
        if (d.init == 0 || !closure_size(e, type, &size, &align)) {
            fail(e, "a variable of a lambda's type with no lambda");
            return;
        }
        // ("auto f([...] { ... });" and "auto f{[...] { ... }};": the same.)
        u32 init = d.init;
        const Node& written = p->nodes.data[init];
        if ((written.kind == NodeKind::ParenInit || written.kind == NodeKind::InitList) && written.first != 0 && written.first == written.last &&
            p->nodes.data[written.first].kind != NodeKind::InitList) {
            init = written.first;
        }
        Val made = expr(e, init);
        if (e->why != nullptr) return;
        if (!made.is_lvalue || canonical(s, made.type & ~kQualMask) != canonical(s, type & ~kQualMask)) {
            fail(e, "a variable of a lambda's type made from something else");
            return;
        }
        ensure_block(e);
        e->m->uses_memcpy = true;
        putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %%v%u, ptr align %u %.*s, i64 %u, i1 false)\n", align, decl, align, S(made.text), size);
        if (closure_with_objects(e->m, s, type) != nullptr) {
            // The objects it holds are the variable's now: the temporary is not ended, the
            // variable is when its block is left.
            if (p->nodes.data[init].kind != NodeKind::Lambda || e->temp_count == 0 || !str_eq(e->temp_at[e->temp_count - 1], made.text) ||
                e->temp_flag[e->temp_count - 1].len != 0) {
                fail(e, "a variable made from another closure that holds objects");
                return;
            }
            --e->temp_count;
            char* slot_text = static_cast<char*>(arena_push(e->scratch, 16, 1));
            int slot_len = std::snprintf(slot_text, 16, "%%v%u", decl);
            flush_temps(e);
            push_clean(e, Str{slot_text, static_cast<u64>(slot_len)}, type & ~kQualMask);
            return;
        }
        flush_temps(e);
        return;
    }
    if (canonical_type(s, type).kind == TypeKind::Record) {
        // An object: made by the constructor chosen for what is written, if any is.
        if (plain_layout(s, type) == nullptr) {
            fail(e, "a local variable of a class that is not plain");
            return;
        }
        char* slot_text = static_cast<char*>(arena_push(e->scratch, 16, 1));
        int slot_len = std::snprintf(slot_text, 16, "%%v%u", decl);
        bool direct = d.init != 0 && (p->nodes.data[d.init].kind == NodeKind::ParenInit || p->nodes.data[d.init].kind == NodeKind::InitList);
        construct_into(e, type & ~kQualMask, d.init, direct, Str{slot_text, static_cast<u64>(slot_len)});
        flush_temps(e);
        push_clean(e, Str{slot_text, static_cast<u64>(slot_len)}, type & ~kQualMask);
        return;
    }
    // (An array of objects with destructors is ended with its block, once it is made.)
    bool ended = canonical_type(s, type).kind == TypeKind::Array && needs_destruction(s, type, 0);
    char* ended_text = ended ? static_cast<char*>(arena_push(e->scratch, 16, 1)) : nullptr;
    int ended_len = ended ? std::snprintf(ended_text, 16, "%%v%u", decl) : 0;
    if (ended && d.init != 0 && p->nodes.data[d.init].kind != NodeKind::InitList) {
        fail(e, "an array of objects with destructors made from this");
        return;
    }
    if (d.init == 0) {
        // An array of objects that need making is not made yet.
        QualType element = type;
        while (canonical_type(s, element).kind == TypeKind::Array) element = canonical_type(s, element).a;
        if (canonical_type(s, element).kind == TypeKind::Record) {
            const RecordLayout* layout = plain_layout(s, element);
            OverloadResult r = layout != nullptr ? body_constructor(&e->typer, element & ~kQualMask, 0, true) : OverloadResult{};
            bool nothing = layout != nullptr && r.kind == Overload::Chosen && r.implicit == kImplicitDefault && !(layout->flags & kLayoutUserCtorDtor);
            for (u32 child = nothing ? p->decls.data[layout->decl].first_child : 0; child != 0; child = p->decls.data[child].next) {
                if (p->decls.data[child].kind == DeclKind::Field && p->decls.data[child].init != 0) nothing = false;
            }
            if (!nothing) {
                // Each element is made as an object declared alone would be, in order.
                u64 size = 0;
                u64 element_size = 0;
                u32 align = 0;
                Why why = Why::None;
                if (layout == nullptr || !sema_size_align(s, type, &size, &align, &why) || !sema_size_align(s, element, &element_size, &align, &why) || element_size == 0) {
                    fail(e, "an array of objects that have a constructor or members with initializers");
                    return;
                }
                char* array_text = static_cast<char*>(arena_push(e->scratch, 16, 1));
                int array_len = std::snprintf(array_text, 16, "%%v%u", decl);
                Str array = Str{array_text, static_cast<u64>(array_len)};
                u64 count = size / element_size;
                if (count <= 64) {
                    for (u64 i = 0; i < count && e->why == nullptr; ++i) {
                        construct_into(e, element & ~kQualMask, 0, true, offset_address(e, array, i * element_size));
                    }
                } else {
                    // (A longer one in a loop, its index counting up: "FString KeyNames[256]".)
                    Str index = temp_slot(e, 8, 8);
                    if (e->why != nullptr) return;
                    ensure_block(e);
                    putf(e->out, "  store i64 0, ptr %.*s, align 8\n", S(index));
                    u32 head = e->labels++;
                    u32 body = e->labels++;
                    u32 done = e->labels++;
                    branch(e, head);
                    begin_block(e, head);
                    Str at = temp_name(e);
                    Str more = temp_name(e);
                    putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(at), S(index));
                    putf(e->out, "  %.*s = icmp ult i64 %.*s, %llu\n", S(more), S(at), static_cast<unsigned long long>(count));
                    branch_if(e, more, body, done);
                    begin_block(e, body);
                    Str bytes = temp_name(e);
                    Str place = temp_name(e);
                    putf(e->out, "  %.*s = mul i64 %.*s, %llu\n", S(bytes), S(at), static_cast<unsigned long long>(element_size));
                    putf(e->out, "  %.*s = getelementptr inbounds i8, ptr %.*s, i64 %.*s\n", S(place), S(array), S(bytes));
                    construct_into(e, element & ~kQualMask, 0, true, place);
                    if (e->why != nullptr) return;
                    ensure_block(e);
                    Str again = temp_name(e);
                    Str next = temp_name(e);
                    putf(e->out, "  %.*s = load i64, ptr %.*s, align 8\n", S(again), S(index));
                    putf(e->out, "  %.*s = add i64 %.*s, 1\n", S(next), S(again));
                    putf(e->out, "  store i64 %.*s, ptr %.*s, align 8\n", S(next), S(index));
                    branch(e, head);
                    begin_block(e, done);
                }
            }
        }
        if (ended) push_clean(e, Str{ended_text, static_cast<u64>(ended_len)}, type & ~kQualMask);
        return;
    }
    if (canonical_type(s, type).kind == TypeKind::Vector && p->nodes.data[d.init].kind == NodeKind::InitList) {
        // A vector from a list: zeros, then each element in its place.
        Scalar vsc = scalar_of(s, type);
        QualType element_type = canonical_type(s, type).a;
        Scalar esc = scalar_of(s, element_type);
        if (vsc.kind != kVector || (esc.kind != kInt && esc.kind != kFloat)) {
            fail(e, "a vector of this type");
            return;
        }
        char* vslot = static_cast<char*>(arena_push(e->scratch, 16, 1));
        int vlen = std::snprintf(vslot, 16, "%%v%u", decl);
        Str object = Str{vslot, static_cast<u64>(vlen)};
        ensure_block(e);
        putf(e->out, "  store %s zeroinitializer, ptr %.*s, align %u\n", reg_type(vsc), S(object), scalar_align(vsc));
        u32 index = 0;
        for (u32 item = p->nodes.data[d.init].first; item != 0 && e->why == nullptr; item = p->nodes.data[item].next, ++index) {
            if (index >= vsc.lanes) {
                fail(e, "a vector with more initializers than elements");
                return;
            }
            Val value = convert(e, rvalue(e, item), element_type & ~kQualMask, false);
            store(e, value, offset_address(e, object, u64{index} * (esc.bits / 8u)));
        }
        return;
    }
    // "T x = a", "T x(a)" and "T x{a}" are the same for these types; "T x{}" is zero.
    u32 init = d.init;
    const Node* in = &p->nodes.data[init];
    bool zero = false;
    if (in->kind == NodeKind::InitList && in->first != 0 && in->first == in->last && canonical_type(s, type).kind == TypeKind::Array &&
        p->nodes.data[in->first].kind == NodeKind::String && scalar_of(s, canonical_type(s, type).a).kind == kInt) {
        // "char d[2] = {"."}": the literal in braces, as without them.
        init = in->first;
        in = &p->nodes.data[init];
    }
    if (in->kind == NodeKind::ParenInit || in->kind == NodeKind::InitList) {
        if (canonical_type(s, type).kind == TypeKind::Array) {
            if (in->kind != NodeKind::InitList) {
                fail(e, "an array with an initializer in parentheses");
                return;
            }
            char* array_slot = static_cast<char*>(arena_push(e->scratch, 16, 1));
            int array_len = std::snprintf(array_slot, 16, "%%v%u", decl);
            array_into(e, init, Str{array_slot, static_cast<u64>(array_len)}, type);
            flush_temps(e);
            if (ended) push_clean(e, Str{array_slot, static_cast<u64>(array_len)}, type & ~kQualMask);
            return;
        }
        if (in->first == 0) {
            zero = true;
        } else if (in->first != in->last) {
            fail(e, "a variable with more than one initializer");
            return;
        } else {
            init = in->first;
        }
    }
    if (canonical_type(s, type).kind == TypeKind::Array && d.kind == DeclKind::Decomposition && !zero) {
        // A structured binding's copy of an array: element by element.
        Val from = expr(e, init);
        if (e->why != nullptr) return;
        if (!from.is_lvalue || canonical(s, from.type) != canonical(s, type & ~kQualMask)) {
            fail(e, "a structured binding's copy of an array from something else");
            return;
        }
        char* array_slot = static_cast<char*>(arena_push(e->scratch, 16, 1));
        int array_len = std::snprintf(array_slot, 16, "%%v%u", decl);
        Str to = Str{array_slot, static_cast<u64>(array_len)};
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        const Type ac = canonical_type(s, type);
        QualType element = ac.a & ~kQualMask;
        if (!sema_size_align(s, type, &size, &align, &why) || ac.b == 0) {
            fail(e, "a structured binding's copy of an array whose size is not known");
            return;
        }
        if (bytes_type(s, type, 0)) {
            ensure_block(e);
            e->m->uses_memcpy = true;
            putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %llu, i1 false)\n", align, S(to), align, S(from.text),
                 static_cast<unsigned long long>(size));
        } else if (canonical_type(s, element).kind == TypeKind::Record && ac.b <= 8) {
            u64 each = size / ac.b;
            for (u64 i = 0; i < ac.b && e->why == nullptr; ++i) copy_object(e, offset_address(e, to, each * i), offset_address(e, from.text, each * i), element, false, 0);
        } else {
            fail(e, "a structured binding's copy of an array of this kind");
            return;
        }
        flush_temps(e);
        if (ended) push_clean(e, Str{array_slot, static_cast<u64>(array_len)}, type & ~kQualMask);
        return;
    }
    if (canonical_type(s, type).kind == TypeKind::Array) {
        // An array of characters from a string literal: the literal's characters, and zeros
        // after them if the array is longer.
        u32 from = init;
        while (p->nodes.data[from].kind == NodeKind::Paren && p->nodes.data[from].first != 0) from = p->nodes.data[from].first;
        u64 size = 0;
        u64 literal_size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (p->nodes.data[from].kind != NodeKind::String || !sema_size_align(s, type, &size, &align, &why)) {
            fail(e, "an array with an initializer");
            return;
        }
        Val literal = string_literal(e, from);
        if (e->why != nullptr) return;
        u32 literal_align = 0;
        if (!sema_size_align(s, literal.type, &literal_size, &literal_align, &why) || literal_align != align) {
            fail(e, "an array with an initializer");
            return;
        }
        char* array_slot = static_cast<char*>(arena_push(e->scratch, 16, 1));
        std::snprintf(array_slot, 16, "%%v%u", decl);
        ensure_block(e);
        if (literal_size < size) {
            e->m->uses_memset = true;
            putf(e->out, "  call void @llvm.memset.p0.i64(ptr align %u %s, i8 0, i64 %llu, i1 false)\n", align, array_slot, static_cast<unsigned long long>(size));
        }
        e->m->uses_memcpy = true;
        putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %s, ptr align %u %.*s, i64 %llu, i1 false)\n", align, array_slot, align, S(literal.text),
             static_cast<unsigned long long>(literal_size < size ? literal_size : size));
        return;
    }
    char slot[16] = {};
    int len = std::snprintf(slot, sizeof(slot), "%%v%u", decl);
    Str address = Str{slot, static_cast<u64>(len)};
    if (is_reference(s, type)) {
        if (zero) {
            fail(e, "a reference with no initializer");
            return;
        }
        QualType referred = canonical(s, canonical_type(s, type).a) & ~kQualMask;
        {
            // An object of a class that neither is the one referred to nor derives from it, and
            // gives none by a conversion function that returns a reference: a temporary of the
            // class referred to, made from it as "T t = x;" would make it, which lives as long
            // as the reference ("const TSharedPtr<T>& P = Refs[i];" of a TSharedRef<T>).
            const Type rt = canonical_type(s, type);
            u32 referred_quals = qt_quals(canonical(s, rt.a));
            bool takes_temporary = rt.kind == TypeKind::RValueRef || ((referred_quals & kQualConst) && !(referred_quals & kQualVolatile));
            Expr given = takes_temporary ? body_expr(&e->typer, init) : Expr{};
            QualType from = given.type != 0 && !is_unresolved(s, given.type) ? canonical(s, given.type) & ~kQualMask : 0;
            u64 offset = 0;
            bool down = false;
            u32 converter_inst = 0;
            if (from != 0 && from != referred && canonical_type(s, from).kind == TypeKind::Record && canonical_type(s, referred).kind == TypeKind::Record &&
                !(class_offset(s, from, referred, &offset, &down) && !down) && class_conversion_to(s, from, referred, &converter_inst, false) == 0) {
                u64 size = 0;
                u32 align = 0;
                Why why = Why::None;
                if (!sema_size_align(s, referred, &size, &align, &why)) {
                    fail(e, "a reference bound to a temporary of a class whose size is not known");
                    return;
                }
                Str held_at = temp_slot(e, static_cast<u32>(size), align);
                construct_into(e, referred, init, false, held_at);
                if (e->why != nullptr) return;
                ensure_block(e);
                putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(held_at), S(address));
                flush_temps(e);  // (the full expression's other temporaries end with it)
                push_clean(e, held_at, referred);
                return;
            }
        }
        Val object = with_address(e, expr(e, init));
        if (e->why != nullptr) return;
        if (!object.is_lvalue && object.scalar.kind != kNone && object.scalar.kind != kVoid && object.scalar.kind != kVector) {
            // A number or a pointer, "auto&& v = Invoke(Projection, x);": a temporary of the
            // type referred to made of it, which lives as long as the function, so as long as
            // the reference.
            Scalar held = scalar_of(s, referred);
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            if (held.kind == kNone || held.kind == kVoid || held.kind == kVector || !sema_size_align(s, referred, &size, &align, &why)) {
                fail(e, "a reference bound to a temporary");
                return;
            }
            Val made = convert(e, object, referred, false);
            if (e->why != nullptr) return;
            Str held_at = temp_slot(e, static_cast<u32>(size), align);
            store(e, made, held_at);
            object = Val{};
            object.text = held_at;
            object.type = referred;
            object.scalar = held;
            object.is_lvalue = true;
        }
        if (!object.is_lvalue) {
            fail(e, "a reference bound to a temporary");
            return;
        }
        Str bound = reference_to(e, object, canonical_type(s, type).a);
        if (e->why != nullptr) return;
        ensure_block(e);
        putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(bound), S(address));
        // (Bound to an lvalue, "T& r = c ? *p : Make(Default());": no temporary is bound to it,
        // and the expression's temporaries end with it, [class.temporary].)
        if (body_expr(&e->typer, init).category == kLvalue) {
            flush_temps(e);
            return;
        }
        // (Bound to one temporary, the value of "F(G())" or "c ? F(G()) : H()": that one lives as
        // long as the reference, and the others end with the expression, made or not.)
        for (u32 i = 0; i < e->temp_count; ++i) {
            if (!str_eq(e->temp_at[i], object.text) || e->temp_flag[i].len != 0) continue;
            Str kept_at = e->temp_at[i];
            QualType kept_type = e->temp_type[i];
            for (u32 k = i + 1; k < e->temp_count; ++k) {
                e->temp_at[k - 1] = e->temp_at[k];
                e->temp_type[k - 1] = e->temp_type[k];
                e->temp_flag[k - 1] = e->temp_flag[k];
            }
            --e->temp_count;
            flush_temps(e);
            push_clean(e, kept_at, kept_type);
            return;
        }
        // A temporary a reference is bound to lives as long as the reference.
        for (u32 i = 0; i < e->temp_count; ++i) {
            if (e->temp_flag[i].len != 0) {
                fail(e, "a reference bound to a temporary that may not have been made");
                return;
            }
            push_clean(e, e->temp_at[i], e->temp_type[i]);
        }
        e->temp_count = 0;
        return;
    }
    Scalar sc = scalar_of(s, type);
    if (sc.kind == kNone || sc.kind == kVoid) {
        fail(e, "a local variable of this type");
        return;
    }
    Val value = {};
    if (zero) {
        value.scalar = sc;
        value.type = type;
        value.text = zero_text(s, type, sc);
    } else {
        value = convert(e, rvalue_for(e, init, type), type & ~kQualMask, false);
    }
    store(e, value, address);
}

// The names of the structured binding `whole`, once the object they are of is made: each one's
// slot given the address of what it names, an element, a member, or what "get<i>" refers to.
void bind_names(Emit* e, u32 whole, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    QualType whole_type = declared_type(e, whole);
    if (whole_type == 0 || is_unresolved(s, whole_type)) {
        fail(e, "a structured binding whose object has no type");
        return;
    }
    for (u32 name = whole + 1; name < p->decls.count && p->decls.data[name].kind == DeclKind::Binding && e->why == nullptr; ++name) {
        BindingOf b = {};
        if (!binding_of(&e->typer, name, &b) || b.value.bit_width != 0) {
            fail(e, "a structured binding that is not followed");
            return;
        }
        Val object = local_value(e, whole, whole_type);
        if (e->why != nullptr) return;
        Str address = {};
        switch (b.kind) {
            case kBindArray: {
                u64 size = 0;
                u32 align = 0;
                Why why = Why::None;
                if (!sema_size_align(s, b.value.type, &size, &align, &why)) {
                    fail(e, "a structured binding of an array whose element's size is not known");
                    return;
                }
                address = b.index == 0 ? object.text : offset_address(e, object.text, size * b.index);
                break;
            }
            case kBindField: {
                QualType field_type = expr_decl_type(s, b.field, b.field_inst);
                if (field_type == 0 || is_unresolved(s, field_type)) {
                    fail(e, "a structured binding of a member with no type");
                    return;
                }
                Val member = field_of(e, object.text, b.holder, b.field, field_type, 0);
                if (e->why != nullptr) return;
                if (is_reference(s, field_type)) member = load(e, member);  // (a member that is a reference: what it refers to)
                address = member.text;
                break;
            }
            case kBindTuple: {
                Val got = call_given(e, node, b.get_fn, b.get_inst, b.got.type, &object, 1, Str{});
                if (e->why != nullptr) return;
                if (!got.is_lvalue) {
                    fail(e, "a structured binding to what get gives by value");
                    return;
                }
                address = with_address(e, got).text;
                flush_temps(e);
                break;
            }
            default: fail(e, "a structured binding that is not followed"); return;
        }
        if (e->why != nullptr) return;
        ensure_block(e);
        putf(e->out, "  store ptr %.*s, ptr %%v%u, align 8\n", S(address), name);
    }
}

void declaration_statement(Emit* e, const Node& n) {
    const Parser* p = e->s->p;
    for (u32 decl = n.ref; decl < n.extra && e->why == nullptr; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.parent != n.last) continue;
        switch (d.kind) {
            case DeclKind::Var:
                declare_local(e, decl);
                flush_temps(e);
                break;
            case DeclKind::Decomposition:
                if (has_specifier(e->s, decl, Kw::static_) || has_specifier(e->s, decl, Kw::thread_local_)) {
                    fail(e, "a static structured binding");
                    break;
                }
                declare_local(e, decl);
                flush_temps(e);
                bind_names(e, decl, d.init);
                break;
            case DeclKind::Binding: break;  // given its address with its Decomposition
            case DeclKind::Typedef:
            case DeclKind::UsingDecl:
            case DeclKind::UsingDirective:
            case DeclKind::NamespaceAlias:
            case DeclKind::Enum:
            case DeclKind::Enumerator:
            case DeclKind::UsingEnum:
            case DeclKind::Function:  // a function declared in a block: defined elsewhere, called by its name
            case DeclKind::Class: break;  // a class's own functions are generated when they are called
            default: fail(e, "a local declaration that is not a variable"); break;
        }
    }
}

void statement_inner(Emit* e, u32 node);
void gnu_asm(Emit* e, u32 node);

// After a function's body: every label a goto names has been met.
void labels_placed(Emit* e) {
    for (u32 i = 0; i < e->goto_count && e->why == nullptr; ++i) {
        if (!e->goto_placed[i]) fail(e, "a goto to a label that is not in the function");
    }
}

// Whether the statement `node` has the label `name` in it.
bool has_label(const Parser* p, u32 node, u32 name, u32 depth) {
    if (depth > 200) return false;
    for (u32 c = p->nodes.data[node].first; c != 0; c = p->nodes.data[c].next) {
        const Node& n = p->nodes.data[c];
        if (n.kind == NodeKind::Label && p->toks.data[n.tok].ident == name) return true;
        if (n.first != 0 && has_label(p, c, name, depth + 1)) return true;
    }
    return false;
}

// A statement: what it declares is destroyed when it is done, and so are the temporaries of
// an expression or a declaration that is a statement of its own.
void statement(Emit* e, u32 node) {
    if (e->why != nullptr || node == 0) return;
    if (e->s->p->nodes.data[node].tok != 0) e->at_tok = e->s->p->nodes.data[node].tok;
    NodeKind kind = e->s->p->nodes.data[node].kind;
    u32 alive = e->clean_count;
    bool scoped = kind == NodeKind::Compound || kind == NodeKind::If || kind == NodeKind::Switch || kind == NodeKind::While || kind == NodeKind::Do ||
                  kind == NodeKind::For || kind == NodeKind::RangeFor;
    if (scoped) {
        if (e->scope_depth == 64) {
            fail(e, "statements nested this deep");
            return;
        }
        e->scope_clean[e->scope_depth] = e->clean_count;
        e->scope_nodes[e->scope_depth] = node;
        e->scope_ids[e->scope_depth++] = ++e->scope_next;
    }
    if (kind != NodeKind::Compound) debug_at(e, e->s->p->nodes.data[node].tok);
    statement_inner(e, node);
    if (scoped) --e->scope_depth;
    switch (kind) {
        case NodeKind::Compound: case NodeKind::If: case NodeKind::Switch: case NodeKind::While: case NodeKind::Do: case NodeKind::For: case NodeKind::RangeFor:
            if (!e->terminated) destroy_down_to(e, alive);
            e->clean_count = alive;
            break;
        case NodeKind::Case: case NodeKind::Default: case NodeKind::Return: case NodeKind::Break: case NodeKind::Continue: case NodeKind::None:
        case NodeKind::Null: case NodeKind::DeclStmt:
            break;
        default: flush_temps(e); break;
    }
}

// An expression that decides a statement: its temporaries end with it.
Str full_condition(Emit* e, u32 node) {
    Str bit = condition(e, node);
    flush_temps(e);
    return bit;
}

// "if (T x = init)", the declaration at `node`: x is declared, and the condition is x as a
// bool. x lasts as long as the statement.
Str declared_condition(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 variable = 0;
    for (u32 decl = n.ref; decl < n.extra; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.parent != n.last) continue;
        if (d.kind != DeclKind::Var || variable != 0) {
            fail(e, "a condition that declares more than a variable");
            return Str{};
        }
        variable = decl;
    }
    if (variable == 0 || has_specifier(s, variable, Kw::static_) || has_specifier(s, variable, Kw::thread_local_)) {
        fail(e, "a condition that declares more than a variable");
        return Str{};
    }
    declaration_statement(e, n);
    if (e->why != nullptr) return Str{};
    Val v = local_value(e, variable, declared_type(e, variable));
    if (v.scalar.kind == kNone && canonical_type(s, v.type).kind == TypeKind::Record) {
        v = through_conversion(e, v, true);
    } else {
        v = load(e, v);
    }
    if (e->why != nullptr) return Str{};
    Str bit = to_scalar(e, v, Scalar{kBool, 8, false}, false);
    flush_temps(e);
    return bit;
}

// A call of function `fn` that no expression stands for, with its operands worked out (the
// object first, for a member): gives a `type`. An object it returns is made at `into`, if given.
Val call_given(Emit* e, u32 node, u32 fn, u32 inst, QualType type, const Val* operands, u32 count, Str into) {
    e->call_type = type;
    e->call_given = operands;
    e->call_given_count = count;
    e->into = into;
    return emit_call(e, node, fn, inst, 0, false, nullptr, 0, false);
}

// "for (T x : r) body": see RangeFor for the statements it stands for. The range must be an
// object that has an address. The iterator and the end are kept in slots of the frame.
void range_for_statement(Emit* e, u32 node) {
    Sema* s = e->s;
    RangeFor rf = {};
    if (!body_range_for(&e->typer, node, &rf)) {
        fail(e, "a range-based for over something not followed");
        return;
    }
    if (e->loop_depth == 64) {
        fail(e, "loops nested this deep");
        return;
    }
    statement(e, rf.init);
    QualType var_type = declared_type(e, rf.variable);
    if (var_type == 0 || is_unresolved(s, var_type)) {
        fail(e, "a local variable with no type");
        return;
    }
    Val over = {};
    if (s->p->nodes.data[rf.range].kind == NodeKind::InitList) {
        // "for (x : {a, b})": the elements are made in an array that lasts as long as the loop.
        QualType element = rf.over.type;
        u64 size = 0;
        u32 align = 0;
        Why el_why = Why::None;
        if (!sema_size_align(s, element, &size, &align, &el_why) || size == 0 || rf.bound > 4096) {
            fail(e, "a range-based for over a list of elements whose size is not known");
            return;
        }
        Scalar sc = scalar_of(s, element);
        bool is_class = canonical_type(s, element).kind == TypeKind::Record;
        if (!is_class && (sc.kind == kNone || sc.kind == kVoid)) {
            fail(e, "a range-based for over a list of elements of this type");
            return;
        }
        Str array = temp_slot(e, static_cast<u32>(size * rf.bound), align);
        u32 at = 0;
        for (u32 c = s->p->nodes.data[rf.range].first; c != 0 && e->why == nullptr; c = s->p->nodes.data[c].next, ++at) {
            Str place = at == 0 ? array : offset_address(e, array, size * at);
            if (is_class) {
                construct_into(e, element, c, false, place);
                push_clean(e, place, element);
            } else {
                store(e, convert(e, rvalue_for(e, c, element), element, false), place);
            }
            flush_temps(e);
        }
        over.text = array;
        over.type = element;
        over.is_lvalue = true;
    } else {
        over = expr(e, rf.range);
    }
    if (e->why != nullptr) return;
    if (!over.is_lvalue) {
        fail(e, "a range-based for over a value that is not an object");
        return;
    }
    u64 it_size = 0;
    u64 end_size = 0;
    u32 it_align = 0;
    u32 end_align = 0;
    Why why = Why::None;
    if (!sema_size_align(s, rf.iterator, &it_size, &it_align, &why) || !sema_size_align(s, rf.sentinel, &end_size, &end_align, &why)) {
        fail(e, "a range-based for whose iterator's size is not known");
        return;
    }
    Val it = {};
    it.text = temp_slot(e, static_cast<u32>(it_size), it_align);
    it.type = rf.iterator;
    it.scalar = scalar_of(s, rf.iterator);
    it.is_lvalue = true;
    Val end = {};
    end.text = temp_slot(e, static_cast<u32>(end_size), end_align);
    end.type = rf.sentinel;
    end.scalar = scalar_of(s, rf.sentinel);
    end.is_lvalue = true;
    bool pointers = it.scalar.kind == kPointer && end.scalar.kind == kPointer;
    u64 step_bytes = 0;
    if (pointers) {
        u32 element_align = 0;
        if (!sema_size_align(s, canonical_type(s, rf.iterator).a, &step_bytes, &element_align, &why) || step_bytes == 0) {
            fail(e, "a range-based for over elements whose size is not known");
            return;
        }
    }
    if (e->why != nullptr) return;
    ensure_block(e);
    if (rf.is_array) {
        putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(over.text), S(it.text));
        Str past = offset_address(e, over.text, rf.bound * step_bytes);
        putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(past), S(end.text));
    } else {
        // (A class that is an iterator is ended with the loop, if it has anything to end.)
        Val first = call_given(e, node, rf.begin_fn, rf.begin_inst, rf.iterator, &over, 1, pointers ? Str{} : it.text);
        if (e->why != nullptr) return;
        if (pointers) store(e, first.is_lvalue ? load(e, first) : first, it.text);
        Val last = call_given(e, node, rf.end_fn, rf.end_inst, rf.sentinel, &over, 1, pointers ? Str{} : end.text);
        if (e->why != nullptr) return;
        if (pointers) store(e, last.is_lvalue ? load(e, last) : last, end.text);
        if (!pointers) {
            push_clean(e, it.text, rf.iterator);
            push_clean(e, end.text, rf.sentinel);
        }
        flush_temps(e);
    }
    u32 top = e->labels++;
    u32 body = e->labels++;
    u32 step = e->labels++;
    u32 done = e->labels++;
    begin_block(e, top);
    Str more = {};
    if (rf.differ_fn == 0) {
        Val a = load(e, it);
        Val b = load(e, end);
        more = temp_name(e);
        putf(e->out, "  %.*s = icmp ne ptr %.*s, %.*s\n", S(more), S(a.text), S(b.text));
    } else {
        Val operands[2] = {it, end};
        if (rf.differ_reversed) {
            operands[0] = end;
            operands[1] = it;
        }
        Val differs = call_given(e, node, rf.differ_fn, rf.differ_inst, type_builtin(s, Builtin::Bool), operands, 2, Str{});
        if (e->why != nullptr) return;
        more = to_scalar(e, differs.is_lvalue ? load(e, differs) : differs, Scalar{kBool, 8, false}, false);
        if (rf.differ_negated) {
            Str turned = temp_name(e);
            putf(e->out, "  %.*s = xor i1 %.*s, true\n", S(turned), S(more));
            more = turned;
        }
        flush_temps(e);
    }
    if (e->why != nullptr) return;
    branch_if(e, more, body, done);
    begin_block(e, body);
    u32 alive = e->clean_count;
    // The variable, made anew each time round from "*it".
    char* slot_text = static_cast<char*>(arena_push(e->scratch, 16, 1));
    int slot_len = std::snprintf(slot_text, 16, "%%v%u", rf.variable);
    Str slot = Str{slot_text, static_cast<u64>(slot_len)};
    bool by_reference = is_reference(s, var_type);
    QualType held = by_reference ? canonical_type(s, var_type).a : var_type;
    bool is_class = canonical_type(s, held).kind == TypeKind::Record;
    Val element = {};
    if (rf.star_fn == 0) {
        element.text = load(e, it).text;
        element.type = rf.element.type;
        element.scalar = scalar_of(s, rf.element.type);
        element.is_lvalue = true;
    } else {
        // (An object "*it" returns by value is the variable itself, where the variable is one of its class.)
        bool same = !by_reference && is_class && rf.element.category == kPrvalue && canonical(s, rf.element.type & ~kQualMask) == canonical(s, held & ~kQualMask);
        element = call_given(e, node, rf.star_fn, rf.star_inst, rf.element.type, &it, 1, same ? slot : Str{});
        if (e->why != nullptr) return;
        if (same) {
            flush_temps(e);
            push_clean(e, slot, held & ~kQualMask);
            element = Val{};
        }
    }
    if (element.text.len != 0) {
        if (by_reference) {
            if (element.is_lvalue) {
                Str address = reference_to(e, with_address(e, element), held);
                if (e->why != nullptr) return;
                ensure_block(e);
                putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(address), S(slot));
            } else if (element.scalar.kind != kNone && element.scalar.kind != kVoid && canonical_type(s, element.type).kind != TypeKind::Record &&
                       (canonical_type(s, var_type).kind == TypeKind::RValueRef || (qt_quals(canonical(s, held)) & kQualConst))) {
                // A number or a pointer "*it" returns, "for (const auto& Index : Indices)": the
                // reference is bound to a temporary of it, for the one pass.
                QualType referred = canonical(s, held) & ~kQualMask;
                u64 size = 0;
                u32 align = 0;
                Why size_why = Why::None;
                if (!sema_size_align(s, referred, &size, &align, &size_why) || size == 0) {
                    fail(e, "a range-based for's reference to a value that is not an object");
                    return;
                }
                Val value = convert(e, element, referred, false);
                if (e->why != nullptr) return;
                Str temporary = temp_slot(e, static_cast<u32>(size), align);
                store(e, value, temporary);
                ensure_block(e);
                putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(temporary), S(slot));
            } else {
                fail(e, "a range-based for's reference to a value that is not an object");
                return;
            }
        } else if (is_class) {
            // (A number or a pointer "*it" returns, "for (TWeakObjectPtr<AActor> A : FActorRange(W))":
            // given to the constructor chosen for it, below.)
            bool scalar_value = !element.is_lvalue && element.scalar.kind != kNone && element.scalar.kind != kVoid &&
                                canonical_type(s, element.type).kind != TypeKind::Record;
            if ((!element.is_lvalue && !scalar_value) || plain_layout(s, held) == nullptr) {
                fail(e, "a range-based for's variable of a class, from this");
                return;
            }
            u64 base_offset = 0;
            bool down = false;
            QualType from_class = canonical(s, element.type) & ~kQualMask;
            QualType to_class = canonical(s, held) & ~kQualMask;
            if (from_class != to_class && !(canonical_type(s, from_class).kind == TypeKind::Record && class_offset(s, from_class, to_class, &base_offset, &down) && !down)) {
                // An element of another kind: the variable made from it by the constructor
                // chosen for it, "for (FMemberUnpacked m : Word.Members)".
                Expr given = {};
                given.type = rf.element.type;
                given.category = scalar_value ? kPrvalue : kLvalue;
                // (Or what the element's conversion function to the class returns, where no
                // constructor takes the element but through that: [over.match.copy].)
                u32 converter_inst = 0;
                u32 converter = canonical_type(s, from_class).kind == TypeKind::Record ? class_conversion_to(s, from_class, to_class, &converter_inst, false) : 0;
                QualType target = converter != 0 ? conversion_target(s, converter, converter_inst) : 0;
                if (target != 0 && !is_reference(s, target) && (canonical(s, target) & ~kQualMask) == to_class && converts_itself(s, to_class, given)) {
                    call_given(e, node, converter, converter_inst, to_class, &element, 1, slot);
                } else {
                    OverloadResult r = resolve_constructor(s, to_class, &given, 1, true, false);
                    if (r.kind != Overload::Chosen || r.decl == 0 || r.implicit != 0) {
                        fail(e, "a range-based for's variable of a class made from another");
                        return;
                    }
                    e->call_given = &element;
                    e->call_given_count = 1;
                    emit_call(e, node, r.decl, r.inst, 0, false, nullptr, 0, false, slot);
                }
                if (e->why != nullptr) return;
                flush_temps(e);
                push_clean(e, slot, to_class);
            } else {
                Str from = reference_to(e, element, held);
                if (e->why != nullptr) return;
                copy_object(e, slot, from, held & ~kQualMask, false, 0);
                push_clean(e, slot, held & ~kQualMask);
            }
        } else {
            // (An object where the variable is a number or a pointer: what its conversion
            // function gives, "for (UObject* o : ArrayOfObjectPtrs)".)
            bool object = element.is_lvalue && element.scalar.kind == kNone && canonical_type(s, element.type).kind == TypeKind::Record;
            Val value = convert(e, object ? through_conversion(e, element, false) : element.is_lvalue ? load(e, element) : element, held & ~kQualMask, false);
            store(e, value, slot);
        }
        flush_temps(e);
    }
    if (e->why != nullptr) return;
    if (s->p->decls.data[rf.variable].kind == DeclKind::Decomposition) bind_names(e, rf.variable, node);
    if (e->why != nullptr) return;
    e->loop_clean[e->loop_depth] = alive;
    e->continue_clean[e->loop_depth] = alive;
    e->break_to[e->loop_depth] = done;
    e->continue_to[e->loop_depth++] = step;
    statement(e, rf.body);
    --e->loop_depth;
    if (!e->terminated) destroy_down_to(e, alive);
    e->clean_count = alive;
    begin_block(e, step);
    if (rf.next_fn == 0) {
        Val was = load(e, it);
        Str next = offset_address(e, was.text, step_bytes);
        putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(next), S(it.text));
    } else {
        Val ignored = call_given(e, node, rf.next_fn, rf.next_inst, rf.iterator, &it, 1, Str{});
        (void)ignored;
        flush_temps(e);
    }
    if (e->why != nullptr) return;
    if (!e->terminated) branch(e, top);
    begin_block(e, done);
}

// A GNU asm statement, "asm volatile("text" : outputs : inputs : clobbers)": LLVM's inline
// assembly with the same text ("%0" written "$0"), constraints and clobbers. Outputs and inputs
// are numbers or pointers; at most one output (with "+", also read: an input tied to it).
// Appends to a constraint string being built (bounded; a longer one is cut, and LLVM refuses it).
static u32 cons_add(char* buf, u32 len, const char* fmt, ...) {
    if (len >= 255) return len;
    va_list args;
    va_start(args, fmt);
    int added = std::vsnprintf(buf + len, 256 - len, fmt, args);
    va_end(args);
    return added < 0 ? len : len + static_cast<u32>(added) > 255 ? 255 : len + static_cast<u32>(added);
}

void gnu_asm(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 end = n.extra != 0 ? n.extra : static_cast<u32>(p->toks.count);
    u32 tok = n.tok + 1;
    while (kw_at(s, tok) == Kw::volatile_ || kw_at(s, tok) == Kw::inline_) ++tok;
    if (!tok_is(s, tok, Tok::LParen)) {
        fail(e, "assembly in braces");
        return;
    }
    ++tok;
    // The text: each string literal's characters, run together.
    u64 text_at = arena_pos(e->scratch);
    for (; tok < end && tok_at(s, tok).kind == Tok::StringLiteral; ++tok) {
        Temp temp = temp_begin(&s->scratch);
        Str spelled = pp_spelling(p->pp, &s->scratch, tok_at(s, tok));
        for (u64 i = 1; i + 1 < spelled.len; ++i) {
            char c = spelled.data[i];
            if (c == '\\' && i + 2 < spelled.len) {
                char x = spelled.data[++i];
                c = x == 'n' ? '\n' : x == 't' ? '\t' : x;
            }
            *static_cast<char*>(arena_push(e->scratch, 1, 1)) = c;
        }
        temp_end(temp);
    }
    Str text = Str{reinterpret_cast<const char*>(e->scratch->base) + text_at, arena_pos(e->scratch) - text_at};
    // The operands: their constraints, in order, outputs first; the expressions are the node's children.
    enum : u32 { kMaxOperands = 8 };
    Str constraints[kMaxOperands] = {};
    bool is_output[kMaxOperands] = {};
    u32 operand_count = 0;
    Str clobbers[16] = {};
    u32 clobber_count = 0;
    u32 section = 0;
    while (tok < end && !tok_is(s, tok, Tok::RParen)) {
        if (tok_is(s, tok, Tok::Colon) || tok_is(s, tok, Tok::ColonColon)) {
            section += tok_is(s, tok, Tok::ColonColon) ? 2 : 1;
            ++tok;
            continue;
        }
        if (tok_is(s, tok, Tok::Comma)) {
            ++tok;
            continue;
        }
        if (tok_is(s, tok, Tok::LSquare)) {
            fail(e, "assembly with named operands");
            return;
        }
        if (tok_at(s, tok).kind != Tok::StringLiteral || section == 0 || section > 3) {
            fail(e, "assembly written in a way not followed");
            return;
        }
        Str spelled = pp_spelling(p->pp, e->scratch, tok_at(s, tok));
        Str inner = spelled.len >= 2 ? Str{spelled.data + 1, spelled.len - 2} : Str{};
        ++tok;
        if (section == 3) {
            if (clobber_count == 16) {
                fail(e, "assembly with this many clobbers");
                return;
            }
            clobbers[clobber_count++] = inner;
            continue;
        }
        if (operand_count == kMaxOperands || !tok_is(s, tok, Tok::LParen)) {
            fail(e, "assembly with these operands");
            return;
        }
        // (Past the operand's expression, which the parser kept.)
        u32 depth = 0;
        for (; tok < end; ++tok) {
            if (tok_is(s, tok, Tok::LParen)) ++depth;
            if (tok_is(s, tok, Tok::RParen) && --depth == 0) {
                ++tok;
                break;
            }
        }
        constraints[operand_count] = inner;
        is_output[operand_count++] = section == 1;
    }
    u32 children[kMaxOperands] = {};
    u32 child_count = 0;
    for (u32 child = n.first; child != 0 && child_count < kMaxOperands; child = p->nodes.data[child].next) children[child_count++] = child;
    if (child_count != operand_count) {
        fail(e, "assembly whose operands are not all read");
        return;
    }
    // Constraints LLVM takes for each: an output "=r" (and "0" for one that is read too), an input
    // "r" (what may be a register or memory is given in a register here).
    char cbuf[256] = {};  // plain-data-ok: filled by the appends below
    u32 clen = 0;
    bool first = true;
    Val output = {};
    Str output_address = {};
    u32 outputs = 0;
    Val inputs[kMaxOperands + 1] = {};
    u32 input_count = 0;
    for (u32 i = 0; i < operand_count && e->why == nullptr; ++i) {
        Str c = constraints[i];
        bool plus = c.len != 0 && c.data[0] == '+';
        bool equal = c.len != 0 && c.data[0] == '=';
        Str letters = plus || equal ? Str{c.data + 1, c.len - 1} : c;
        while (letters.len != 0 && letters.data[0] == '&') letters = Str{letters.data + 1, letters.len - 1};
        bool reg = true;
        for (u64 k = 0; k < letters.len; ++k) {
            char l = letters.data[k];
            if (l != 'r' && l != 'm' && l != 'g' && l != 'q' && l != 'x' && l != 'i' && l != 'n') reg = false;
        }
        bool sse = letters.len == 1 && letters.data[0] == 'x';
        if (!reg || letters.len == 0) {
            fail(e, "assembly with a constraint not followed");
            return;
        }
        const char* code = sse ? "x" : (letters.len == 1 && (letters.data[0] == 'i' || letters.data[0] == 'n')) ? "i" : "r";
        if (is_output[i]) {
            if (outputs == 1) {
                fail(e, "assembly with more than one output");
                return;
            }
            Val place = expr(e, children[i]);
            if (e->why != nullptr) return;
            if (!place.is_lvalue || place.scalar.kind == kNone || place.scalar.kind == kVoid) {
                fail(e, "assembly whose output is not a number or a pointer");
                return;
            }
            output = place;
            output_address = place.text;
            ++outputs;
            clen = cons_add(cbuf, clen, "%s=%s", first ? "" : ",", sse ? "x" : "r");
            first = false;
            if (plus) {
                Val now = load(e, place);
                inputs[input_count++] = now;
            }
            continue;
        }
        Val value = rvalue(e, children[i]);
        if (e->why != nullptr) return;
        if (value.scalar.kind == kNone || value.scalar.kind == kVoid) {
            fail(e, "assembly whose input is not a number or a pointer");
            return;
        }
        inputs[input_count++] = value;
        clen = cons_add(cbuf, clen, "%s%s", first ? "" : ",", code);
        first = false;
    }
    if (e->why != nullptr) return;
    // The inputs of "+" outputs come after the others, tied to their output by its number.
    for (u32 i = 0; i < operand_count; ++i) {
        if (is_output[i] && constraints[i].len != 0 && constraints[i].data[0] == '+') clen = cons_add(cbuf, clen, ",0");
    }
    for (u32 i = 0; i < clobber_count; ++i) {
        Str c = clobbers[i];
        if (str_eq(c, str_lit("cc"))) continue;  // (the flags, clobbered always)
        clen = cons_add(cbuf, clen, "%s~{%.*s}", first ? "" : ",", S(c));
        first = false;
    }
    clen = cons_add(cbuf, clen, "%s~{dirflag},~{fpsr},~{flags}", first ? "" : ",");
    Str cons = Str{cbuf, clen};
    ensure_block(e);
    Str result = {};
    if (outputs == 1) {
        result = temp_name(e);
        putf(e->out, "  %.*s = call %s asm sideeffect \"", S(result), reg_type(output.scalar));
    } else {
        put(e->out, str_lit("  call void asm sideeffect \""));
    }
    for (u64 i = 0; i < text.len; ++i) {
        char c = text.data[i];
        if (c == '%' && i + 1 < text.len && text.data[i + 1] == '%') {
            put(e->out, str_lit("%"));
            ++i;
        } else if (c == '%') {
            put(e->out, str_lit("$"));
        } else if (c == '$') {
            put(e->out, str_lit("$$"));
        } else if (c >= 32 && c < 127 && c != '"' && c != '\\') {
            *static_cast<char*>(arena_push(e->out, 1, 1)) = c;
        } else {
            putf(e->out, "\\%02X", static_cast<unsigned>(static_cast<u8>(c)));
        }
    }
    putf(e->out, "\", \"%.*s\"(", S(cons));
    // Plain inputs first (in order), then the "+" output's value.
    bool comma = false;
    u32 tied_input = ~0u;
    {
        u32 at = 0;
        for (u32 i = 0; i < operand_count; ++i) {
            if (is_output[i] && constraints[i].len != 0 && constraints[i].data[0] == '+') tied_input = at++;
            else if (!is_output[i]) ++at;
        }
    }
    for (u32 k = 0; k < input_count; ++k) {
        if (k == tied_input) continue;
        putf(e->out, "%s%s %.*s", comma ? ", " : "", reg_type(inputs[k].scalar), S(inputs[k].text));
        comma = true;
    }
    if (tied_input != ~0u && tied_input < input_count) {
        putf(e->out, "%s%s %.*s", comma ? ", " : "", reg_type(inputs[tied_input].scalar), S(inputs[tied_input].text));
    }
    put(e->out, str_lit(")\n"));
    if (outputs == 1) {
        Val made = {};
        made.text = result;
        made.scalar = output.scalar;
        made.type = output.type;
        store(e, made, output_address);
    }
}

void statement_inner(Emit* e, u32 node) {
    if (e->why != nullptr || node == 0) return;
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::None:
        case NodeKind::Null: return;
        case NodeKind::Compound:
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) statement(e, child);
            return;
        case NodeKind::DeclStmt: declaration_statement(e, n); return;
        case NodeKind::RangeFor: range_for_statement(e, node); return;
        case NodeKind::If: {
            if (n.op != 0) {
                // Only the branch taken exists.
                u32 taken = 0;
                u32 init = 0;
                if (!decided_branch(e, node, &taken, &init)) {
                    fail(e, "an if constexpr whose condition has no value here");
                    return;
                }
                statement(e, init);
                statement(e, taken);
                return;
            }
            u32 kids[4] = {};
            u32 count = 0;
            for (u32 child = n.first; child != 0 && count < 4; child = p->nodes.data[child].next) kids[count++] = child;
            u32 at = 0;
            if (n.reserved & 1) statement(e, kids[at++]);
            if (count < at + 2) {
                fail(e, "an if statement of this form");
                return;
            }
            bool has_else = (n.reserved & 2) != 0 && count == at + 3;
            {
                // "if (std::is_constant_evaluated())": false in generated code, so only the other
                // branch is (what the first would call need not be typed: the standard library
                // makes objects there with std::construct_at).
                bool negated = false;
                if (constant_evaluated_test(s, kids[at], &negated)) {
                    if (negated) {
                        statement(e, kids[at + 1]);
                    } else if (has_else) {
                        statement(e, kids[at + 2]);
                    }
                    return;
                }
            }
            Str bit = p->nodes.data[kids[at]].kind == NodeKind::DeclStmt ? declared_condition(e, kids[at]) : full_condition(e, kids[at]);
            if (e->why != nullptr) return;
            u32 yes = e->labels++;
            u32 no = has_else ? e->labels++ : 0;
            u32 end = e->labels++;
            branch_if(e, bit, yes, has_else ? no : end);
            begin_block(e, yes);
            statement(e, kids[at + 1]);
            if (has_else) {
                if (!e->terminated) branch(e, end);
                begin_block(e, no);
                statement(e, kids[at + 2]);
            }
            begin_block(e, end);
            return;
        }
        case NodeKind::While: {
            if (n.first == 0 || n.first == n.last) {
                fail(e, "a while statement of this form");
                return;
            }
            if (e->loop_depth == 64) {
                fail(e, "loops nested this deep");
                return;
            }
            u32 top = e->labels++;
            u32 body = e->labels++;
            u32 end = e->labels++;
            begin_block(e, top);
            bool declares = p->nodes.data[n.first].kind == NodeKind::DeclStmt;
            u32 alive = e->clean_count;
            Str bit = declares ? declared_condition(e, n.first) : full_condition(e, n.first);
            if (e->why != nullptr) return;
            // "while (T x = init)": x is made anew each time round, and one with a destructor
            // is ended each time round too: when the condition is false, after the body, and on
            // break or continue.
            bool ended = declares && e->clean_count != alive;
            if (ended) {
                u32 out = e->labels++;
                branch_if(e, bit, body, out);
                begin_block(e, out);
                destroy_down_to(e, alive);
                branch(e, end);
            } else {
                branch_if(e, bit, body, end);
            }
            begin_block(e, body);
            e->loop_clean[e->loop_depth] = ended ? alive : e->clean_count;
            e->continue_clean[e->loop_depth] = ended ? alive : e->clean_count;
            e->break_to[e->loop_depth] = end;
            e->continue_to[e->loop_depth++] = top;
            statement(e, n.last);
            --e->loop_depth;
            if (!e->terminated) {
                if (ended) destroy_down_to(e, alive);
                branch(e, top);
            }
            begin_block(e, end);
            if (ended) e->clean_count = alive;
            return;
        }
        case NodeKind::Do: {
            if (n.first == 0 || n.first == n.last) {
                fail(e, "a do statement of this form");
                return;
            }
            if (e->loop_depth == 64) {
                fail(e, "loops nested this deep");
                return;
            }
            u32 body = e->labels++;
            u32 test = e->labels++;
            u32 end = e->labels++;
            begin_block(e, body);
            e->loop_clean[e->loop_depth] = e->clean_count;
            e->continue_clean[e->loop_depth] = e->clean_count;
            e->break_to[e->loop_depth] = end;
            e->continue_to[e->loop_depth++] = test;
            statement(e, n.first);
            --e->loop_depth;
            begin_block(e, test);
            Str bit = full_condition(e, n.last);
            if (e->why != nullptr) return;
            branch_if(e, bit, body, end);
            begin_block(e, end);
            return;
        }
        case NodeKind::For: {
            u32 kids[4] = {};
            u32 count = 0;
            for (u32 child = n.first; child != 0 && count < 4; child = p->nodes.data[child].next) kids[count++] = child;
            if (count != 4) {
                fail(e, "a for statement of this form");
                return;
            }
            if (e->loop_depth == 64) {
                fail(e, "loops nested this deep");
                return;
            }
            statement(e, kids[0]);
            u32 top = e->labels++;
            u32 body = e->labels++;
            u32 step = e->labels++;
            u32 end = e->labels++;
            begin_block(e, top);
            NodeKind test = p->nodes.data[kids[1]].kind;
            u32 alive = e->clean_count;
            bool ended = false;
            if (test == NodeKind::None || test == NodeKind::Null) {
                branch(e, body);
            } else {
                // "for (...; T x = init; ...)": x is made anew each time round, and one with a
                // destructor is ended each time round too: when the condition is false, after
                // the step (it is alive in it), and on break.
                bool declares = test == NodeKind::DeclStmt;
                Str bit = declares ? declared_condition(e, kids[1]) : full_condition(e, kids[1]);
                if (e->why != nullptr) return;
                ended = declares && e->clean_count != alive;
                if (ended) {
                    u32 out = e->labels++;
                    branch_if(e, bit, body, out);
                    begin_block(e, out);
                    destroy_down_to(e, alive);
                    branch(e, end);
                } else {
                    branch_if(e, bit, body, end);
                }
            }
            begin_block(e, body);
            e->loop_clean[e->loop_depth] = ended ? alive : e->clean_count;
            e->continue_clean[e->loop_depth] = e->clean_count;
            e->break_to[e->loop_depth] = end;
            e->continue_to[e->loop_depth++] = step;
            statement(e, kids[3]);
            --e->loop_depth;
            begin_block(e, step);
            statement(e, kids[2]);
            if (!e->terminated) {
                if (ended) destroy_down_to(e, alive);
                branch(e, top);
            }
            begin_block(e, end);
            if (ended) e->clean_count = alive;
            return;
        }
        case NodeKind::Return: {
            Scalar sc = scalar_of(s, e->result);
            if (e->is_constructor) {
                if (n.first != 0) {
                    fail(e, "a constructor that returns a value");
                    return;
                }
                Str self = this_pointer(e);
                leave(e);
                ensure_block(e);
                putf(e->out, "  ret ptr %.*s\n", S(self));
                e->terminated = true;
                return;
            }
            if (n.first == 0) {
                if (sc.kind != kVoid) {
                    fail(e, "a return without a value");
                    return;
                }
                leave(e);
                if (e->is_destructor) {
                    branch(e, e->epilogue);
                    return;
                }
                ensure_block(e);
                put(e->out, str_lit("  ret void\n"));
                e->terminated = true;
                return;
            }
            if (is_reference(s, e->result)) {
                Val object = with_address(e, expr(e, n.first));
                if (e->why != nullptr) return;
                // (A function, "F& pick() { return c ? f : g; }": its address, the value its name is.)
                if (!object.is_lvalue && object.scalar.kind == kPointer && canonical_type(s, canonical_type(s, e->result).a).kind == TypeKind::Function) object.is_lvalue = true;
                if (!object.is_lvalue) {
                    fail(e, "a reference returned to a temporary");
                    return;
                }
                Str bound = reference_to(e, object, canonical_type(s, e->result).a);
                if (e->why != nullptr) return;
                leave(e);
                ensure_block(e);
                putf(e->out, "  ret ptr %.*s\n", S(bound));
                e->terminated = true;
                return;
            }
            if (canonical_type(s, e->result).kind == TypeKind::Closure) {
                // A lambda's closure ("return (F&&)f;"): its bytes, where the caller said or as an
                // integer. (One that holds objects would be moved, which is not generated yet.)
                Passing pass = result_passing(e->m, s, e->result, e->this_class != 0);
                if (closure_with_objects(e->m, s, e->result) != nullptr || (pass.how != kPassAddress && pass.how != kPassCoerced)) {
                    fail(e, "a function that returns this type");
                    return;
                }
                Val from = expr(e, n.first);
                if (e->why != nullptr) return;
                if (!from.is_lvalue || canonical(s, from.type & ~kQualMask) != canonical(s, e->result & ~kQualMask)) {
                    fail(e, "a closure returned from another lambda's");
                    return;
                }
                Str into = pass.how == kPassAddress ? str_lit("%ret") : temp_slot(e, pass.size, pass.align);
                ensure_block(e);
                e->m->uses_memcpy = true;
                putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align %u %.*s, ptr align %u %.*s, i64 %u, i1 false)\n", pass.align, S(into), pass.align, S(from.text), pass.size);
                leave(e);
                ensure_block(e);
                if (pass.how == kPassAddress) {
                    put(e->out, str_lit("  ret void\n"));
                } else {
                    Str bits = temp_name(e);
                    putf(e->out, "  %.*s = load %s, ptr %.*s, align %u\n", S(bits), reg_type(pass.scalar), S(into), pass.align);
                    putf(e->out, "  ret %s %.*s\n", reg_type(pass.scalar), S(bits));
                }
                e->terminated = true;
                return;
            }
            if (canonical_type(s, e->result).kind == TypeKind::Record) {
                // An object: made where the caller said, or handed back as an integer.
                Passing pass = result_passing(s, e->result, e->this_class != 0);
                // (A local variable returned by its name is moved from.)
                e->typer.returned = n.first;
                if (pass.how == kPassAddress) {
                    object_into(e, n.first, str_lit("%ret"), e->result & ~kQualMask);
                    e->typer.returned = 0;
                    if (e->why != nullptr) return;
                    leave(e);
                    ensure_block(e);
                    put(e->out, str_lit("  ret void\n"));
                } else if (pass.how == kPassCoerced) {
                    Str slot = temp_slot(e, pass.size, pass.align);
                    object_into(e, n.first, slot, e->result & ~kQualMask);
                    e->typer.returned = 0;
                    if (e->why != nullptr) return;
                    leave(e);
                    ensure_block(e);
                    Str bits = temp_name(e);
                    putf(e->out, "  %.*s = load %s, ptr %.*s, align %u\n", S(bits), reg_type(pass.scalar), S(slot), pass.align);
                    putf(e->out, "  ret %s %.*s\n", reg_type(pass.scalar), S(bits));
                } else {
                    e->typer.returned = 0;
                    fail(e, "a function that returns this type");
                    return;
                }
                e->terminated = true;
                return;
            }
            Val value = rvalue_for(e, n.first, e->result & ~kQualMask);
            if (e->why != nullptr) return;
            if (sc.kind == kPair) {
                // A pointer to a member function of 16 bytes: stored where the caller said.
                Val made = convert(e, value, e->result & ~kQualMask, false);
                if (e->why != nullptr) return;
                store(e, made, str_lit("%ret"));
                leave(e);
                ensure_block(e);
                put(e->out, str_lit("  ret void\n"));
                e->terminated = true;
                return;
            }
            if (sc.kind == kVoid) {
                // "return f();" in a function that returns nothing.
                leave(e);
                ensure_block(e);
                put(e->out, str_lit("  ret void\n"));
                e->terminated = true;
                return;
            }
            Val made = convert(e, value, e->result & ~kQualMask, false);
            if (e->why != nullptr) return;
            leave(e);
            ensure_block(e);
            putf(e->out, "  ret %s %.*s\n", reg_type(sc), S(made.text));
            e->terminated = true;
            return;
        }
        case NodeKind::Break:
        case NodeKind::Continue:
            if (e->loop_depth == 0) {
                fail(e, "break or continue outside a loop");
                return;
            }
            if (n.kind == NodeKind::Continue && e->continue_to[e->loop_depth - 1] == kNoLabel) {
                fail(e, "continue outside a loop");
                return;
            }
            // What was made inside the loop (or the switch) and is still alive ends here.
            if (!e->terminated) destroy_down_to(e, n.kind == NodeKind::Break ? e->loop_clean[e->loop_depth - 1] : e->continue_clean[e->loop_depth - 1]);
            branch(e, n.kind == NodeKind::Break ? e->break_to[e->loop_depth - 1] : e->continue_to[e->loop_depth - 1]);
            return;
        case NodeKind::Switch: switch_statement(e, n); return;
        case NodeKind::Case:
        case NodeKind::Default: {
            // Its label was given when the switch began.
            u32 label = kNoLabel;
            for (u32 i = e->case_count; i-- > 0 && label == kNoLabel;) {
                if (e->case_nodes[i] == node) label = e->case_labels[i];
            }
            if (label == kNoLabel) {
                fail(e, "a case outside a switch");
                return;
            }
            begin_block(e, label);
            statement(e, n.last);
            return;
        }
        case NodeKind::Try: try_statement(e, node); return;
        case NodeKind::Label:
        case NodeKind::Goto: {
            // A goto leaves the statements it is in for one around them, or stays in its own:
            // what was declared since the label's place ends, as at a break. One that would
            // enter a statement, or pass a declaration of an object with a destructor going
            // forward, is not followed.
            if (n.kind == NodeKind::Goto && n.op != 0) {
                fail(e, "a goto to a computed place");
                return;
            }
            u32 name = p->toks.data[n.kind == NodeKind::Label ? n.tok : n.extra].ident;
            u32 at = 0;
            while (at < e->goto_count && e->goto_names[at] != name) ++at;
            bool is_new = at == e->goto_count;
            if (is_new) {
                if (at == 16) {
                    fail(e, "a function with this many labels");
                    return;
                }
                e->goto_names[at] = name;
                e->goto_labels[at] = e->labels++;
                ++e->goto_count;
            }
            u32 scope = e->scope_depth != 0 ? e->scope_ids[e->scope_depth - 1] : 0;
            // (Which of the objects alive was made last: the same one, and as many, is the same
            // objects.)
            u32 last = e->clean_count != 0 ? e->clean_made_as[e->clean_count - 1] : 0;
            if (n.kind == NodeKind::Label) {
                if (!is_new && (e->goto_placed[at] || e->goto_clean[at] != e->clean_count || e->goto_last[at] != last)) {
                    // (A goto forward was to here: the same objects must be alive here as there,
                    // into a statement too, "goto L; ... else { L: ... }", if what it passes
                    // has no destructor.)
                    fail(e, e->goto_placed[at] ? "a label met twice" : "a goto forward past what is declared");
                    return;
                }
                e->goto_placed[at] = true;
                e->goto_clean[at] = e->clean_count;
                e->goto_scope[at] = scope;
                e->goto_depth[at] = e->scope_depth < 16 ? e->scope_depth : 16;
                for (u32 i = 0; i < e->goto_depth[at]; ++i) {
                    e->goto_chain[at][i] = e->scope_ids[i];
                    e->goto_chain_clean[at][i] = e->scope_clean[i];
                }
                if (!e->terminated) branch(e, e->goto_labels[at]);
                begin_block(e, e->goto_labels[at]);
                statement(e, n.last);
                return;
            }
            if (!is_new && e->goto_placed[at]) {
                // Back to a label: the statement it is in must still be open.
                bool open = e->goto_scope[at] == 0;
                for (u32 i = 0; i < e->scope_depth && !open; ++i) open = e->scope_ids[i] == e->goto_scope[at];
                if (!open && e->scope_depth < 16 && e->goto_depth[at] < 16) {
                    // (Or back into a statement that has ended, where nothing declared in it
                    // was alive at the label: the statements both are in, and below them none.)
                    u32 common = 0;
                    while (common < e->goto_depth[at] && common < e->scope_depth && e->goto_chain[at][common] == e->scope_ids[common]) ++common;
                    open = common < e->goto_depth[at] && e->goto_chain_clean[at][common] == e->goto_clean[at];
                }
                if (!open || e->goto_clean[at] > e->clean_count) {
                    fail(e, "a goto into a statement");
                    return;
                }
                if (!e->terminated) destroy_down_to(e, e->goto_clean[at]);
            } else {
                // Forward out of statements to a label after them: what was declared in those
                // statements ends here. (The statement the label is in is the innermost one
                // around both.)
                u32 alive = e->clean_count;
                for (u32 i = e->scope_depth; i-- > 0;) {
                    if (has_label(p, e->scope_nodes[i], name, 0)) {
                        if (i + 1 < e->scope_depth) alive = e->scope_clean[i + 1];
                        break;
                    }
                }
                u32 alive_last = alive != 0 ? e->clean_made_as[alive - 1] : 0;
                if (!is_new && (e->goto_clean[at] != alive || e->goto_last[at] != alive_last)) {
                    fail(e, "gotos to one label from places with different objects alive");
                    return;
                }
                e->goto_clean[at] = alive;
                e->goto_last[at] = alive_last;
                if (!e->terminated) destroy_down_to(e, alive);
            }
            if (!e->terminated) branch(e, e->goto_labels[at]);
            return;
        }
        case NodeKind::CoReturn:
        case NodeKind::Handler:
        case NodeKind::SehTry: seh_try_statement(e, node); return;
        case NodeKind::SehLeave:
            if (e->seh_leave == 0) {
                fail(e, "a __leave outside a __try");
                return;
            }
            branch(e, e->seh_leave);
            return;
        case NodeKind::SehExcept:
        case NodeKind::SehFinally:
        case NodeKind::MsIfExists: fail(e, "a statement not generated yet"); return;
        case NodeKind::Asm: {
            // The one the compiler's headers have, __asm__ volatile("nop"): that instruction.
            u32 tok = n.tok + 1;
            while (kw_at(s, tok) == Kw::volatile_ || kw_at(s, tok) == Kw::inline_) ++tok;
            bool is_nop = tok_is(s, tok, Tok::LParen) && tok_at(s, tok + 1).kind == Tok::StringLiteral && tok_is(s, tok + 2, Tok::RParen);
            if (is_nop) {
                Temp temp = temp_begin(&s->scratch);
                is_nop = str_eq(pp_spelling(s->p->pp, &s->scratch, tok_at(s, tok + 1)), str_lit("\"nop\""));
                temp_end(temp);
            }
            if (!is_nop) {
                gnu_asm(e, node);
                return;
            }
            ensure_block(e);
            put(e->out, str_lit("  call void asm sideeffect \"nop\", \"~{dirflag},~{fpsr},~{flags}\"()\n"));
            return;
        }
        default: expr(e, node); return;  // an expression statement
    }
}

// Of an "if constexpr" or an "if consteval" at `node`: whether which branch is taken is known,
// and that branch (0 if it is the missing else). *init is the init-statement, or 0.
bool decided_branch(Emit* e, u32 node, u32* taken, u32* init) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 kids[4] = {};
    u32 count = 0;
    for (u32 child = n.first; child != 0 && count < 4; child = p->nodes.data[child].next) kids[count++] = child;
    *taken = 0;
    *init = 0;
    if (n.op == 2 || n.op == 3) {
        // Nothing generated is evaluated at compile time: "if consteval" takes its else.
        if (n.op == 3) *taken = count > 0 ? kids[0] : 0;
        if (n.op == 2) *taken = count > 1 ? kids[1] : 0;
        return true;
    }
    u32 at = 0;
    if (n.reserved & 1) *init = kids[at++];
    if (count < at + 2 || p->nodes.data[kids[at]].kind == NodeKind::DeclStmt) return false;
    Value value = {};
    Why why = Why::None;
    // (In a lambda with "auto" parameters, the condition may name them: "sizeof...(Values)".)
    u32 pushed = e->typer.auto_count != 0 || e->typer.auto_pack != 0 || e->typer.own_value_count != 0 ? bind_auto_subs(&e->typer) : 0;
    bool known = eval_node(s, kids[at], e->typer.env, &value, &why);
    if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
    if (!known) {
        // "requires { m.f(); }" naming what the body has: judged as the body types it.
        int holds = body_requires(&e->typer, kids[at]);
        if (holds < 0) return false;
        value.bits = static_cast<u64>(holds);
    }
    bool has_else = (n.reserved & 2) != 0 && count == at + 3;
    *taken = value.bits != 0 ? kids[at + 1] : has_else ? kids[at + 2] : 0;
    return true;
}

// The Case and Default statements of a switch's body, not those of a switch inside it: each
// gets a label, and a Case's value is written into the switch's list.
void collect_cases(Emit* e, u32 node, Scalar sc, u32* default_label, u32 depth) {
    if (e->why != nullptr || node == 0) return;
    const Parser* p = e->s->p;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Switch || n.kind == NodeKind::Lambda) return;
    if (depth > 400) {
        fail(e, "statements nested this deep");
        return;
    }
    if (n.kind == NodeKind::Case || n.kind == NodeKind::Default) {
        if (e->case_count == 1024) {
            fail(e, "a switch with this many cases");
            return;
        }
        u32 label = e->labels++;
        e->case_nodes[e->case_count] = node;
        e->case_labels[e->case_count++] = label;
        if (n.kind == NodeKind::Default) {
            *default_label = label;
        } else {
            if (n.op != 0) {
                fail(e, "a case that is a range");
                return;
            }
            Value value = {};
            Why why = Why::None;
            if (!eval_node(e->s, n.first, e->typer.env, &value, &why)) {
                fail(e, "a case whose value is not known here");
                return;
            }
            u64 bits = sc.bits == 64 ? value.bits : value.bits & ((1ull << sc.bits) - 1);
            putf(e->out, "    %s %llu, label %%L%u\n", reg_type(sc), static_cast<unsigned long long>(bits), label);
        }
        collect_cases(e, n.last, sc, default_label, depth + 1);  // "case 1: case 2: ..."
        return;
    }
    switch (n.kind) {
        case NodeKind::Compound: case NodeKind::If: case NodeKind::While: case NodeKind::Do: case NodeKind::For: case NodeKind::RangeFor:
        case NodeKind::Label: case NodeKind::Try: case NodeKind::Handler:
            break;
        default: return;  // an expression or a declaration: no statement inside
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) collect_cases(e, child, sc, default_label, depth + 1);
}

void switch_statement(Emit* e, const Node& n) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 subject = n.first;
    if (n.reserved & 1) {
        statement(e, subject);
        subject = subject != 0 ? p->nodes.data[subject].next : 0;
    }
    if (subject == 0 || subject == n.last) {
        fail(e, "a switch statement of this form");
        return;
    }
    if (e->loop_depth == 64) {
        fail(e, "loops nested this deep");
        return;
    }
    Val value = {};
    if (p->nodes.data[subject].kind == NodeKind::DeclStmt) {
        // "switch (T x = init)": x, a number or an enumerator, made first.
        const Node& declared = p->nodes.data[subject];
        u32 variable = 0;
        for (u32 decl = declared.ref; decl < declared.extra; ++decl) {
            const Decl& d = p->decls.data[decl];
            if (d.parent != declared.last) continue;
            if (d.kind != DeclKind::Var || variable != 0) {
                fail(e, "a condition that declares more than a variable");
                return;
            }
            variable = decl;
        }
        if (variable == 0 || has_specifier(s, variable, Kw::static_) || has_specifier(s, variable, Kw::thread_local_)) {
            fail(e, "a condition that declares more than a variable");
            return;
        }
        declaration_statement(e, declared);
        if (e->why != nullptr) return;
        value = local_value(e, variable, declared_type(e, variable));
        if (value.scalar.kind == kNone) {
            fail(e, "a switch on a variable of this type");
            return;
        }
        value = load(e, value);
    } else {
        value = rvalue(e, subject);
    }
    if (e->why != nullptr) return;
    Scalar sc = promoted(value.scalar);
    if (sc.kind != kInt) {
        fail(e, "a switch on this type");
        return;
    }
    Str operand = to_scalar(e, value, sc, false);
    if (e->why != nullptr) return;
    ensure_block(e);
    // "switch iN %x, label %default [ cases ]": the default's label is known only after the
    // cases are, so the list is written first and the line that begins it put before.
    u32 end = e->labels++;
    u32 default_label = end;
    u32 first_case = e->case_count;
    u64 list_at = arena_pos(e->out);
    collect_cases(e, n.last, sc, &default_label, 0);
    if (e->why != nullptr) return;
    u64 list_len = arena_pos(e->out) - list_at;
    char* list = static_cast<char*>(arena_push(e->scratch, list_len + 1, 1));
    std::memcpy(list, e->out->base + list_at, list_len);
    arena_reset_to(e->out, list_at);
    putf(e->out, "  switch %s %.*s, label %%L%u [\n", reg_type(sc), S(operand), default_label);
    put(e->out, Str{list, list_len});
    put(e->out, str_lit("  ]\n"));
    e->terminated = true;
    flush_temps(e);
    e->loop_clean[e->loop_depth] = e->clean_count;
    e->continue_clean[e->loop_depth] = e->loop_depth != 0 ? e->continue_clean[e->loop_depth - 1] : 0;
    e->break_to[e->loop_depth] = end;
    e->continue_to[e->loop_depth] = e->loop_depth != 0 ? e->continue_to[e->loop_depth - 1] : u32{kNoLabel};
    ++e->loop_depth;
    statement(e, n.last);
    --e->loop_depth;
    e->case_count = first_case;
    begin_block(e, end);
}

// The slots of the variables a body declares, however deep: all at the function's start,
// where LLVM makes registers of them.
void put_local_slots(Emit* e, u32 node, u32 depth) {
    if (e->why != nullptr || node == 0) return;
    if (depth > 400) {
        fail(e, "statements nested this deep");
        return;
    }
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda) return;  // its body's variables are its own function's
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 decl = n.ref; decl < n.extra && e->why == nullptr; ++decl) {
            const Decl& d = p->decls.data[decl];
            if ((d.kind != DeclKind::Var && d.kind != DeclKind::Decomposition && d.kind != DeclKind::Binding) || d.parent != n.last) continue;
            if (has_specifier(s, decl, Kw::static_) || has_specifier(s, decl, Kw::thread_local_) || has_specifier(s, decl, Kw::extern_)) continue;  // not in the frame
            e->at_tok = d.tok;  // (where a failure here is said to be)
            QualType type = declared_type(e, decl);
            if (type == 0 || is_unresolved(s, type)) {
                fail(e, "a local variable with no type");
                return;
            }
            put(e->out, str_lit("  "));
            put_slot(e, decl);
            put(e->out, str_lit(" = alloca "));
            u32 align = 8;
            u32 closure_bytes = 0;
            if (is_reference(s, type)) {
                put(e->out, str_lit("ptr"));
            } else if (canonical_type(s, type).kind == TypeKind::Closure) {
                // A variable that holds a lambda's closure: as large as what it captures.
                if (!closure_size(e, type, &closure_bytes, &align)) return;
                putf(e->out, "[%u x i8]", closure_bytes);
            } else if (u64 at = arena_pos(e->out); !put_object_type(s, e->out, type, &align)) {
                // (A class with a member that is a lambda's closure, "TPass<decltype(l)>": the
                // lambdas of the function laid out first, the class may be laid out then. Its
                // bytes, as LLVM is given no type for the closure.)
                arena_reset_to(e->out, at);
                Why why = Why::None;
                u64 size = 0;
                if (canonical_type(s, type).kind == TypeKind::Record && sema_size_align(s, type, &size, &align, &why)) {
                    putf(e->out, "[%llu x i8], align %u\n", static_cast<unsigned long long>(size), align);
                    debug_var(e, decl, type, 0, false);
                    continue;
                }
                if (!e->lambdas_prepared && canonical_type(s, type).kind == TypeKind::Record && !sema_size_align(s, type, &size, &align, &why) && why == Why::Closure) {
                    e->lambdas_prepared = true;
                    prepare_lambdas(e, e->body, 0);
                    if (e->why != nullptr) return;
                    if (sema_size_align(s, type, &size, &align, &why)) {
                        putf(e->out, "[%llu x i8], align %u\n", static_cast<unsigned long long>(size), align);
                        debug_var(e, decl, type, 0, false);
                        continue;
                    }
                }
                fail(e, "a local variable of this type");
                return;
            }
            putf(e->out, ", align %u\n", align);
            debug_var(e, decl, type, 0, false);
        }
        return;
    }
    if (n.kind == NodeKind::If && n.op != 0) {
        // Only the branch taken: the other may not even have types here.
        u32 taken = 0;
        u32 init = 0;
        if (!decided_branch(e, node, &taken, &init)) {
            if (n.tok != 0) e->at_tok = n.tok;
            fail(e, "an if constexpr whose condition has no value here");
            return;
        }
        put_local_slots(e, init, depth + 1);
        put_local_slots(e, taken, depth + 1);
        return;
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) put_local_slots(e, child, depth + 1);
}

// ---- functions and the module ----------------------------------------------------------------

// How a function or a variable is seen from other object files.
// Whether an instance's arguments name the closure of a lambda written in the initializer of
// a variable declared static, or an enum with no name: a type another object file may name too
// for another.
// Whether `fn` is a function of a namespace declared static: one another object file may have
// a function of the same name for, with other lambdas and classes in it.
static bool static_namespace_function(Sema* s, u32 fn) {
    const Parser* p = s->p;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function || p->scopes.data[p->decls.data[fn].scope].kind != ScopeKind::Namespace) return false;
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, fn, all, 16);
    for (u32 i = 0; i < count; ++i) {
        if (has_specifier(s, all[i], Kw::static_)) return true;
    }
    return has_specifier(s, fn, Kw::static_);
}

bool names_static_closure(Sema* s, u32 inst, u32 depth) {
    for (u32 i = inst; i != 0 && depth < 4; i = s->insts.data[i].parent) {
        const Inst& in = s->insts.data[i];
        for (u32 k = 0; k < in.arg_count + in.bind_count; ++k) {
            const TArg& arg = s->targs.data[k < in.arg_count ? in.first_arg + k : in.first_bind + (k - in.arg_count)];
            if (arg.kind != ArgKind::Type || arg.type == 0 || is_unresolved(s, arg.type)) continue;
            QualType t = canonical(s, arg.type);
            for (u32 steps = 0; steps < 8; ++steps) {
                const Type c = type_of(s, t);
                if (c.kind != TypeKind::Pointer && c.kind != TypeKind::LValueRef && c.kind != TypeKind::RValueRef) break;
                t = canonical(s, c.a);
            }
            const Type c = type_of(s, t);
            if (c.kind == TypeKind::Closure) {
                const u64* site = s->lambda_functions.find(c.a);
                u32 owner = site != nullptr ? static_cast<u32>(*site & 0xFFFFFFFFu) : 0;
                if (owner != 0 && s->p->decls.data[owner].kind == DeclKind::Var && has_specifier(s, owner, Kw::static_)) return true;
                // (Or a lambda in a static function: the same name in another object file is another.)
                if (static_namespace_function(s, owner)) return true;
            } else if (c.kind == TypeKind::Record && (s->p->decls.data[c.a].flags & kDeclLocal)) {
                // A class declared in a static function, likewise.
                u32 fn = s->p->decls.data[c.a].parent;
                for (u32 steps = 0; fn != 0 && s->p->decls.data[fn].kind != DeclKind::Function && steps < 64; ++steps) fn = s->p->decls.data[fn].parent;
                if (static_namespace_function(s, fn)) return true;
                if (c.d != 0 && names_static_closure(s, c.d, depth + 1)) return true;
            } else if (c.kind == TypeKind::Enum && s->p->decls.data[c.a].name == 0 && !(s->p->decls.data[c.a].flags & kDeclTypedefName)) {
                return true;  // (an enum with no name, which another object file names alike for another: clang's too)
            } else if (c.kind == TypeKind::Record && c.d != 0 && names_static_closure(s, c.d, depth + 1)) {
                return true;
            }
        }
    }
    return false;
}

// Whether class `decl` of instance `inst` is this object file's alone: an instance for a lambda
// or class of a static function or variable, or a class declared in a static function. Its
// tables and the functions only they name are internal, as its member functions are.
static bool object_file_class(Sema* s, u32 decl, u32 inst) {
    if (inst != 0 && names_static_closure(s, inst, 0)) return true;
    if (decl == 0 || !(s->p->decls.data[decl].flags & kDeclLocal)) return false;
    u32 fn = s->p->decls.data[decl].parent;
    for (u32 steps = 0; fn != 0 && s->p->decls.data[fn].kind != DeclKind::Function && steps < 64; ++steps) fn = s->p->decls.data[fn].parent;
    return static_namespace_function(s, fn);
}

// Whether a function or variable is inline: said so ("inline", or "__forceinline" for a
// function), or a function defined where a class befriends it, which is inline without saying.
// Any declaration of it may say so: "inline void f();" in a class, defined after it without.
static bool declared_inline(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Function && (d.flags & kDeclFriend) && (d.flags & kDeclDefinition)) return true;
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        if (has_specifier(s, all[i], Kw::inline_) || (d.kind == DeclKind::Function && (has_specifier(s, all[i], Kw::forceinline) || has_specifier(s, all[i], Kw::consteval_)))) {
            return true;
        }
    }
    return false;
}

static const char* plain_linkage_of(Sema* s, u32 decl, u32 inst, bool is_function, bool* comdat) {
    *comdat = false;
    const Decl& d = s->p->decls.data[decl];
    // (Of a static variable's lambda: this object file's alone.)
    if (inst != 0 && names_static_closure(s, inst, 0)) return "internal ";
    // (A specialization written in its class, as MSVC allows, is defined there: inline.)
    const bool in_class = s->p->scopes.data[d.scope].kind == ScopeKind::Class && d.parent == s->p->scopes.data[d.scope].owner;
    if (inst != 0 && is_function && ((d.flags & kDeclSpecialization) || specialized_member_inst(s, decl) == inst) && !declared_inline(s, decl) &&
        !in_class && !has_specifier(s, decl, Kw::constexpr_)) {
        // A function template's instance the program specializes itself, or a member of a
        // class template's instance that it defines for that instance, is a function like
        // any other: this object file's, unless it is inline.
        return "dso_local ";
    }
    if (inst != 0) {
        // In a template's instance: whichever object files make it, the program keeps one.
        *comdat = true;
        return "linkonce_odr dso_local ";
    }
    const Scope& scope = s->p->scopes.data[d.scope];
    if (scope.kind == ScopeKind::Class) {
        // A member function: one for the program, and inline if it is defined in its class.
        if (is_function && (d.parent == scope.owner || declared_inline(s, decl) || has_specifier(s, decl, Kw::constexpr_))) {
            *comdat = true;
            return "linkonce_odr dso_local ";
        }
        return "dso_local ";
    }
    if (has_specifier(s, decl, Kw::static_)) return "internal ";
    // (An operator== declared "= default" in its class, a friend: inline, as one defined there is.)
    if (is_function && (d.flags & kDeclFriend) && defaulted_special(s, decl) != 0) {
        *comdat = true;
        return "linkonce_odr dso_local ";
    }
    if (!is_function) {
        // A variable: an inline one is each object file's, kept once by the program; a const one
        // that is not declared extern is this object file's own.
        if (declared_inline(s, decl)) {
            *comdat = true;
            return "linkonce_odr dso_local ";
        }
        QualType type = decl_type(s, decl, 0);
        // (An array is const where its elements are.)
        u32 quals = type != 0 && !is_unresolved(s, type) ? qt_quals(canonical(s, type)) : 0;
        QualType at = type;
        for (u32 steps = 0; quals == 0 && at != 0 && !is_unresolved(s, at) && canonical_type(s, at).kind == TypeKind::Array && steps < 8; ++steps) {
            at = canonical_type(s, at).a;
            quals = qt_quals(canonical(s, at));
        }
        if ((quals & kQualConst) && !variable_is_extern(s, decl)) return "internal ";
    }
    if (is_function && (declared_inline(s, decl) || has_specifier(s, decl, Kw::constexpr_))) {
        *comdat = true;
        return "linkonce_odr dso_local ";
    }
    return "dso_local ";
}

// How other object files see a function or variable (see plain_linkage_of), and whether the
// DLL exports it: "__declspec(dllexport)" on it or on its class. One exported that every object
// file could define (an inline function) is kept even where nothing here uses it, as clang
// does: weak_odr. A variable that says "__declspec(selectany)" is one that every object file
// defines and the program keeps once.
const char* linkage_of(Sema* s, u32 decl, u32 inst, bool is_function, bool* comdat) {
    const char* plain = plain_linkage_of(s, decl, inst, is_function, comdat);
    // (A member of a class template's instance that an exported class derives from is exported
    // with it.)
    if (inst != 0 && is_function && plain[0] == 'l' && sema_exported_base(s, inst)) return "weak_odr dso_local dllexport ";
    // (A function template's explicit specialization is a function of its own, exported as one
    // where it is declared so.)
    bool specialization = inst != 0 && is_function && (s->p->decls.data[decl].flags & kDeclSpecialization) != 0;
    if ((inst != 0 && !specialization) || plain[0] == 'i') return plain;
    bool exported = sema_declspec(s, decl, str_lit("dllexport"));
    if (!is_function && s->p->scopes.data[s->p->decls.data[decl].scope].kind != ScopeKind::Class && sema_declspec(s, decl, str_lit("selectany"))) {
        *comdat = true;
        return exported ? "weak_odr dso_local dllexport " : "weak_odr dso_local ";
    }
    if (!exported) return plain;
    return plain[0] == 'l' ? "weak_odr dso_local dllexport " : "dso_local dllexport ";
}

// A constructor's initializers for the members of an object of `layout`'s class, which is at
// byte `base` of the object being made (itself, or an unnamed struct or union inside it, whose
// members are named as the class's own): each member in order, from the initializer written
// for it in `body`, or its own default one. *used counts the initializers followed.
// The constructor's initializer in `body` written for member `field` (of an unnamed struct or
// union too, which the parser does not find, by its name), or 0.
static u32 member_initializer(Sema* s, u32 body, u32 field) {
    const Parser* p = s->p;
    const Decl& fd = p->decls.data[field];
    for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
        const Node& written = p->nodes.data[child];
        if (written.kind != NodeKind::MemInit) continue;
        const PpToken& name = tok_at(s, written.tok);
        // (The parser may have found something else of that name: a parameter named as the
        // member is, "Data(Data)", or something outside the class.)
        bool unfound = written.ref == 0 || p->decls.data[written.ref].kind != DeclKind::Field;
        bool by_name = unfound && name.kind == Tok::Identifier && name.ident == fd.name && written.extra == written.tok + 1;
        if (written.ref == field || by_name) return child;
    }
    return 0;
}

// Whether the constructor's initializers in `body` give a member of `layout`'s class, or of an
// unnamed struct or union in it, a value.
static bool members_given(Sema* s, u32 body, const RecordLayout* layout, u32 depth) {
    const Parser* p = s->p;
    for (u32 i = 0; i < layout->field_count && depth < 8; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        const Decl& fd = p->decls.data[field];
        if (fd.kind == DeclKind::Class) {
            Why why = Why::None;
            const RecordLayout* inner = layout_of(s, field, layout->inst, &why);
            if (inner != nullptr && members_given(s, body, inner, depth + 1)) return true;
            continue;
        }
        if (fd.kind == DeclKind::Field && member_initializer(s, body, field) != 0) return true;
    }
    return false;
}

void init_members(Emit* e, u32 body, const RecordLayout* layout, u64 base, u32* used, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (depth > 8) {
        fail(e, "members nested too deep");
        return;
    }
    Str self = this_pointer(e);
    bool in_union = (layout->flags & kLayoutUnion) != 0;
    // (A union one of whose members the constructor gives a value to, "X(0)" where X is in an
    // unnamed struct in it, makes that one alone: another's own initializer is not used.)
    bool union_given = in_union && members_given(s, body, layout, depth);
    // What an initializer gives: "m{a, b}" its list, "m(a, b)" itself, whose children are the
    // arguments.
    auto list_of = [&](u32 mi) -> u32 {
        if (mi == 0) return 0;
        u32 first = p->nodes.data[mi].first;
        return first != 0 && p->nodes.data[first].kind == NodeKind::InitList && p->nodes.data[first].next == 0 ? first : mi;
    };
    for (u32 i = 0; i < layout->field_count && e->why == nullptr; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        const Decl& fd = p->decls.data[field];
        if (fd.kind == DeclKind::Class) {
            // An unnamed struct or union: its members.
            Why why = Why::None;
            const RecordLayout* inner = layout_of(s, field, layout->inst, &why);
            u64 inner_bits = s->field_offsets.data[layout->first_field + i];
            if (inner == nullptr || inner_bits % 8 != 0) {
                fail(e, "a member whose place is not known");
                return;
            }
            init_members(e, body, inner, base + inner_bits / 8, used, depth + 1);
            continue;
        }
        if (fd.kind != DeclKind::Field) continue;
        // The initializer written for it: by the declaration the parser found, or, for a
        // member of an unnamed struct or union, which it does not find, by its name.
        u32 mi = 0;
        for (u32 child = p->nodes.data[body].first; child != 0 && mi == 0; child = p->nodes.data[child].next) {
            const Node& written = p->nodes.data[child];
            if (written.kind != NodeKind::MemInit) continue;
            const PpToken& name = tok_at(s, written.tok);
            // (The parser may have found something else of that name: a parameter named as the
            // member is, "Data(Data)", or something outside the class.)
            bool unfound = written.ref == 0 || p->decls.data[written.ref].kind != DeclKind::Field;
            bool by_name = unfound && name.kind == Tok::Identifier && name.ident == fd.name && written.extra == written.tok + 1;
            if (written.ref == field || by_name) mi = child;
        }
        u64 bits = s->field_offsets.data[layout->first_field + i];
        QualType field_type = decl_type(s, field, layout->inst);
        if (field_type == 0 || is_unresolved(s, field_type)) {
            fail(e, "a member with no type");
            return;
        }
        TypeKind kind = canonical_type(s, field_type).kind;
        u32 init = mi != 0 ? list_of(mi) : fd.init;
        if (union_given && mi == 0) init = 0;
        // (Of the members of a union, only the one that is given a value is made.)
        if (in_union && init == 0) continue;
        if (mi != 0) ++*used;
        if (init == 0 && kind == TypeKind::Array) {
            // An array of objects: each made as one declared alone would be.
            default_member(e, layout, i, offset_address(e, self, base));
            continue;
        }
        if (init == 0 && kind != TypeKind::Record) continue;
        Str address = offset_address(e, self, base + bits / 8);
        if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) {
            bind_member(e, field_type, init, address);
            continue;
        }
        if (kind == TypeKind::Record) {
            NodeKind init_kind = init != 0 ? p->nodes.data[init].kind : NodeKind::None;
            bool direct = init_kind == NodeKind::ParenInit || init_kind == NodeKind::InitList || init_kind == NodeKind::MemInit;
            construct_into(e, field_type & ~kQualMask, init, direct, address);
            continue;
        }
        const Node& in = p->nodes.data[init];
        if (kind == TypeKind::Array) {
            // ("Pad()": nothing in the parentheses, zeros.)
            bool empty = (in.kind == NodeKind::MemInit || in.kind == NodeKind::ParenInit) && in.first == 0;
            if (in.kind != NodeKind::InitList && !empty) {
                fail(e, "an array member with an initializer that is not a list");
                return;
            }
            array_into(e, init, address, field_type);
            continue;
        }
        if (kind == TypeKind::Closure) {
            closure_into(e, init, address, field_type);
            continue;
        }
        Scalar sc = scalar_of(s, field_type);
        if (sc.kind == kNone || sc.kind == kVoid || is_reference(s, field_type)) {
            fail(e, "a member of this type with an initializer");
            return;
        }
        u32 value_node = init;
        if (sc.kind == kVector && in.first != in.last && (in.kind == NodeKind::InitList || in.kind == NodeKind::MemInit)) {
            // A vector from its elements, "m{a, b, c, d}".
            store(e, vector_from_list(e, field_type, init), address);
            continue;
        }
        if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit || in.kind == NodeKind::MemInit) {
            if (in.first != in.last) {
                fail(e, "a member with more than one initializer");
                return;
            }
            value_node = in.first;
            // "m(args...)" where the pack has nothing here: "m()", zero.
            PackUse use = {};
            if (value_node != 0 && p->nodes.data[value_node].kind == NodeKind::Pack && body_pack_use(&e->typer, value_node, &use) && use.count == 0) value_node = 0;
        }
        // ("m(std::forward<A>(a)...)" with a pack of no elements: as "m()", zero.)
        if (value_node != 0 && p->nodes.data[value_node].kind == NodeKind::Pack) {
            PackUse use = {};
            if (body_pack_use(&e->typer, value_node, &use) && use.count == 0) value_node = 0;
        }
        Val value = {};
        if (value_node == 0) {
            value.scalar = sc;
            value.text = zero_text(s, field_type, sc);
        } else {
            value = convert(e, rvalue_for(e, value_node, field_type & ~kQualMask), field_type & ~kQualMask, false);
        }
        store_member(e, value, address, layout, field, bits);
    }
}

// What a constructor does before its body: each base, then each member in the order they are
// declared, is made from its initializer in the constructor's list, or else as a member with
// no constructor called for its class is (default_into).
void member_initializers(Emit* e, u32 fn) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (e->why != nullptr) return;
    const RecordLayout* layout = plain_layout(s, e->this_class);
    if (layout == nullptr) {
        fail(e, "a constructor of a class that is not plain");
        return;
    }
    u32 body = p->decls.data[fn].init;
    Str self = this_pointer(e);
    // The initializer written for declaration `named` (a field, or a base's class), or 0.
    u32 base_inst = 0;  // for a base: the instance the base is
    PackUse expansion = {};  // of an initializer that is one for each of several bases
    bool expanded = false;
    auto written = [&](u32 named, bool is_base) -> u32 {
        expanded = false;
        for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
            const Node& mi = p->nodes.data[child];
            if (mi.kind != NodeKind::MemInit) continue;
            if (!is_base && mi.ref == named) return child;
            if (!is_base) continue;
            if (mi.ref != 0 && p->decls.data[mi.ref].kind == DeclKind::Field) continue;
            // A base is named by its class, however the name was found: by the class's name,
            // which is the last of a qualified one's, "UE::Math::TVector<T>(args)".
            u32 name_tok = mi.tok;
            while (name_tok + 2 < mi.extra && tok_at(s, name_tok).kind == Tok::Identifier && tok_is(s, name_tok + 1, Tok::ColonColon)) name_tok += 2;
            const PpToken& name = tok_at(s, name_tok);
            bool same_name = name.kind == Tok::Identifier && name.ident == p->decls.data[named].name && mi.extra == name_tok + 1;
            if (same_name || (mi.ref != 0 && tag_key(s, mi.ref) == tag_key(s, named))) return child;
            if (name.kind == Tok::Identifier && name.ident == p->decls.data[named].name && tok_is(s, name_tok + 1, Tok::Less)) {
                // By a template's name and arguments, "TBase<false>(args)": the base that is
                // an instance of that template, if only one base goes by the name.
                u32 so_named = 0;
                for (u32 k = 0; k + layout->vbase_count < layout->base_count; ++k) {
                    so_named += p->decls.data[s->bases.data[layout->first_base + k].decl].name == name.ident;
                }
                u32 close = skip_template_args(s, name_tok + 1);
                // "TBase<Ts>(args)...": one for each of the bases that go by the name, in
                // their order (one base too, whose arguments are then the packs' one element).
                if (close != 0 && close == mi.extra && body_initializer_packs(&e->typer, child, &expansion) && expansion.count == so_named) {
                    expanded = true;
                    return child;
                }
                if (so_named == 1 && close != 0 && close == mi.extra) return child;
            }
            if (mi.ref != 0 && p->decls.data[mi.ref].kind == DeclKind::Typedef && mi.extra == mi.tok + 1) {
                // By a typedef of the base, "Super(args)".
                QualType meant = decl_type(s, mi.ref, class_instance(s, e->inst));
                const Type mc = meant != 0 && !is_unresolved(s, meant) ? canonical_type(s, meant) : Type{};
                if (mc.kind == TypeKind::Record && tag_key(s, mc.a) == tag_key(s, named) && mc.d == base_inst) return child;
            }
            {
                // By any other name that means the base here: a parameter of the class's
                // template, "Deleter()", or an alias template with its arguments.
                QualType meant = read_type_id(s, mi.tok, mi.extra, e->typer.env);
                const Type mc = meant != 0 && !is_unresolved(s, meant) ? canonical_type(s, meant) : Type{};
                if (mc.kind == TypeKind::Record && tag_key(s, mc.a) == tag_key(s, named) && mc.d == base_inst) return child;
            }
        }
        return 0;
    };
    // What an initializer gives: "m{a, b}" its list, "m(a, b)" itself, whose children are the
    // arguments.
    auto list_of = [&](u32 mi) -> u32 {
        if (mi == 0) return 0;
        u32 first = p->nodes.data[mi].first;
        return first != 0 && p->nodes.data[first].kind == NodeKind::InitList && p->nodes.data[first].next == 0 ? first : mi;
    };
    // A constructor that hands the whole object to another of the class's constructors,
    // ": T(args)": that one is called, and makes everything.
    for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
        const Node& mi = p->nodes.data[child];
        if (mi.kind != NodeKind::MemInit) continue;
        u32 own = layout->name_decl != 0 ? layout->name_decl : layout->decl;
        const PpToken& name = tok_at(s, mi.tok);
        bool by_class = mi.ref != 0 && p->decls.data[mi.ref].kind == DeclKind::Class && tag_key(s, mi.ref) == tag_key(s, own);
        bool whole_name = mi.extra == mi.tok + 1;
        if (!whole_name && tok_is(s, mi.tok + 1, Tok::Less)) {
            // "TVector2<T>(args)" in TVector2's own constructor, where no base goes by that name.
            u32 close = skip_template_args(s, mi.tok + 1);
            whole_name = close != 0 && close == mi.extra;
            for (u32 k = 0; k < layout->base_count && whole_name; ++k) {
                whole_name = name.kind != Tok::Identifier || p->decls.data[s->bases.data[layout->first_base + k].decl].name != name.ident;
            }
        }
        bool by_name = name.kind == Tok::Identifier && name.ident == p->decls.data[own].name && whole_name &&
                       (mi.ref == 0 || p->decls.data[mi.ref].kind != DeclKind::Field);
        if (!by_class && !by_name) continue;
        if (layout->vbase_count != 0) return fail(e, "a constructor that hands the object to another, of a class with virtual bases"), void();
        construct_into(e, e->this_class & ~kQualMask, list_of(child), true, self);
        return;
    }
    u32 used = 0;
    if (layout->vbase_count != 0) {
        // The virtual bases, if the constructor makes the whole object (an abstract class's
        // never does): the vbptrs, then each base from its initializer here if one is written.
        const RecordLayout* order[32] = {};
        u32 vbases = 0;
        if (!collect_vbases(s, layout, order, &vbases, 32, 0)) return fail(e, "an object with more virtual bases than are followed"), void();
        bool abstract = class_abstract(s, layout);
        u32 rest = 0;
        if (!abstract) {
            ensure_block(e);
            Str whole = temp_name(e);
            putf(e->out, "  %.*s = icmp ne i32 %%is_most_derived, 0\n", S(whole));
            u32 make = e->labels++;
            rest = e->labels++;
            branch_if(e, whole, make, rest);
            begin_block(e, make);
            store_vbptrs(e, self, layout);
        }
        for (u32 k = 0; k < vbases && e->why == nullptr; ++k) {
            const BasePlace* base = vbase_entry(s, layout, order[k]);
            if (base == nullptr) return fail(e, "a virtual base whose place is not known"), void();
            base_inst = base->inst;
            u32 mi = written(base->decl, true);
            if (mi != 0) ++used;
            if (abstract) continue;
            e->part = true;
            construct_into(e, layout_type(s, order[k]), list_of(mi), true, offset_address(e, self, base->offset));
            layout = plain_layout(s, e->this_class);
        }
        if (!abstract && e->why == nullptr) {
            branch(e, rest);
            begin_block(e, rest);
        }
    }
    for (u32 i = 0; i + layout->vbase_count < layout->base_count && e->why == nullptr; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        base_inst = base.inst;
        u32 mi = written(base.decl, true);
        // Which of the bases of its name this one is, for an initializer that is one for each.
        u32 element = 0;
        for (u32 k = 0; k < i && mi != 0 && expanded; ++k) {
            element += p->decls.data[s->bases.data[layout->first_base + k].decl].name == p->decls.data[base.decl].name;
        }
        if (mi != 0 && element == 0) ++used;
        Why base_why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
        if (bl == nullptr) {
            fail(e, "a base whose layout is not known");
            return;
        }
        bool one_of_many = mi != 0 && expanded;
        PackUse use = expansion;
        u32 pack_before = one_of_many ? body_pack_begin(&e->typer, use, element) : 0;
        e->part = true;
        construct_into(e, layout_type(s, bl), list_of(mi), true, offset_address(e, self, base.offset));
        if (one_of_many) body_pack_end(&e->typer, use, pack_before);
        layout = plain_layout(s, e->this_class);
    }
    store_table(e, self, layout);
    init_members(e, body, layout, 0, &used, 0);
    // An initializer that names neither a base nor a member here (the class itself, a member
    // of an unnamed union) is not followed. (One for each of several bases, "TBase<Ts>(args)...",
    // where the packs have no elements, names none and needs none.)
    u32 total = 0;
    for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
        if (p->nodes.data[child].kind != NodeKind::MemInit) continue;
        PackUse none = {};
        if (body_initializer_packs(&e->typer, child, &none) && none.count == 0) continue;
        ++total;
    }
    if (e->why == nullptr && total != used) fail(e, "a member initializer for something that is not a base or a member of the class");
}

// ---- lambdas ---------------------------------------------------------------------------------
//
// A lambda is a closure object and a function. The object holds what the lambda captures: for a
// variable captured by reference its address, for one captured by copy the copy, and the
// enclosing function's "this" if it has one. Its layout is this module's own business: nothing
// outside the module is given a closure, and the function has a name only the module uses
// ("lambda.<number>", internal). The function takes the closure's address first; in its body a
// captured variable is reached through a slot that holds its address.

void capture_decl(Emit* e, u32 lambda, u32 decl, u32 first, u32 depth);

// What the capture list of the lambda at `node` names, in order, is captured first: clang lays
// out a closure so, and one named there is captured whether or not its body uses it. (Of a
// lambda inside `lambda`, captured from around `lambda` too.)
void list_captures(Emit* e, u32 lambda, u32 node, u32 first, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 square = 0;
    for (u32 tok = n.tok + 1, steps = 0; steps < 512 && e->why == nullptr; ++tok, ++steps) {
        Tok kind = tok_at(s, tok).kind;
        if (square == 0 && kind == Tok::RSquare) break;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++square;
        if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) --square;
        if (square != 0 || kind != Tok::Identifier || p->tok_ref.data[tok] == 0) continue;
        bool starts = tok == n.tok + 1 || tok_is(s, tok - 1, Tok::Comma) || (tok_is(s, tok - 1, Tok::Amp) && (tok == n.tok + 2 || tok_is(s, tok - 2, Tok::Comma)));
        if (starts) capture_decl(e, lambda, p->tok_ref.data[tok], first, depth);
    }
}

// The variables the lambda at `lambda` names from around it, found in its body (and in the
// bodies of the lambdas inside it, which capture from it what they capture from further out).
void find_captures(Emit* e, u32 lambda, u32 node, u32 first, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (e->why != nullptr || node == 0) return;
    if (depth > 400) {
        fail(e, "statements nested this deep");
        return;
    }
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda) list_captures(e, lambda, node, first, depth);
    if (n.kind == NodeKind::Name && n.ref != 0) {
        capture_decl(e, lambda, n.ref, first, depth);
        return;
    }
    if (n.kind == NodeKind::DeclStmt) {
        // The variables it declares: what their initializers name.
        for (u32 decl = n.ref; decl < n.extra && e->why == nullptr; ++decl) {
            const Decl& d = p->decls.data[decl];
            if (d.kind == DeclKind::Var && d.init != 0) find_captures(e, lambda, d.init, first, depth + 1);
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) find_captures(e, lambda, child, first, depth + 1);
}

// Declaration `decl`, named in the lambda at `lambda` (in its body or capture list): captured,
// if it is a variable from around the lambda.
void capture_decl(Emit* e, u32 lambda, u32 decl, u32 first, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    {
        const Decl& d = p->decls.data[decl];
        const Node& ln = p->nodes.data[lambda];
        u32 body_tok = p->nodes.data[ln.last].tok;
        // (A structured binding is captured as a reference to what it names would be, C++20.)
        if (d.kind != DeclKind::Var && d.kind != DeclKind::Param && !(d.kind == DeclKind::Binding && (d.flags & kDeclLocal))) return;
        bool is_init = d.kind == DeclKind::Var && d.tok > ln.tok && d.tok < body_tok && body_is_init_capture(s, decl);
        if (!is_init) {
            if (d.tok >= body_tok && d.kind == DeclKind::Var && d.init != 0 && body_is_init_capture(s, decl)) {
                // A capture with an initializer of a lambda inside this one: the initializer is
                // read in this lambda's body, and what it names from further out is captured.
                find_captures(e, lambda, d.init, first, depth + 1);
                return;
            }
            if (d.tok >= ln.tok) return;  // declared inside the lambda
            if (d.kind == DeclKind::Var && !(d.flags & kDeclLocal)) return;
            if (has_specifier(s, decl, Kw::static_) || has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::thread_local_)) return;
            // (A constexpr number is its value where it is named: not captured.)
            if (d.kind == DeclKind::Var && has_specifier(s, decl, Kw::constexpr_)) {
                Scalar sc = scalar_of(s, declared_type(e, decl));
                if (sc.kind == kInt || sc.kind == kBool) return;
            }
        }
        if (!is_init && d.kind == DeclKind::Param && (d.flags & kDeclPack)) {
            // The enclosing function's parameter pack, "[&Args...]": each element, as a
            // variable of its own.
            if (decl != e->pack_param) {
                fail(e, "a lambda that captures a parameter pack whose elements are not known");
                return;
            }
            for (u32 i = first; i < e->m->captures.count; ++i) {
                if (e->m->captures.data[i].decl == decl) return;
            }
            bool by_ref = body_capture_mode(s, lambda, d.name) == 2;
            for (u32 k = 0; k < e->pack_count; ++k) {
                QualType type = s->type_lists.data[e->pack_type_at + k];
                if (type == 0 || is_unresolved(s, type)) {
                    fail(e, "a lambda that captures a variable with no type");
                    return;
                }
                if (is_reference(s, type)) type = canonical_type(s, type).a;
                Capture c = {};
                c.decl = decl;
                c.element = k + 1;
                c.type = type;
                c.by_ref = by_ref;
                e->m->captures.push(c);
            }
            return;
        }
        for (u32 i = first; i < e->m->captures.count; ++i) {
            if (e->m->captures.data[i].decl == decl) return;
        }
        Capture c = {};
        c.decl = decl;
        c.is_init = is_init;
        if (is_init) {
            u32 init = d.init;
            const Node& in = p->nodes.data[init];
            if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) init = in.first != 0 && in.first == in.last ? in.first : 0;
            Expr made = init != 0 ? body_expr(&e->typer, init) : Expr{};
            if (made.type == 0) {
                fail(e, "a lambda's capture with an initializer that has no type");
                return;
            }
            c.by_ref = tok_is(s, d.tok - 1, Tok::Amp);
            const Type mc = canonical_type(s, made.type);
            c.type = canonical(s, made.type) & ~kQualMask;
            if (!c.by_ref && mc.kind == TypeKind::Array) c.type = type_pointer(s, mc.a);
            if (!c.by_ref && mc.kind == TypeKind::Function) c.type = type_pointer(s, c.type);
        } else {
            // (A variable a lambda around this one captures by its own initializer has its
            // type there.)
            QualType declared = 0;
            for (u32 i = 0; i < e->m->captures.count && declared == 0; ++i) {
                const Capture& outer = e->m->captures.data[i];
                bool ours = false;
                for (u32 k = 0; k < e->captured_count; ++k) ours = ours || e->captured[k] == decl;
                if (ours && outer.decl == decl && outer.is_init) declared = outer.type;
            }
            if (declared == 0) declared = declared_type(e, decl);
            if (declared == 0 || is_unresolved(s, declared)) {
                fail(e, "a lambda that captures a variable with no type");
                return;
            }
            if (is_reference(s, declared)) declared = canonical_type(s, declared).a;
            c.type = declared;
            // (One the capture list does not let it capture can only be a constant it reads:
            // a copy does.)
            c.by_ref = body_capture_mode(s, lambda, d.name) == 2;
        }
        e->m->captures.push(c);
    }
}

// Whether the tree at `node` names "this", or a member of the class that is not static by its
// name ("m" is "this->m", "Base::f()" is "this->Base::f()").
bool names_this(Emit* e, u32 node, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 400) return node != 0;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::This) return true;
    // (A name the parser found nothing for, "SuperType::GetPathName" of a base that is a
    // template's parameter: as the function's typer finds it.)
    u32 named = n.ref;
    u32 named_inst = 0;
    if (n.kind == NodeKind::Name && named == 0 && !body_name(&e->typer, node, &named, &named_inst)) named = 0;
    if (n.kind == NodeKind::Name && named != 0) {
        const Decl& d = p->decls.data[named];
        bool member = p->scopes.data[d.scope].kind == ScopeKind::Class && !(d.flags & kDeclFriend);
        if (member && d.kind == DeclKind::Field) return true;
        if (member && (d.kind == DeclKind::Function || d.kind == DeclKind::FunctionTemplate)) {
            u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : named;
            if (fn != 0 && !has_specifier(s, member_declaration(s, fn, 0), Kw::static_)) return true;
        }
    }
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 decl = n.ref; decl < n.extra; ++decl) {
            const Decl& d = p->decls.data[decl];
            if (d.kind == DeclKind::Var && d.init != 0 && names_this(e, d.init, depth + 1)) return true;
        }
    }
    if (n.kind == NodeKind::Lambda) {
        // A lambda's captures: "this", or an init-capture that names a member ("[Weak =
        // Item.ToWeakPtr()]"), whose initializer is read where the lambda is written.
        u32 nesting = 0;
        for (u32 tok = n.tok + 1, steps = 0; steps < 512; ++tok, ++steps) {
            Tok kind = tok_at(s, tok).kind;
            if (nesting == 0 && kind == Tok::RSquare) break;
            if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++nesting;
            if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) --nesting;
            if (kw_at(s, tok) == Kw::this_) return true;
            // (Not a member named of another object, "Local.Get()".)
            bool of_other = tok_is(s, tok - 1, Tok::Period) || tok_is(s, tok - 1, Tok::Arrow) || tok_is(s, tok - 1, Tok::ColonColon);
            u32 ref = kind == Tok::Identifier && !of_other ? p->tok_ref.data[tok] : 0;
            if (ref == 0) continue;
            const Decl& d = p->decls.data[ref];
            bool member = p->scopes.data[d.scope].kind == ScopeKind::Class && !(d.flags & kDeclFriend);
            if (member && d.kind == DeclKind::Field) return true;
            if (member && (d.kind == DeclKind::Function || d.kind == DeclKind::FunctionTemplate)) {
                u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : ref;
                if (fn != 0 && !has_specifier(s, member_declaration(s, fn, 0), Kw::static_)) return true;
            }
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (names_this(e, child, depth + 1)) return true;
    }
    return false;
}

// Whether the lambda at `lambda` captures "this": written in its captures ("this", "*this"),
// or by its default capture where its body names it.
bool lambda_uses_this(Emit* e, u32 lambda) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& ln = p->nodes.data[lambda];
    bool defaulted = false;
    u32 depth = 0;
    for (u32 tok = ln.tok + 1, steps = 0; steps < 512; ++tok, ++steps) {
        Tok kind = tok_at(s, tok).kind;
        if (depth == 0 && kind == Tok::RSquare) break;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++depth;
        if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) --depth;
        if (depth == 0 && kw_at(s, tok) == Kw::this_) return true;
        bool first = tok == ln.tok + 1 || tok_is(s, tok - 1, Tok::Comma);
        if (depth == 0 && first && (kind == Tok::Equal || kind == Tok::Amp) && (tok_is(s, tok + 1, Tok::Comma) || tok_is(s, tok + 1, Tok::RSquare))) defaulted = true;
    }
    // (And, with a default capture, a lambda inside it that names it: its body is looked in too.)
    return defaulted && names_this(e, ln.last, 0);
}

// The lambda at `lambda` as the function being generated has it: what it captures and how its
// closure is laid out. Worked out once. -1, with the function failed, if it is not one
// generated yet.
i32 lambda_info(Emit* e, u32 lambda) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Module* m = e->m;
    u32 inst = e->typer.body_inst;
    // (Inside a lambda with "auto" parameters, a closure for each call of that one.)
    const Expr written = body_expr(&e->typer, lambda);
    const Type wc = written.type != 0 ? canonical_type(s, written.type) : Type{};
    u32 bind = wc.kind == TypeKind::Closure && wc.a == lambda ? wc.b : 0;
    for (u32 i = 0; i < m->lambdas.count; ++i) {
        const LambdaInfo& known = m->lambdas.data[i];
        if (known.node == lambda && known.inst == inst && known.bind == bind && !known.remote) return static_cast<i32>(i);
    }
    const Node& ln = p->nodes.data[lambda];
    if (ln.last == 0 || p->nodes.data[ln.last].kind != NodeKind::Compound) {
        fail(e, "a lambda with no body");
        return -1;
    }
    // "[*this]" copies the object, which is not done yet.
    for (u32 tok = ln.tok + 1, steps = 0; steps < 256 && !tok_is(s, tok, Tok::RSquare); ++tok, ++steps) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) break;
        if (kind == Tok::Star && kw_at(s, tok + 1) == Kw::this_) {
            fail(e, "a lambda that captures a copy of *this");
            return -1;
        }
    }
    LambdaInfo info = {};
    info.node = lambda;
    info.inst = inst;
    info.bind = bind;
    info.first_capture = m->captures.count;
    list_captures(e, lambda, lambda, info.first_capture, 0);
    find_captures(e, lambda, ln.last, info.first_capture, 0);
    if (e->why != nullptr) return -1;
    info.capture_count = m->captures.count - info.first_capture;
    info.align = 1;
    for (u32 i = 0; i < info.capture_count; ++i) {
        Capture* c = &m->captures.data[info.first_capture + i];
        u32 size = 8;
        u32 align = 8;
        if (!c->by_ref) {
            const Type cc = canonical_type(s, c->type);
            Scalar sc = scalar_of(s, c->type);
            u64 bytes = 0;
            Why why = Why::None;
            bool ok = false;
            if (cc.kind == TypeKind::Closure) {
                ok = closure_size(e, c->type, &size, &align);
                if (!ok) return -1;
                if (closure_with_objects(m, s, c->type) != nullptr) {
                    // (A closure that holds objects: copied as its captures are, and ended
                    // with this one.)
                    c->object = true;
                    info.has_objects = true;
                }
            } else if (cc.kind == TypeKind::Record || cc.kind == TypeKind::Array) {
                bool plain = bytes_type(s, c->type, 0) && !needs_destruction(s, c->type, 0);
                ok = (cc.kind == TypeKind::Array ? plain : plain_layout(s, c->type) != nullptr) && sema_size_align(s, c->type, &bytes, &align, &why);
                size = static_cast<u32>(bytes);
                // (An object that is not plain bytes is copied by its constructor and ended
                // with the closure. An array of such is not made yet.)
                if (ok && !plain) {
                    c->object = true;
                    info.has_objects = true;
                }
            } else if (sc.kind != kNone && sc.kind != kVoid) {
                ok = sema_size_align(s, c->type, &bytes, &align, &why);
                size = static_cast<u32>(bytes);
            }
            if (!ok || size == 0) {
                fail(e, "a lambda that captures a copy of an object that is not plain bytes");
                return -1;
            }
        }
        info.size = (info.size + align - 1) / align * align;
        c->offset = info.size;
        info.size += size;
        if (align > info.align) info.align = align;
    }
    info.this_offset = kNoThis;
    if (e->this_class != 0 && lambda_uses_this(e, lambda)) {
        info.size = (info.size + 7) / 8 * 8;
        info.this_offset = info.size;
        info.size += 8;
        if (info.align < 8) info.align = 8;
        info.this_class = e->this_class;
    }
    info.size = (info.size + info.align - 1) / info.align * info.align;
    if (info.size == 0) info.size = 1;
    // (Known to semantic analysis now: a class with a member of the closure's type is laid out.)
    s->closure_sizes.put(closure_key(lambda, info.inst, info.bind), u64{info.size} | (u64{info.align} << 32) | (info.has_objects ? kClosureHasObjects : 0));
    for (u32 i = 0; i < info.capture_count; ++i) {
        if (m->captures.data[info.first_capture + i].element == 0) continue;
        info.pack_param = e->pack_param;
        info.pack_count = e->pack_count;
        info.pack_type_at = e->pack_type_at;
    }
    // What it is called as.
    QualType params[kMaxCallArgs] = {};
    u32 count = 0;
    for (u32 param = ln.ref, i = 0; param != 0 && i < ln.op; param = p->decls.data[param].next, ++i) {
        QualType type = expr_decl_type(s, param, e->typer.body_inst != 0 ? e->typer.env.inst : 0);
        if (count == kMaxCallArgs) {
            fail(e, "a lambda with this many parameters");
            return -1;
        }
        if (type == 0 || is_unresolved(s, type)) info.generic = true;
        params[count++] = type;
    }
    // ("[]<class T>()": a template whose calls say what T is, "f.operator()<int>()".)
    u32 written_less = skip_group(s, ln.tok, p->toks.count);
    if (written_less < p->toks.count && tok_is(s, written_less, Tok::Less)) info.generic = true;
    if (info.generic) {
        // "auto" parameters: what it is called as is each call's to say.
        // (Inside another, its class is that call's of the other's: one whose types are not
        // kept so, around a pack, is not followed.)
        if (e->typer.auto_count != 0 && info.bind == 0) {
            fail(e, "a lambda with auto parameters inside another");
            return -1;
        }
        info.number = m->lambdas.count;
        return static_cast<i32>(m->lambdas.push(info));
    }
    QualType result = body_closure_result(&e->typer, lambda);
    if (result == 0 || is_unresolved(s, result)) {
        fail(e, "a lambda whose result is not known");
        return -1;
    }
    info.fn_type = type_function(s, result, params, count, 0);
    info.number = m->lambdas.count;
    return static_cast<i32>(m->lambdas.push(info));
}

// How large the closure of the lambda that `type` (a Closure) is the type of is. False, with
// the function failed, if the lambda is not one generated here.
bool closure_size(Emit* e, QualType type, u32* size, u32* align) {
    const Type c = canonical_type(e->s, type);
    if (c.kind == TypeKind::Closure && c.d != e->typer.body_inst) {
        // (A closure passed to another function, "TPass(InLambda)": as large as where its
        // lambda was generated found, if it was, and if it holds no objects.)
        if (const u64* known = e->s->closure_sizes.find(closure_key(c.a, c.d, c.b)); known != nullptr && (*known & kClosureHasObjects) == 0) {
            *size = static_cast<u32>(*known);
            *align = static_cast<u32>((*known & ~kClosureHasObjects) >> 32);
            return true;
        }
    }
    if (c.kind == TypeKind::Closure && c.d != e->typer.body_inst) {
        // (One the module has come to where it is written, holding objects or not: as large
        // as that found.)
        for (u32 i = 0; i < e->m->lambdas.count; ++i) {
            const LambdaInfo& info = e->m->lambdas.data[i];
            if (info.node != c.a || info.inst != c.d || info.bind != c.b || info.remote) continue;
            *size = info.size;
            *align = info.align;
            return true;
        }
    }
    if (c.kind != TypeKind::Closure || c.d != e->typer.body_inst) {
        if (c.kind == TypeKind::Closure && c.d != 0) {
            // (Written in a function template's instance, that instance is wanted: generated,
            // it lays the closure out, and this function is tried again after it.)
            e->m->closure_elsewhere = true;
            const Inst& owner = e->s->insts.data[c.d];
            const Decl& td = e->s->p->decls.data[owner.tmpl];
            if (owner.tmpl != 0 && td.kind == DeclKind::FunctionTemplate && td.target != 0) {
                u32 definition = definition_of(e->s, td.target, c.d);
                bool comdat = false;
                if (has_body(e->s, definition) && on_demand(e->s, definition, c.d, &comdat)) {
                    bool added = false;
                    e->m->is_wanted.find_or_add((u64{c.d} << 32) | definition, 1, &added);
                    if (added) e->m->wanted.push(Entity{definition, c.d});
                }
            }
        }
        fail(e, "a closure of a lambda written elsewhere");
        return false;
    }
    i32 index = lambda_info(e, c.a);
    if (index < 0) return false;
    *size = e->m->lambdas.data[index].size;
    *align = e->m->lambdas.data[index].align;
    return true;
}

i32 lambda_info(Emit* e, u32 lambda);

// The lambdas written in the tree at `node` (not inside one another): each one's closure laid
// out, which a class with a member of its type needs to be laid out.
void prepare_lambdas(Emit* e, u32 node, u32 depth) {
    const Parser* p = e->s->p;
    if (node == 0 || depth > 400 || e->why != nullptr) return;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda) {
        lambda_info(e, node);
        return;
    }
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 decl = n.ref; decl < n.extra; ++decl) {
            const Decl& d = p->decls.data[decl];
            if (d.kind == DeclKind::Var && d.parent == n.last && d.init != 0) prepare_lambdas(e, d.init, depth + 1);
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) prepare_lambdas(e, child, depth + 1);
}

// Whether class `type` could not be laid out only for want of the closures of the lambdas
// written in the function, "Proxy<T, (lambda)>" returned by a call the lambda is an argument
// of: those laid out, true, and it may be asked again.
bool closures_wanted(Emit* e, QualType type) {
    Sema* s = e->s;
    if (e->lambdas_prepared || type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return false;
    Why why = Why::None;
    u64 size = 0;
    u32 align = 0;
    if (sema_size_align(s, type, &size, &align, &why) || why != Why::Closure) return false;
    e->lambdas_prepared = true;
    prepare_lambdas(e, e->body, 0);
    return e->why == nullptr;
}

// Where the local variable or parameter `decl` is, in the function being generated.
Str local_address(Emit* e, u32 decl) {
    Sema* s = e->s;
    char* slot = static_cast<char*>(arena_push(e->scratch, 16, 1));
    int len = std::snprintf(slot, 16, "%%v%u", decl);
    bool held = false;  // the slot holds the variable's address
    for (u32 i = 0; i < e->captured_count; ++i) held = held || e->captured[i] == decl;
    for (u32 i = 0; i < e->indirect_count; ++i) held = held || e->indirect[i] == decl;
    if (!held) {
        QualType declared = declared_type(e, decl);
        if (declared == 0 || is_unresolved(s, declared)) {
            fail(e, "a lambda that captures a variable with no type");
            return Str{};
        }
        held = is_reference(s, declared);
    }
    if (!held) return Str{slot, static_cast<u64>(len)};
    ensure_block(e);
    Str address = temp_name(e);
    putf(e->out, "  %.*s = load ptr, ptr %s, align 8\n", S(address), slot);
    return address;
}

bool emit_lambda(Emit* outer, u32 index, const char** why);

// A lambda where it is written: its closure, filled with what it captures. The lambda's
// function is generated the first time.
Val lambda_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Expr typed = body_expr(&e->typer, node);
    if (typed.type == 0) return fail(e, "a lambda with no type");
    i32 index = lambda_info(e, node);
    if (index < 0) return Val{};
    LambdaInfo info = e->m->lambdas.data[index];
    Str closure = temp_slot(e, info.size, info.align);
    if (e->why != nullptr) return Val{};
    for (u32 i = 0; i < info.capture_count && e->why == nullptr; ++i) {
        Capture c = e->m->captures.data[info.first_capture + i];
        Str field = offset_address(e, closure, c.offset);
        const Type cc = canonical_type(s, c.type);
        Scalar sc = scalar_of(s, c.type);
        u32 size = 0;
        u32 align = 1;
        if (c.is_init) {
            u32 init = p->decls.data[c.decl].init;
            const Node& in = p->nodes.data[init];
            if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) init = in.first;
            if (c.by_ref) {
                Val referred = with_address(e, expr(e, init));
                if (e->why != nullptr) return Val{};
                if (!referred.is_lvalue) return fail(e, "a lambda's capture by reference of a value");
                ensure_block(e);
                putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(referred.text), S(field));
            } else if (cc.kind == TypeKind::Record) {
                object_into(e, init, field, c.type);
            } else if (cc.kind == TypeKind::Closure) {
                closure_into(e, init, field, c.type);  // "[F = Forward<T>(f)]": another closure
            } else if (sc.kind != kNone && sc.kind != kVoid) {
                Val value = convert(e, rvalue(e, init), c.type, false);
                store(e, value, field);
            } else {
                return fail(e, "a lambda's capture with an initializer of this type");
            }
            continue;
        }
        QualType element_type = c.element != 0 ? s->type_lists.data[e->pack_type_at + c.element - 1] : 0;
        if (element_type != 0 && e->pack_captured && is_reference(s, element_type)) element_type = canonical_type(s, element_type).a;
        Str address = c.element != 0 ? local_value(e, e->pack_first_slot + c.element - 1, element_type).text : local_address(e, c.decl);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        if (c.by_ref) {
            putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(address), S(field));
        } else if (sc.kind != kNone && sc.kind != kVoid) {
            Val from = {};
            from.text = address;
            from.type = c.type;
            from.scalar = sc;
            from.is_lvalue = true;
            Val value = load(e, from);
            value.scalar = sc;  // (a copy is of the variable's own type)
            store(e, convert(e, value, c.type, false), field);
        } else {
            if (c.object) {
                // An object copied as its class copies it; a closure as its captures are.
                if (cc.kind == TypeKind::Closure) {
                    copy_closure(e, field, address, c.type & ~kQualMask);
                } else {
                    copy_object(e, field, address, c.type & ~kQualMask, false, 0);
                }
                continue;
            }
            // An object, an array or another closure: its bytes.
            u64 bytes = 0;
            Why size_why = Why::None;
            if (cc.kind == TypeKind::Closure) {
                if (!closure_size(e, c.type, &size, &align)) return Val{};
            } else if (sema_size_align(s, c.type, &bytes, &align, &size_why)) {
                size = static_cast<u32>(bytes);
            } else {
                return fail(e, "a lambda that captures a copy of an object that is not plain bytes");
            }
            e->m->uses_memcpy = true;
            putf(e->out, "  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %.*s, ptr align 1 %.*s, i64 %u, i1 false)\n", S(field), S(address), size);
        }
    }
    if (e->why != nullptr) return Val{};
    if (info.this_offset != kNoThis) {
        Str self = this_pointer(e);
        Str field = offset_address(e, closure, info.this_offset);
        if (e->why != nullptr) return Val{};
        ensure_block(e);
        putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(self), S(field));
    }
    if (!info.emitted && !info.generic) {
        e->m->lambdas.data[index].emitted = true;
        const char* why = nullptr;
        if (!emit_lambda(e, static_cast<u32>(index), &why)) return fail(e, why != nullptr ? why : "a lambda");
    }
    // (A closure that holds objects is ended with the expression it is written in, unless a
    // variable is made of it.)
    if (info.has_objects) push_temp(e, closure, typed.type);
    Val v = {};
    v.text = closure;
    v.type = typed.type;
    v.is_lvalue = true;
    return v;
}

// The function of the lambda with "auto" parameters at `index` for arguments `given`, of a
// closure of type `closure`: generated the first time it is wanted for those types. -1 (failed)
// if it is not known.
i32 generic_lambda_for(Emit* e, u32 index, QualType closure, const Expr* given, u32 given_count, const QualType* explicit_types, u32 explicit_count) {
    Sema* s = e->s;
    const Type c = canonical_type(s, closure);
    for (u32 i = 0; i < explicit_count; ++i) s->explicit_own[i] = explicit_types[i];
    s->explicit_own_count = explicit_count;
    QualType function = body_closure_function(&e->typer, closure, given, given_count);
    s->explicit_own_count = 0;
    if (function == 0) {
        fail(e, "a call of a lambda with auto parameters whose types are not known here");
        return -1;
    }
    for (u32 i = 0; i < e->m->lambdas.count; ++i) {
        const LambdaInfo& other = e->m->lambdas.data[i];
        if (other.node != c.a || other.inst != c.d || other.bind != c.b || other.generic || canonical(s, other.fn_type) != canonical(s, function)) continue;
        bool same = other.explicit_count == explicit_count;
        for (u32 k = 0; k < explicit_count && same; ++k) same = canonical(s, s->type_lists.data[other.explicit_at + k]) == canonical(s, explicit_types[k]);
        if (same) return static_cast<i32>(i);
    }
    LambdaInfo made = e->m->lambdas.data[index];
    made.generic = false;
    made.remote = true;
    made.fn_type = function;
    made.explicit_at = s->type_lists.count;
    made.explicit_count = explicit_count;
    for (u32 k = 0; k < explicit_count; ++k) s->type_lists.push(explicit_types[k]);
    made.number = e->m->lambdas.count;
    made.emitted = true;
    i32 found = static_cast<i32>(e->m->lambdas.push(made));
    const char* why = nullptr;
    if (!emit_lambda(e, static_cast<u32>(found), &why)) {
        fail(e, why != nullptr ? why : "a lambda");
        return -1;
    }
    return found;
}

// The lambda of a variable of a namespace that captures nothing, "inline constexpr auto F =
// [](auto& x) { ... };", of closure type `c`, where it is called or converted: its closure laid
// out (an empty one) and its function generated, the first time, as where it is written. -1 if
// it is not one.
i32 namespace_lambda(Emit* e, const Type& c) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (c.kind != TypeKind::Closure || c.d != 0) return -1;
    const u64* site = s->lambda_functions.find(c.a);
    if (site == nullptr || (*site >> 32) != 0) return -1;
    u32 var = static_cast<u32>(*site & 0xFFFFFFFFu);
    const Decl& vd = p->decls.data[var];
    if (vd.kind != DeclKind::Var || vd.init != c.a || p->scopes.data[vd.scope].kind != ScopeKind::Namespace) return -1;
    if (!tok_is(s, p->nodes.data[c.a].tok + 1, Tok::RSquare)) return -1;
    for (u32 i = 0; i < e->m->lambdas.count; ++i) {
        if (e->m->lambdas.data[i].node == c.a && e->m->lambdas.data[i].inst == 0) return static_cast<i32>(i);
    }
    Typer around = e->typer;
    u32 this_class = e->this_class;
    body_begin_variable(s, &e->typer, var);
    e->this_class = 0;
    i32 index = lambda_info(e, c.a);
    if (index >= 0 && !e->m->lambdas.data[index].generic) {
        e->m->lambdas.data[index].emitted = true;
        const char* why = nullptr;
        if (!emit_lambda(e, static_cast<u32>(index), &why)) {
            fail(e, why != nullptr ? why : "a lambda");
            index = -1;
        }
    }
    e->typer = around;
    e->this_class = this_class;
    return index;
}

// "f(args)" where f is a lambda's closure: the lambda's function, given the closure's address.
Val closure_call(Emit* e, u32 node, u32 object_node, const QualType* explicit_types, u32 explicit_count) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    // (The closure first: a lambda called where it is written is made, and generated, here.)
    Val object = expr(e, object_node != 0 ? object_node : n.first);
    if (e->why != nullptr) return Val{};
    const Type c = canonical_type(s, object.type);
    if (c.kind != TypeKind::Closure || !object.is_lvalue) return fail(e, "a call of something that is not a closure");
    const LambdaInfo* info = nullptr;
    for (u32 i = 0; i < e->m->lambdas.count && info == nullptr; ++i) {
        if (e->m->lambdas.data[i].node == c.a && e->m->lambdas.data[i].inst == c.d && e->m->lambdas.data[i].bind == c.b) info = &e->m->lambdas.data[i];
    }
    if (info == nullptr) {
        i32 index = namespace_lambda(e, c);
        if (e->why != nullptr) return Val{};
        if (index >= 0) info = &e->m->lambdas.data[index];
    }
    if (info != nullptr && info->generic) {
        // One with "auto" parameters: the function its body is for arguments of these types,
        // generated the first time it is called with them. (By its index: a lambda laid out
        // below moves the table.)
        u32 generic_index = static_cast<u32>(info - e->m->lambdas.data);
        info = nullptr;
        Expr given[kMaxCallArgs] = {};
        u32 given_count = 0;
        for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
            if (p->nodes.data[arg].kind != NodeKind::Pack) {
                if (given_count == kMaxCallArgs) return fail(e, "a call with this many arguments");
                given[given_count++] = body_expr(&e->typer, arg);
                // (A lambda written as the argument, "Copy(Normals, [&](int32 V) { ... })": its
                // closure laid out first, which the function for these types takes by value.)
                u32 written = arg;
                while (written != 0 && p->nodes.data[written].kind == NodeKind::Paren) written = p->nodes.data[written].first;
                if (written != 0 && p->nodes.data[written].kind == NodeKind::Lambda) {
                    i32 made = lambda_info(e, written);
                    if (made < 0) return Val{};
                    // (Its function too, which that one may call.)
                    if (!e->m->lambdas.data[made].emitted && !e->m->lambdas.data[made].generic) {
                        e->m->lambdas.data[made].emitted = true;
                        const char* lambda_why = nullptr;
                        if (!emit_lambda(e, static_cast<u32>(made), &lambda_why)) return fail(e, lambda_why != nullptr ? lambda_why : "a lambda");
                    }
                }
                continue;
            }
            // ("f(args...)": an argument for each element of the pack, none for an empty one.)
            PackUse use = {};
            if (!body_pack_use(&e->typer, arg, &use)) return fail(e, "an argument that is a pack whose elements are not known");
            for (u32 k = 0; k < use.count; ++k) {
                if (given_count == kMaxCallArgs) return fail(e, "a call with this many arguments");
                u32 before = body_pack_begin(&e->typer, use, k);
                given[given_count++] = body_expr(&e->typer, p->nodes.data[arg].first);
                body_pack_end(&e->typer, use, before);
            }
        }
        i32 found = generic_lambda_for(e, generic_index, object.type, given, given_count, explicit_types, explicit_count);
        if (found < 0) return Val{};
        info = &e->m->lambdas.data[found];
    }
    if (info == nullptr || !info->emitted) return fail(e, "a call of a closure of a lambda written elsewhere");
    char* name = static_cast<char*>(arena_push(e->scratch, 24, 1));
    int len = std::snprintf(name, 24, "lambda.%u", info->number);
    ClosureCall call = {};
    call.name = Str{name, static_cast<u64>(len)};
    call.fn_type = info->fn_type;
    call.object = object.text;
    call.with_this = info->this_offset != kNoThis;
    u32 args[kMaxCallArgs] = {};
    u32 argc = 0;
    for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
        if (argc == kMaxCallArgs) return fail(e, "a call with this many arguments");
        args[argc++] = arg;
    }
    // A parameter left out is its default, written in the lambda (in the function around it).
    for (u32 param = p->nodes.data[c.a].ref, i = 0; param != 0 && i < p->nodes.data[c.a].op; param = p->decls.data[param].next, ++i) {
        if (i < argc || (p->decls.data[param].flags & kDeclPack)) continue;
        if (p->decls.data[param].init == 0 || argc == kMaxCallArgs) break;
        if (info->remote) return fail(e, "a call that leaves arguments of a lambda written elsewhere to their defaults");
        args[argc++] = p->decls.data[param].init;
    }
    e->closure = &call;
    return emit_call(e, node, 0, 0, 0, false, args, argc, false);
}

// The function of the lambda Module::lambdas has at `index`, written before the function it
// is in: that one's text so far is set aside, and put back after it. False, with *why set and
// nothing written, if it cannot be generated.
bool emit_lambda(Emit* outer, u32 index, const char** why) {
    Module* m = outer->m;
    Sema* s = m->s;
    const Parser* p = s->p;
    const LambdaInfo info = m->lambdas.data[index];
    const Node& ln = p->nodes.data[info.node];
    u64 from = outer->fn_start;
    u64 kept = arena_pos(m->out) - from;
    char* saved = static_cast<char*>(arena_push(m->scratch, kept != 0 ? kept : 1, 1));
    std::memcpy(saved, m->out->base + from, kept);
    arena_reset_to(m->out, from);
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->fn = outer->fn;
    e->inst = outer->inst;
    e->fn_start = from;
    e->typer = outer->typer;
    e->initializers = outer->initializers;
    const Type ft = canonical_type(s, info.fn_type);
    // (One generated where it is called: typed where it is written, for that call's types.)
    for (u32 k = 0; k < info.explicit_count; ++k) s->explicit_own[k] = s->type_lists.data[info.explicit_at + k];
    s->explicit_own_count = info.remote ? info.explicit_count : 0;
    bool placed = !info.remote || body_closure_begin(s, &e->typer, type_closure(s, info.node, info.inst, info.bind), info.fn_type);
    s->explicit_own_count = 0;
    if (info.remote && placed) {
        e->fn = e->typer.function;
        e->inst = info.inst;
        e->initializers = 0;
    }
    if (!placed) {
        fail(e, "a lambda with auto parameters written where that is not followed");
    } else if (e->typer.lambda_count == kMaxLambdaDepth) {
        fail(e, "lambdas nested this deep");
    } else {
        e->typer.lambdas[e->typer.lambda_count++] = info.node;
        e->this_class = info.this_offset != kNoThis ? info.this_class : 0;
        e->result = ft.a;
        Passing result = result_passing(m, s, ft.a, e->this_class != 0);
        if (m->debug) {
            char* lambda_name = static_cast<char*>(arena_push(m->scratch, 24, 1));
            int lambda_len = std::snprintf(lambda_name, 24, "lambda.%u", info.number);
            Str shown = Str{lambda_name, static_cast<u64>(lambda_len)};
            debug_begin(e, ln.tok, shown, shown);
        }
        put(e->out, str_lit("define internal "));
        if (result.how == kPassBad) {
            fail(e, "a function that returns this type");
        } else if (result.how == kPassScalar) {
            put_signature_type(e, ft.a, true);
        } else {
            put(e->out, str_from_cstr(result.how == kPassCoerced ? reg_type(result.scalar) : "void"));
        }
        putf(e->out, " @\"lambda.%u\"(ptr %%closure", info.number);
        if (result.how == kPassAddress) putf(e->out, ", ptr sret([%u x i8]) align %u %%ret", result.size, result.align);
        u32 params[kMaxCallArgs] = {};
        Passing passed[kMaxCallArgs] = {};
        u32 count = 0;
        for (u32 param = ln.ref, declared = 0; param != 0 && declared < ln.op && count <= ft.c && e->why == nullptr; param = p->decls.data[param].next, ++declared) {
            // ("auto&&... Values": the parameters left, one for each element, with slots of
            // their own as a function's parameter pack has; but for those of the parameters
            // after it, "const Ts&... In, const N& Next".)
            bool is_pack = (p->decls.data[param].flags & kDeclPack) != 0;
            u32 after = ln.op - declared - 1;
            if (is_pack && count + after > ft.c) {
                fail(e, "a function whose parameters are not all declared");
                break;
            }
            u32 elements = is_pack ? ft.c - count - after : 1;
            if (is_pack) {
                if (e->pack_param != 0 || e->pack_captured) {
                    fail(e, "a lambda with a parameter pack inside a function with one");
                    break;
                }
                e->pack_param = param;
                e->pack_first_slot = p->decls.count + 1;
                e->pack_count = elements;
                e->pack_type_at = ft.b + count;
            }
            for (u32 k = 0; k < elements && e->why == nullptr; ++k) {
                params[count] = is_pack ? e->pack_first_slot + k : param;
                passed[count] = param_passing(e->m, s, s->type_lists.data[ft.b + count]);
                put(e->out, str_lit(", "));
                if (passed[count].how == kPassBad) {
                    fail(e, "a parameter of this type");
                } else if (passed[count].how == kPassScalar) {
                    put_signature_type(e, s->type_lists.data[ft.b + count], false);
                } else {
                    put(e->out, str_from_cstr(passed[count].how == kPassAddress ? "ptr" : reg_type(passed[count].scalar)));
                }
                putf(e->out, " %%a%u", count);
                ++count;
            }
        }
        if (e->why == nullptr && count != ft.c) fail(e, "a function whose parameters are not all declared");
        put(e->out, str_lit(") {\nL0:\n"));
        e->labels = 1;
        e->slots_at = arena_pos(e->out);
        if (e->this_class != 0) put(e->out, str_lit("  %this.addr = alloca ptr, align 8\n"));
        for (u32 i = 0; i < info.capture_count && e->why == nullptr; ++i) {
            if (e->captured_count == 64) {
                fail(e, "a lambda that captures this many variables");
                break;
            }
            const Capture& c = m->captures.data[info.first_capture + i];
            if (c.element != 0) {
                // (An element of the enclosing function's parameter pack: its slot is as that
                // function's is, and holds the address of the closure's copy or of the element.)
                if (e->indirect_count == kMaxCallArgs) {
                    fail(e, "a lambda that captures this many variables");
                    break;
                }
                u32 slot = p->decls.count + c.element;
                e->indirect[e->indirect_count++] = slot;
                putf(e->out, "  %%v%u = alloca ptr, align 8\n", slot);
                continue;
            }
            u32 decl = c.decl;
            e->captured[e->captured_count++] = decl;
            putf(e->out, "  %%v%u = alloca ptr, align 8\n", decl);
        }
        if (info.pack_param != 0) {
            e->pack_param = info.pack_param;
            e->pack_first_slot = p->decls.count + 1;
            e->pack_count = info.pack_count;
            e->pack_type_at = info.pack_type_at;
            e->pack_captured = true;
        }
        for (u32 i = 0; i < count && e->why == nullptr; ++i) {
            put(e->out, str_lit("  "));
            put_slot(e, params[i]);
            if (passed[i].how == kPassScalar) {
                putf(e->out, " = alloca %s, align %u\n", mem_type(passed[i].scalar), scalar_align(passed[i].scalar));
            } else if (passed[i].how == kPassCoerced) {
                putf(e->out, " = alloca [%u x i8], align %u\n", passed[i].size, passed[i].align);
                char* own = static_cast<char*>(arena_push(e->scratch, 16, 1));
                int own_len = std::snprintf(own, 16, "%%v%u", params[i]);
                push_clean(e, Str{own, static_cast<u64>(own_len)}, s->type_lists.data[ft.b + i] & ~kQualMask);
            } else {
                put(e->out, str_lit(" = alloca ptr, align 8\n"));
                e->indirect[e->indirect_count++] = params[i];
                char* incoming = static_cast<char*>(arena_push(e->scratch, 16, 1));
                int incoming_len = std::snprintf(incoming, 16, "%%a%u", i);
                push_clean(e, Str{incoming, static_cast<u64>(incoming_len)}, s->type_lists.data[ft.b + i] & ~kQualMask);
            }
        }
        e->body = ln.last;
        // (Template parameters of values of its own, "[]<uint32... I>(TIntegerSequence<uint32,
        // I...>)", are what this call's types make them all through the body.)
        u32 own_values = 0;
        for (u32 i = 0; i < e->typer.own_value_count; ++i) {
            PackSub sub = {};
            sub.param = e->typer.own_values[i];
            sub.arg = e->typer.own_value_args[i];
            s->pack_subs.push(sub);
            ++own_values;
        }
        put_local_slots(e, ln.last, 0);
        // What it captures: each slot is given the address of the variable, which the closure
        // holds or holds a copy at.
        for (u32 i = 0; i < info.capture_count && e->why == nullptr; ++i) {
            const Capture c = m->captures.data[info.first_capture + i];
            u32 slot = c.element != 0 ? p->decls.count + c.element : c.decl;
            putf(e->out, "  %%c%u = getelementptr inbounds i8, ptr %%closure, i64 %u\n", i, c.offset);
            if (c.by_ref) {
                putf(e->out, "  %%r%u = load ptr, ptr %%c%u, align 8\n  store ptr %%r%u, ptr %%v%u, align 8\n", i, i, i, slot);
            } else {
                putf(e->out, "  store ptr %%c%u, ptr %%v%u, align 8\n", i, slot);
            }
        }
        if (e->this_class != 0 && e->why == nullptr) {
            putf(e->out, "  %%this.at = getelementptr inbounds i8, ptr %%closure, i64 %u\n  %%this = load ptr, ptr %%this.at, align 8\n", info.this_offset);
            put(e->out, str_lit("  store ptr %this, ptr %this.addr, align 8\n"));
        }
        for (u32 i = 0; i < count && e->why == nullptr; ++i) {
            if (passed[i].how == kPassScalar) {
                Val arg = {};
                arg.scalar = passed[i].scalar;
                char text[16] = {};
                int len = std::snprintf(text, sizeof(text), "%%a%u", i);
                arg.text = Str{text, static_cast<u64>(len)};
                char slot[16] = {};
                int slot_len = std::snprintf(slot, sizeof(slot), "%%v%u", params[i]);
                store(e, arg, Str{slot, static_cast<u64>(slot_len)});
            } else if (passed[i].how == kPassCoerced) {
                putf(e->out, "  store %s %%a%u, ptr %%v%u, align %u\n", reg_type(passed[i].scalar), i, params[i], passed[i].align);
            } else {
                putf(e->out, "  store ptr %%a%u, ptr %%v%u, align 8\n", i, params[i]);
            }
        }
        statement(e, ln.last);
        s->pack_subs.truncate(s->pack_subs.count - own_values);
        labels_placed(e);
        if (e->why == nullptr && !e->terminated) leave(e);
        if (e->why == nullptr && e->slot_count != 0) {
            u64 mark = arena_pos(e->scratch);
            for (u32 i = 0; i < e->slot_count; ++i) {
                putf(e->scratch, "  %%m%u = alloca [%u x i8], align %u\n", i, e->slot_sizes[i], e->slot_aligns[i] & ~kSlotZeroed);
                if (e->slot_aligns[i] & kSlotZeroed) putf(e->scratch, "  store i8 0, ptr %%m%u, align 1\n", i);
            }
            u64 len = arena_pos(e->scratch) - mark;
            u64 tail = arena_pos(e->out) - e->slots_at;
            arena_push(e->out, len, 1);
            std::memmove(e->out->base + e->slots_at + len, e->out->base + e->slots_at, tail);
            std::memcpy(e->out->base + e->slots_at, e->scratch->base + mark, len);
        }
        if (e->why == nullptr && !e->terminated) {
            put(e->out, scalar_of(s, ft.a).kind == kVoid ? str_lit("  ret void\n") : str_lit("  unreachable\n"));
        }
        put(e->out, str_lit("}\n\n"));
    }
    bool ok = e->why == nullptr;
    if (!ok) {
        *why = e->why;
        arena_reset_to(m->out, from);
    }
    // The function this one is in goes on after it.
    u64 added = arena_pos(m->out) - from;
    std::memcpy(arena_push(m->out, kept, 1), saved, kept);
    outer->fn_start += added;
    outer->slots_at += added;
    return ok;
}

// Compares the objects of type `type` at `a` and `b` for a defaulted operator==, as "a == b"
// would: a class by the operator== chosen for it, an array element by element, a number or a
// pointer by its value. Goes to block `unequal` if they differ, else on. A bit-field is `bit_width`
// bits from bit `bit_shift` of the byte at `a` (and at `b`).
static void compare_for_equality(Emit* e, QualType type, Str a, Str b, u32 unequal, u32 depth, u8 bit_width, u8 bit_shift) {
    Sema* s = e->s;
    if (e->why != nullptr) return;
    const Type c = canonical_type(s, type);
    if (depth > 8) {
        fail(e, "a defaulted operator== of objects nested this deep");
        return;
    }
    if (c.kind == TypeKind::Array) {
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if ((c.flags & kTypeIncomplete) || c.b > 64 || !sema_size_align(s, c.a, &size, &align, &why)) {
            fail(e, "a defaulted operator== of an array of this kind");
            return;
        }
        for (u32 i = 0; i < c.b && e->why == nullptr; ++i) {
            // (Each address in turn: the order the instructions are written in is fixed.)
            Str left = offset_address(e, a, i * size);
            Str right = offset_address(e, b, i * size);
            compare_for_equality(e, c.a, left, right, unequal, depth + 1, 0, 0);
        }
        return;
    }
    Str same = {};
    if (c.kind == TypeKind::Record) {
        Expr operands[2] = {};
        for (u32 i = 0; i < 2; ++i) {
            operands[i].type = canonical(s, type) | kQualConst;
            operands[i].category = kLvalue;
        }
        OverloadResult chosen = resolve_operator(s, e->fn, kNameOperatorTok + static_cast<u32>(Tok::EqualEqual), operands, 2, true);
        if (chosen.kind != Overload::Chosen || chosen.decl == 0) {
            fail(e, "a defaulted operator== of a member with no operator== chosen");
            return;
        }
        Val given[2] = {};
        for (u32 i = 0; i < 2; ++i) {
            given[i].text = i == 0 ? a : b;
            given[i].type = operands[i].type;
            given[i].is_lvalue = true;
        }
        Val answer = call_given(e, 0, chosen.decl, chosen.inst, type_builtin(s, Builtin::Bool), given, 2, Str{});
        if (e->why != nullptr) return;
        if (answer.is_lvalue) answer = load(e, answer);
        if (e->why != nullptr) return;
        same = to_scalar(e, answer, Scalar{kBool, 8, false}, false);
        flush_temps(e);
    } else {
        Scalar sc = scalar_of(s, type);
        if (sc.kind != kInt && sc.kind != kBool && sc.kind != kPointer && sc.kind != kFloat) {
            fail(e, "a defaulted operator== of a member of this type");
            return;
        }
        Val va = {};
        va.text = a;
        va.type = type & ~kQualMask;
        va.scalar = sc;
        va.is_lvalue = true;
        va.bit_width = bit_width;
        va.bit_shift = bit_shift;
        Val vb = va;
        vb.text = b;
        Val la = load(e, va);
        Val lb = load(e, vb);
        if (e->why != nullptr) return;
        ensure_block(e);
        if (sc.kind == kBool) {
            Str x = to_scalar(e, la, Scalar{kBool, 8, false}, false);
            Str y = to_scalar(e, lb, Scalar{kBool, 8, false}, false);
            same = temp_name(e);
            putf(e->out, "  %.*s = icmp eq i1 %.*s, %.*s\n", S(same), S(x), S(y));
        } else {
            same = temp_name(e);
            putf(e->out, "  %.*s = %s %s %.*s, %.*s\n", S(same), sc.kind == kFloat ? "fcmp oeq" : "icmp eq", reg_type(la.scalar), S(la.text), S(lb.text));
        }
    }
    if (e->why != nullptr) return;
    u32 next = e->labels++;
    ensure_block(e);
    putf(e->out, "  br i1 %.*s, label %%L%u, label %%L%u\n", S(same), next, unequal);
    e->terminated = true;
    begin_block(e, next);
}

// Compares the bases and then the members of the objects of the class laid out as `layout` at
// `self` and `other`, as a defaulted operator== does: goes to block `unequal` at the first that
// differs, else on.
static void compare_members(Emit* e, const RecordLayout& layout, Str self, Str other, u32 unequal) {
    Sema* s = e->s;
    const Parser* p = s->p;
    for (u32 i = 0; i < layout.base_count && e->why == nullptr; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        Why why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
        if (bl == nullptr) {
            fail(e, "a defaulted operator== of a class whose base is not known");
            return;
        }
        Str left = offset_address(e, self, base.offset);
        Str right = offset_address(e, other, base.offset);
        compare_for_equality(e, layout_type(s, bl), left, right, unequal, 0, 0, 0);
    }
    for (u32 i = 0; i < layout.field_count && e->why == nullptr; ++i) {
        u32 field = s->field_decls.data[layout.first_field + i];
        if (p->decls.data[field].kind != DeclKind::Field) {
            fail(e, "a defaulted operator== of a class with an unnamed member");
            return;
        }
        bool bit_field = false;
        u32 width = field_bit_width(s, field, layout.inst, &bit_field);
        u64 bits = s->field_offsets.data[layout.first_field + i];
        QualType field_type = decl_type(s, field, layout.inst);
        // (A bit-field: its bits alone, from the byte the first is in.)
        bool placed = bit_field ? width != 0 && (bits % 8) + width <= 64 : bits % 8 == 0;
        if (!placed || field_type == 0 || is_unresolved(s, field_type) || is_reference(s, field_type)) {
            fail(e, "a defaulted operator== of a member of this kind");
            return;
        }
        Str left = offset_address(e, self, bits / 8);
        Str right = offset_address(e, other, bits / 8);
        u8 shift = bit_field ? static_cast<u8>(bits % 8) : 0;
        compare_for_equality(e, field_type, left, right, unequal, 0, bit_field ? static_cast<u8>(width) : 0, shift);
    }
}

// The body "= default" gives a defaulted operator== or assignment (defaulted_special), whose
// parameters are in `params`: the object compared with or assigned from is the last.
static void defaulted_body(Emit* e, u32 special, const u32* params, u32 count) {
    Sema* s = e->s;
    if (count == 0) {
        fail(e, "a defaulted operator with no parameters");
        return;
    }
    QualType cls = e->this_class;
    QualType last_type = declared_type(e, params[count - 1]);
    if (last_type == 0 || !is_reference(s, last_type)) {
        fail(e, "a defaulted operator that takes its operand by value");
        return;
    }
    ensure_block(e);
    Str other = temp_name(e);
    putf(e->out, "  %.*s = load ptr, ptr %%v%u, align 8\n", S(other), params[count - 1]);
    // (The left operand: "this", or the first parameter of one that is not a member.)
    Str self = {};
    if (cls != 0) {
        if (count != 1) {
            fail(e, "a defaulted member operator with this many parameters");
            return;
        }
        self = this_pointer(e);
    } else {
        QualType first_type = count == 2 && special == 1 ? declared_type(e, params[0]) : 0;
        if (first_type == 0 || !is_reference(s, first_type)) {
            fail(e, "a defaulted operator with parameters of this kind");
            return;
        }
        cls = canonical_type(s, first_type).a & ~kQualMask;
        self = temp_name(e);
        putf(e->out, "  %.*s = load ptr, ptr %%v%u, align 8\n", S(self), params[0]);
    }
    const RecordLayout* found = plain_layout(s, cls);
    if (found == nullptr || (found->flags & (kLayoutUnion | kLayoutVbptr)) || found->vbase_count != 0) {
        fail(e, "a defaulted operator of a class of this kind");
        return;
    }
    const RecordLayout layout = *found;
    if (special == 2) {
        // An assignment: the bases and members assigned in order, then "*this" returned.
        bool moving = e->moving;
        e->moving = canonical_type(s, last_type).kind == TypeKind::RValueRef;
        copy_object(e, self, other, cls, true, 1);
        e->moving = moving;
        if (e->why != nullptr) return;
        ensure_block(e);
        if (is_reference(s, e->result)) {
            putf(e->out, "  ret ptr %.*s\n", S(self));
        } else if (scalar_of(s, e->result).kind == kVoid) {
            put(e->out, str_lit("  ret void\n"));
        } else {
            fail(e, "a defaulted assignment that returns this type");
            return;
        }
        e->terminated = true;
        return;
    }
    if (scalar_of(s, e->result).kind != kBool) {
        fail(e, "a defaulted operator== that does not return bool");
        return;
    }
    u32 unequal = e->labels++;
    compare_members(e, layout, self, other, unequal);
    if (e->why != nullptr) return;
    ensure_block(e);
    put(e->out, str_lit("  ret i1 true\n"));
    e->terminated = true;
    begin_block(e, unequal);
    put(e->out, str_lit("  ret i1 false\n"));
    e->terminated = true;
}

// One function's definition. False, with nothing written and *why set, if it cannot be generated.
bool emit_function(Module* m, u32 fn, u32 inst, Str name, const char** why) {
    Sema* s = m->s;
    const Parser* p = s->p;
    u64 start = arena_pos(m->out);
    u32 lambdas_before = m->lambdas.count;
    // (The operands' names stay on `scratch` until the module is done: the module's own list
    // of what is used grows there too, while functions are generated.)
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->fn = fn;
    e->inst = inst;
    e->fn_start = start;
    pack_end(s, s->pack_subs.count);  // (a function given up inside "pattern..." leaves its element in place)
    body_begin(s, &e->typer, fn, inst);
    const Decl& d = p->decls.data[fn];
    QualType type = decl_type(s, fn, inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    // (A conversion function returns the type it is named by.)
    QualType returned = ft.a;
    if (d.name == kNameConversion) {
        returned = conversion_target(s, fn, inst);
        if (returned == 0 || is_unresolved(s, returned)) returned = ft.a;
    }
    bool is_member = home_scope(p, fn).kind == ScopeKind::Class;
    bool has_this = false;
    if (is_member) {
        u32 declared = member_declaration(s, fn, inst);
        has_this = !(has_specifier(s, declared, Kw::static_) || d.name == kNameOperatorNew || d.name == kNameOperatorDelete ||
                     d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray);
        if (has_this && e->typer.cls != 0) {
            e->this_class = e->typer.this_type != 0 ? e->typer.this_type : type_record(s, tag_key(s, e->typer.cls), 0);
        }
    }
    if (ft.kind != TypeKind::Function) {
        fail(e, "a function with no type");
    } else if (has_this && e->this_class == 0) {
        fail(e, "a member function of a class that is not known");
    } else {
        // (One that takes any number of arguments is given them as any function is; reading
        // them, "va_start", is an expression not generated yet.)
        e->result = returned;
        bool comdat = false;
        // A definition's linkage is its first declaration's, which may be the one that says
        // static or inline; either says it here.
        const char* linkage = linkage_of(s, fn, inst, true, &comdat);
        if (m->debug && !has_nodebug(s, member_declaration(s, fn, inst)) && !has_nodebug(s, fn)) debug_begin(e, d.tok, debug_name(s, fn, m->scratch), name, fn, inst);
        putf(e->out, "define %s", linkage);
        if (returned != 0 && !is_unresolved(s, returned)) {
            // (A lambda of its own returned, "return [f]() {...};": its closure laid out now,
            // for how it is returned.)
            const Type rc = canonical_type(s, returned);
            if (rc.kind == TypeKind::Closure && rc.d == e->typer.body_inst && rc.d != 0) lambda_info(e, rc.a);
        }
        Passing result = result_passing(e->m, s, returned, has_this);
        bool is_constructor = d.name == kNameConstructor;
        if (is_constructor) {
            // A constructor returns the object's address.
            if (plain_layout(s, e->this_class) == nullptr) fail(e, "a constructor of a class that is not plain");
            result = Passing{};
            result.how = kPassVoid;
            put(e->out, str_lit("ptr"));
        } else if (result.how == kPassBad) {
            fail(e, "a function that returns this type");
        } else if (result.how == kPassScalar) {
            put_signature_type(e, returned, true);
        } else if (result.how != kPassVoid || !is_constructor) {
            put(e->out, str_from_cstr(result.how == kPassCoerced ? reg_type(result.scalar) : "void"));
        }
        putf(e->out, " @\"%.*s\"(", S(name));
        // The parameters, in order: each has a slot its argument is stored in.
        u32 params[kMaxCallArgs] = {};
        u32 count = 0;
        for (u32 child = d.first_child; child != 0 && e->why == nullptr; child = p->decls.data[child].next) {
            const Decl& pd = p->decls.data[child];
            if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].owner != fn) continue;
            if (pd.flags & kDeclPack) {
                // A parameter pack: in this instance, as many parameters as it has elements,
                // each with a slot of its own.
                u32 first = 0;
                u32 elements = 0;
                u32 types = 0;
                if (e->pack_param != 0 || !param_pack_range(s, child, inst, &first, &elements, &types) || first != count || count + elements > kMaxCallArgs) {
                    fail(e, "a function whose parameters are not all declared");
                    break;
                }
                e->pack_param = child;
                e->pack_first_slot = p->decls.count + 1;
                e->pack_count = elements;
                e->pack_type_at = types + first;
                for (u32 k = 0; k < elements; ++k) params[count++] = e->pack_first_slot + k;
                continue;
            }
            if (count == kMaxCallArgs) {
                fail(e, "a function with this many parameters");
                break;
            }
            params[count++] = child;
        }
        if (e->why == nullptr && count != ft.c) fail(e, "a function whose parameters are not all declared");
        bool first_param = true;
        if (has_this) {
            put(e->out, str_lit("ptr %this"));
            first_param = false;
        }
        if (result.how == kPassAddress) {
            putf(e->out, "%sptr sret([%u x i8]) align %u %%ret", first_param ? "" : ", ", result.size, result.align);
            first_param = false;
        }
        Passing passed[kMaxCallArgs] = {};
        for (u32 i = 0; i < count && e->why == nullptr; ++i) {
            if (!first_param) put(e->out, str_lit(", "));
            first_param = false;
            passed[i] = param_passing(e->m, s, s->type_lists.data[ft.b + i]);
            if (passed[i].how == kPassBad) {
                fail(e, "a parameter of this type");
            } else if (passed[i].how == kPassScalar) {
                put_signature_type(e, s->type_lists.data[ft.b + i], false);
            } else {
                put(e->out, str_from_cstr(passed[i].how == kPassAddress ? "ptr" : reg_type(passed[i].scalar)));
            }
            putf(e->out, " %%a%u", i);
        }
        // (A constructor of a class with virtual bases is told last whether it makes the whole object.)
        if (is_constructor && constructor_takes_flag(s, fn, inst)) put(e->out, str_lit(", i32 %is_most_derived"));
        if (ft.flags & kTypeVariadic) put(e->out, first_param ? str_lit("...") : str_lit(", ..."));
        putf(e->out, ")%s {\nL0:\n", comdat ? " comdat" : "");
        e->labels = 1;
        e->slots_at = arena_pos(e->out);  // where the temporaries' slots go once they are known
        if (has_this) {
            put(e->out, str_lit("  %this.addr = alloca ptr, align 8\n"));
            debug_var(e, 0, type_pointer(s, e->this_class), 1, false);
        }
        for (u32 i = 0; i < count && e->why == nullptr; ++i) {
            put(e->out, str_lit("  "));
            put_slot(e, params[i]);
            QualType param_type = s->type_lists.data[ft.b + i];
            if (passed[i].how == kPassScalar) {
                putf(e->out, " = alloca %s, align %u\n", mem_type(passed[i].scalar), scalar_align(passed[i].scalar));
                debug_var(e, params[i], param_type, i + 1 + (has_this ? 1 : 0), false);
            } else if (passed[i].how == kPassCoerced) {
                putf(e->out, " = alloca [%u x i8], align %u\n", passed[i].size, passed[i].align);
                debug_var(e, params[i], param_type, i + 1 + (has_this ? 1 : 0), false);
                // (An object with a destructor given in a register is this function's to destroy too.)
                char* own = static_cast<char*>(arena_push(e->scratch, 16, 1));
                int own_len = std::snprintf(own, 16, "%%v%u", params[i]);
                push_clean(e, Str{own, static_cast<u64>(own_len)}, param_type & ~kQualMask);
            } else {
                debug_var(e, params[i], param_type, i + 1 + (has_this ? 1 : 0), true);
                put(e->out, str_lit(" = alloca ptr, align 8\n"));
                e->indirect[e->indirect_count++] = params[i];
                // An object passed by value is this function's to destroy.
                char* incoming = static_cast<char*>(arena_push(e->scratch, 16, 1));
                int incoming_len = std::snprintf(incoming, 16, "%%a%u", i);
                push_clean(e, Str{incoming, static_cast<u64>(incoming_len)}, s->type_lists.data[ft.b + i] & ~kQualMask);
            }
        }
        u32 block = 0;
        for (u32 child = p->nodes.data[d.init].first; child != 0; child = p->nodes.data[child].next) {
            if (p->nodes.data[child].kind != NodeKind::MemInit) block = child;
        }
        e->is_constructor = is_constructor;
        e->is_destructor = d.name == kNameDestructor;
        if (e->is_destructor) {
            e->epilogue = e->labels++;
            if (plain_layout(s, e->this_class) == nullptr) fail(e, "a destructor of a class that is not plain");
        }
        if (p->nodes.data[d.init].op != 0) fail(e, "a function-try-block");
        e->body = block;
        put_local_slots(e, block, 0);
        if (has_this && e->why == nullptr) {
            // (An override of a function of a base that is not at the object's start is given
            // "this" where that base's table is: moved back to the object's start.)
            u64 shift = this_shift(s, fn, inst);
            if (shift != 0) {
                putf(e->out, "  %%this.start = getelementptr inbounds i8, ptr %%this, i64 -%llu\n  store ptr %%this.start, ptr %%this.addr, align 8\n",
                     static_cast<unsigned long long>(shift));
            } else {
                put(e->out, str_lit("  store ptr %this, ptr %this.addr, align 8\n"));
            }
        }
        for (u32 i = 0; i < count && e->why == nullptr; ++i) {
            if (passed[i].how == kPassScalar) {
                Val arg = {};
                arg.scalar = passed[i].scalar;
                char text[16] = {};
                int len = std::snprintf(text, sizeof(text), "%%a%u", i);
                arg.text = Str{text, static_cast<u64>(len)};
                char slot[16] = {};
                int slot_len = std::snprintf(slot, sizeof(slot), "%%v%u", params[i]);
                store(e, arg, Str{slot, static_cast<u64>(slot_len)});
            } else if (passed[i].how == kPassCoerced) {
                putf(e->out, "  store %s %%a%u, ptr %%v%u, align %u\n", reg_type(passed[i].scalar), i, params[i], passed[i].align);
            } else {
                putf(e->out, "  store ptr %%a%u, ptr %%v%u, align 8\n", i, params[i]);
            }
        }
        if (is_constructor) member_initializers(e, fn);
        if (e->is_destructor && e->why == nullptr) {
            // While it is being destroyed the object is one of this class: its table says so.
            const RecordLayout* own = plain_layout(s, e->this_class);
            if (own != nullptr && (own->flags & kLayoutPolymorphic)) {
                Str self = this_pointer(e);
                store_table(e, self, plain_layout(s, e->this_class));
            }
        }
        if (u32 special = defaulted_special(s, fn); special != 0 && e->why == nullptr) {
            defaulted_body(e, special, params, count);
        } else {
            statement(e, block);
        }
        labels_placed(e);
        if (e->why == nullptr && !e->terminated) leave(e);
        if (e->is_destructor && e->why == nullptr) {
            // After the body: the members, then the bases, last made first.
            begin_block(e, e->epilogue);
            Str self = this_pointer(e);
            const RecordLayout layout = *plain_layout(s, e->this_class);
            for (u32 i = layout.field_count; i-- > 0 && e->why == nullptr;) {
                u32 field = s->field_decls.data[layout.first_field + i];
                if (p->decls.data[field].kind != DeclKind::Field) continue;
                QualType field_type = decl_type(s, field, layout.inst);
                if (!needs_destruction(s, field_type, 0)) continue;
                destroy_object(e, offset_address(e, self, s->field_offsets.data[layout.first_field + i] / 8), field_type & ~kQualMask, 0);
            }
            // (Not the virtual bases: whoever ends the whole object ends those.)
            for (u32 i = layout.base_count - layout.vbase_count; i-- > 0 && e->why == nullptr;) {
                const BasePlace base = s->bases.data[layout.first_base + i];
                Why base_why = Why::None;
                const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
                if (bl == nullptr) continue;
                e->part = true;
                destroy_object(e, offset_address(e, self, base.offset), layout_type(s, bl), 0);
            }
            if (e->why == nullptr) {
                ensure_block(e);
                put(e->out, str_lit("  ret void\n"));
                e->terminated = true;
            }
        }
        if (is_constructor && e->why == nullptr && !e->terminated) {
            Str self = this_pointer(e);
            putf(e->out, "  ret ptr %.*s\n", S(self));
            e->terminated = true;
        }
        if (e->why == nullptr && e->slot_count != 0) {
            // The temporaries' slots, put in before everything after the block's label.
            u64 mark = arena_pos(e->scratch);
            for (u32 i = 0; i < e->slot_count; ++i) {
                putf(e->scratch, "  %%m%u = alloca [%u x i8], align %u\n", i, e->slot_sizes[i], e->slot_aligns[i] & ~kSlotZeroed);
                if (e->slot_aligns[i] & kSlotZeroed) putf(e->scratch, "  store i8 0, ptr %%m%u, align 1\n", i);
            }
            u64 len = arena_pos(e->scratch) - mark;
            u64 tail = arena_pos(e->out) - e->slots_at;
            arena_push(e->out, len, 1);
            std::memmove(e->out->base + e->slots_at + len, e->out->base + e->slots_at, tail);
            std::memcpy(e->out->base + e->slots_at, e->scratch->base + mark, len);
        }
        if (e->why == nullptr && !e->terminated) {
            Scalar sc = scalar_of(s, returned);
            if (sc.kind == kVoid) {
                put(e->out, str_lit("  ret void\n"));
            } else if (d.name != 0 && d.name < kNameSpecial && str_eq(ident_text(s, d.name), str_lit("main")) &&
                       p->scopes.data[d.scope].parent == 0) {
                put(e->out, str_lit("  ret i32 0\n"));  // main returns 0 if it does not say
            } else {
                put(e->out, str_lit("  unreachable\n"));  // flowing off the end has no meaning
            }
        }
        put(e->out, str_lit("}\n\n"));
        if (e->why == nullptr && comdat) putf(e->out, "$\"%.*s\" = comdat any\n\n", S(name));
    }
    bool ok = e->why == nullptr;
    if (!ok) {
        *why = e->why;
        arena_reset_to(m->out, start);
        // Its lambdas' functions went with it: a closure of one that reached another function
        // is not called there.
        for (u32 i = lambdas_before; i < m->lambdas.count; ++i) m->lambdas.data[i].emitted = false;
    }
    return ok;
}

// The address of a variable of a namespace or a static member, as a constant: "&X", through
// casts to `pointer`'s type that leave the address as it is ("(const FPropertyParamsBase*)
// &NewProp_X" in UHT's tables). Its mangled name, on the scratch arena; empty if `node` is not one.
Str address_constant(Module* m, u32 node, QualType pointer) {
    Sema* s = m->s;
    const Parser* p = s->p;
    for (u32 steps = 0; node != 0 && steps < 8; ++steps) {
        const Node& n = p->nodes.data[node];
        if (n.kind == NodeKind::Paren) {
            node = n.first;
        } else if ((n.kind == NodeKind::CStyleCast || n.kind == NodeKind::NamedCast) && n.first != 0) {
            node = p->nodes.data[n.first].next;
        } else {
            break;
        }
    }
    if (node == 0) return Str{};
    const Node& n = p->nodes.data[node];
    {
        // (A function, "&F" or "F", for an array of pointers to functions: its address.)
        u32 fn_node = n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Amp ? n.first : node;
        const Node& fn_named = p->nodes.data[fn_node];
        u32 fn = fn_named.kind == NodeKind::Name ? fn_named.ref : 0;
        const Type pc = canonical_type(s, pointer);
        if (fn != 0 && p->decls.data[fn].kind == DeclKind::Function && pc.kind == TypeKind::Pointer && canonical_type(s, pc.a).kind == TypeKind::Function &&
            p->scopes.data[p->decls.data[fn].scope].kind == ScopeKind::Namespace && !(p->decls.data[fn].flags & kDeclTemplated)) {
            // (Only one of that name: which of several the type picks is not followed here.)
            const u32* latest = p->names.find((u64{p->decls.data[fn].scope} << 32) | p->decls.data[fn].name);
            QualType fn_type = decl_type(s, fn, 0);
            bool one = true;
            for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64 && one; x = p->decls.data[x].prev_named, ++steps) {
                if (p->decls.data[x].scope != p->decls.data[fn].scope || x == fn) continue;
                QualType other = p->decls.data[x].kind == DeclKind::Function ? decl_type(s, x, 0) : 0;
                if (p->decls.data[x].kind == DeclKind::FunctionTemplate || (other != 0 && fn_type != 0 && canonical(s, other) != canonical(s, fn_type))) one = false;
            }
            if (!one || fn_type == 0 || is_unresolved(s, fn_type)) return Str{};
            u64 at = arena_pos(m->scratch);
            if (!sema_mangle(s, fn, 0, m->scratch)) return Str{};
            Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
            u32 index = note_used(m, name, fn, 0, true);
            m->used.data[index].by_address = true;
            u32 definition = definition_of(s, fn, 0);
            const Decl& dd = p->decls.data[definition];
            bool comdat = false;
            if (dd.init != 0 && p->nodes.data[dd.init].kind == NodeKind::Body && on_demand(s, definition, 0, &comdat)) {
                bool added = false;
                m->is_wanted.find_or_add(u64{definition}, 1, &added);
                if (added) m->wanted.push(Entity{definition, 0});
            }
            return name;
        }
    }
    if (n.kind != NodeKind::Unary || static_cast<Tok>(n.op) != Tok::Amp || n.first == 0) return Str{};
    const Node& named = p->nodes.data[n.first];
    u32 target = named.kind == NodeKind::Name ? named.ref : 0;
    if (target == 0 || p->decls.data[target].kind != DeclKind::Var) return Str{};
    const Decl& td = p->decls.data[target];
    ScopeKind home = p->scopes.data[td.scope].kind;
    bool static_member = home == ScopeKind::Class && has_specifier(s, member_declaration(s, target, 0), Kw::static_);
    if (home != ScopeKind::Namespace && !static_member) return Str{};
    if ((td.flags & kDeclTemplated) || (home == ScopeKind::Class && decl_is_dependent(s, td.parent))) return Str{};
    // (A cast between classes keeps the address only where one is not a base of the other at
    // another place.)
    QualType of = decl_type(s, target, 0);
    const Type pc = canonical_type(s, pointer);
    if (of == 0 || is_unresolved(s, of) || pc.kind != TypeKind::Pointer) return Str{};
    u64 offset = 0;
    bool down = false;
    if (canonical_type(s, of).kind == TypeKind::Record && canonical_type(s, pc.a).kind == TypeKind::Record &&
        class_offset(s, of & ~kQualMask, pc.a & ~kQualMask, &offset, &down) && offset != 0) {
        return Str{};
    }
    // (A static member declared constexpr in its class, with its value there: inline, defined
    // here with the first that names it.)
    if (static_member && td.parent == p->scopes.data[td.scope].owner && td.init != 0 && has_specifier(s, target, Kw::constexpr_) &&
        !made_at_start(m, target, 0, of)) {
        return Str{};
    }
    u64 at = arena_pos(m->scratch);
    if (!sema_mangle(s, target, 0, m->scratch)) return Str{};
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
    note_used(m, name, target, 0, false);
    return name;
}

// A variable of a namespace that is an array of whole numbers or of pointers: its definition
// if it has no initializer, or a list of constants (null, or a variable's address, for pointers).
void emit_array_variable(Module* m, u32 var, QualType type) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    const Type c = canonical_type(s, type);
    Scalar sc = scalar_of(s, c.a);
    if (c.b == 0) return;
    if ((sc.kind != kInt && sc.kind != kBool && sc.kind != kPointer) || c.b > 4096) {
        // An array of floating numbers, of objects or of arrays ("static const float Mono[] =
        // {...}", "const FVector Corners[8] = {...}"): its bytes where its initializer is all
        // constants, else made when the program starts; zero bytes where it has none.
        if (has_specifier(s, var, Kw::extern_) && d.init == 0) return;
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (d.init == 0 && zero_object(s, type, 0) && sema_size_align(s, type, &size, &align, &why) && size != 0) {
            u64 at = arena_pos(m->scratch);
            if (!sema_mangle(s, var, 0, m->scratch)) return;
            Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
            u32 index = note_used(m, name, var, 0, false);
            if (m->used.data[index].defined) return;
            bool comdat = false;
            const char* linkage = linkage_of(s, var, 0, false, &comdat);
            if (comdat) putf(m->out, "$\"%.*s\" = comdat any\n\n", S(name));
            putf(m->out, "@\"%.*s\" = %sglobal [%llu x i8] zeroinitializer%s, align %u\n\n", S(name), linkage, static_cast<unsigned long long>(size), comdat ? ", comdat" : "", align);
            m->used.data[index].defined = true;
            return;
        }
        emit_global_made(m, var, type, 0);
        return;
    }
    u64 mark = arena_pos(m->scratch);
    if (!sema_mangle(s, var, 0, m->scratch)) return;
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + mark, arena_pos(m->scratch) - mark};
    u32 index = note_used(m, name, var, 0, false);
    if (m->used.data[index].defined) return;
    if (has_specifier(s, var, Kw::extern_) && d.init == 0) return;
    u64 start = arena_pos(m->out);
    bool comdat = false;
    const char* linkage = linkage_of(s, var, 0, false, &comdat);
    // (A const one is a constant, as clang has it: in memory that is not written.)
    const bool is_constant = ((qt_quals(canonical(s, type)) | qt_quals(canonical(s, c.a))) & kQualConst) != 0;
    putf(m->out, "@\"%.*s\" = %s%s [%u x %s] ", S(name), linkage, is_constant ? "constant" : "global", c.b, mem_type(sc));
    u32 listed = 0;
    // (Characters from a string literal, "constexpr TCHAR Prefix[] = TEXT("TArray<")" or
    // "= {"abc"}": its bytes, as a variable whose value is computed is defined where it is a
    // constant.)
    u32 only = d.init != 0 && p->nodes.data[d.init].kind == NodeKind::InitList && p->nodes.data[d.init].first == p->nodes.data[d.init].last ? p->nodes.data[d.init].first : d.init;
    if (only != 0 && p->nodes.data[only].kind == NodeKind::String) {
        arena_reset_to(m->out, start);
        emit_global_made(m, var, type, 0);
        return;
    }
    if (d.init == 0 || (p->nodes.data[d.init].kind == NodeKind::InitList && p->nodes.data[d.init].first == 0)) {
        put(m->out, str_lit("zeroinitializer"));
    } else if (p->nodes.data[d.init].kind == NodeKind::InitList) {
        put(m->out, str_lit("["));
        bool ok = true;
        for (u32 item = p->nodes.data[d.init].first; item != 0 && ok; item = p->nodes.data[item].next, ++listed) {
            Value value = {};
            Why why = Why::None;
            NodeKind kind = p->nodes.data[item].kind;
            Str address = sc.kind == kPointer ? address_constant(m, item, c.a) : Str{};
            ok = listed < c.b && kind != NodeKind::Designator && kind != NodeKind::InitList &&
                 (address.len != 0 || kind == NodeKind::Nullptr || eval_node(s, item, Env{0, var}, &value, &why));
            u64 bits = sc.bits == 64 || sc.kind == kPointer ? value.bits : value.bits & ((1ull << sc.bits) - 1);
            if (ok && sc.kind == kPointer && bits != 0) ok = false;
            if (!ok) break;
            if (listed != 0) put(m->out, str_lit(", "));
            if (address.len != 0) {
                putf(m->out, "ptr @\"%.*s\"", S(address));
            } else if (sc.kind == kPointer) {
                put(m->out, str_lit("ptr null"));
            } else {
                putf(m->out, "%s %llu", mem_type(sc), static_cast<unsigned long long>(sc.kind == kBool ? (bits != 0 ? 1 : 0) : bits));
            }
        }
        // (Elements the list leaves out are zero.)
        for (u32 i = listed; ok && i < c.b; ++i) putf(m->out, "%s%s %s", i != 0 ? ", " : "", mem_type(sc), sc.kind == kPointer ? "null" : "0");
        if (!ok) {
            // (Elements of other kinds, string literals among them: written as the object's
            // bytes where they are constants, else made when the program starts.)
            arena_reset_to(m->out, start);
            emit_global_made(m, var, type, 0);
            return;
        }
        put(m->out, str_lit("]"));
    } else {
        arena_reset_to(m->out, start);
        emit_global_made(m, var, type, 0);
        return;
    }
    putf(m->out, ", align %u\n\n", scalar_align(sc));
    m->used.data[index].defined = true;
}

// A variable of a namespace: its definition if it has a constant initializer or none.
void emit_global_made(Module* m, u32 var, QualType type, u32 inst = 0);

// Whether this declaration of a variable says it is defined elsewhere: "extern int x;", or
// "extern "C" int x;", where the linkage named without braces declares only.
static bool says_extern(Sema* s, u32 var) {
    if (has_specifier(s, var, Kw::extern_)) return true;
    const DeclSyntax* sx = syntax_or_null(s, var);
    return sx != nullptr && sx->spec_first >= 2 && tok_is(s, sx->spec_first - 1, Tok::StringLiteral) && kw_at(s, sx->spec_first - 2) == Kw::extern_;
}

void emit_variable(Module* m, u32 var) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    if ((d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal | kDeclHidden)) || decl_is_dependent(s, var)) return;
    QualType type = decl_type(s, var, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    if (canonical_type(s, type).kind == TypeKind::Array && !(canonical_type(s, type).flags & kTypeIncomplete)) {
        emit_array_variable(m, var, type);
        return;
    }
    Scalar sc = scalar_of(s, type);
    bool object = canonical_type(s, type).kind == TypeKind::Record && d.init == 0 && !says_extern(s, var) &&
                  !has_specifier(s, var, Kw::inline_) && zero_object(s, type, 0);
    u32 target = is_reference(s, type) && d.init != 0 ? reference_target(s, var) : 0;
    if (object || target != 0) {
        // An object of plain bytes that starts as zero; a reference to one, which holds its address.
        u64 at = arena_pos(m->scratch);
        if (!sema_mangle(s, var, 0, m->scratch)) return;
        Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
        u32 index = note_used(m, name, var, 0, false);
        if (m->used.data[index].defined) return;
        Str to = {};
        if (target != 0) {
            u64 to_at = arena_pos(m->scratch);
            if (!sema_mangle(s, target, 0, m->scratch)) return;
            to = Str{reinterpret_cast<const char*>(m->scratch->base) + to_at, arena_pos(m->scratch) - to_at};
            note_used(m, to, target, 0, false);
        }
        index = note_used(m, name, var, 0, false);
        m->used.data[index].defined = true;
        bool comdat = false;
        const char* linkage = linkage_of(s, var, 0, false, &comdat);
        if (target != 0) {
            putf(m->out, "@\"%.*s\" = %sconstant ptr @\"%.*s\", align 8\n\n", S(name), linkage, S(to));
            return;
        }
        const RecordLayout* layout = plain_layout(s, type);
        putf(m->out, "@\"%.*s\" = %sglobal [%u x i8] zeroinitializer, align %u\n\n", S(name), linkage, layout->size, layout->align);
        return;
    }
    // (A static member's definition outside its class too, "const T C::Member = {...};".)
    bool static_member = p->scopes.data[d.scope].kind == ScopeKind::Class && d.parent != p->scopes.data[d.scope].owner;
    if (is_reference(s, type) && d.init != 0 && (p->scopes.data[d.scope].kind == ScopeKind::Namespace || static_member)) {
        // A reference bound when the program starts, to an object or a temporary.
        emit_global_made(m, var, type);
        return;
    }
    bool made_at_start = canonical_type(s, type).kind == TypeKind::Record && !says_extern(s, var) &&
                         (p->scopes.data[d.scope].kind == ScopeKind::Namespace || static_member);
    if (made_at_start) {
        emit_global_made(m, var, type);
        return;
    }
    if (canonical_type(s, type).kind == TypeKind::Closure && d.init != 0 && d.init == canonical_type(s, type).a &&
        p->scopes.data[d.scope].kind == ScopeKind::Namespace && tok_is(s, p->nodes.data[d.init].tok + 1, Tok::RSquare)) {
        // "auto F = [](...) { ... };": the closure of a lambda that captures nothing, which has
        // no bytes to set.
        u64 at = arena_pos(m->scratch);
        if (!sema_mangle(s, var, 0, m->scratch)) return;
        Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
        u32 index = note_used(m, name, var, 0, false);
        if (m->used.data[index].defined) return;
        m->used.data[index].defined = true;
        bool comdat = false;
        const char* linkage = linkage_of(s, var, 0, false, &comdat);
        bool is_const = (qt_quals(canonical(s, type)) & kQualConst) != 0;
        putf(m->out, "@\"%.*s\" = %s%s [1 x i8] zeroinitializer%s, align 1\n\n", S(name), linkage, is_const ? "constant" : "global", comdat ? ", comdat" : "");
        if (comdat) putf(m->out, "$\"%.*s\" = comdat any\n\n", S(name));
        return;
    }
    if (sc.kind == kNone || sc.kind == kVoid || is_reference(s, type)) return;
    u64 mark = arena_pos(m->scratch);
    if (!sema_mangle(s, var, 0, m->scratch)) return;
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + mark, arena_pos(m->scratch) - mark};
    u32 index = note_used(m, name, var, 0, false);
    if (m->used.data[index].defined) return;
    bool is_extern = says_extern(s, var);
    if (is_extern && d.init == 0) return;  // a declaration: defined elsewhere, or later here
    // The initializer's value, if it is a constant.
    u64 bits = 0;
    Str floating = str_lit("0.0");
    if (d.init != 0) {
        Value value = {};
        Why why = Why::None;
        // (A floating variable from a literal, "= -0.5f": that number.)
        u32 literal = d.init;
        // ("= x", "(x)" and "{x}" alike.)
        if ((p->nodes.data[literal].kind == NodeKind::ParenInit || p->nodes.data[literal].kind == NodeKind::InitList) && p->nodes.data[literal].first != 0 &&
            p->nodes.data[literal].first == p->nodes.data[literal].last) {
            literal = p->nodes.data[literal].first;
        }
        u32 value_node = literal;
        bool negative = false;
        for (u32 steps = 0; steps < 8 && sc.kind == kFloat; ++steps) {
            const Node& in = p->nodes.data[literal];
            bool minus = in.kind == NodeKind::Unary && static_cast<Tok>(in.op) == Tok::Minus;
            if ((in.kind != NodeKind::Paren && !minus) || in.first == 0) break;
            negative = negative != minus;
            literal = in.first;
        }
        const PpToken& number = tok_at(s, p->nodes.data[literal].tok);
        bool is_literal = sc.kind == kFloat && p->nodes.data[literal].kind == NodeKind::Number && number.kind == Tok::Number && !(number.flags & kTokHasUdSuffix);
        if (p->nodes.data[d.init].kind == NodeKind::Nullptr) {
            // (A null pointer: nothing to evaluate.)
        } else if (is_literal && float_text(s, m->scratch, p->nodes.data[literal].tok, sc.bits, negative, &floating)) {
            // (Written below.)
        } else if (sc.kind == kFloat || !eval_node(s, value_node, Env{0, var}, &value, &why) || value.object != 0) {
            // A value that is not a constant, or an address the evaluator keeps as one into an
            // object of its own (a string literal's): computed when the program starts, or
            // written as a constant there if it is one.
            if (p->scopes.data[d.scope].kind == ScopeKind::Namespace || static_member) {
                emit_global_made(m, var, type);
            } else {
                putf(m->out, "; not generated: the initializer of %.*s\n\n", S(name));
            }
            return;
        }
        bits = sc.bits == 64 || sc.kind == kPointer ? value.bits : value.bits & ((1ull << sc.bits) - 1);
        if (sc.kind == kPointer && bits != 0) {
            // An address ("const TCHAR* const X = TEXT("...")", "&Y"): written as a constant
            // where it is one, else computed when the program starts.
            if (p->scopes.data[d.scope].kind == ScopeKind::Namespace || static_member) {
                emit_global_made(m, var, type);
            } else {
                putf(m->out, "; not generated: the initializer of %.*s\n\n", S(name));
            }
            return;
        }
    }
    bool comdat = false;
    const char* linkage = linkage_of(s, var, 0, false, &comdat);
    if (comdat) putf(m->out, "$\"%.*s\" = comdat any\n\n", S(name));
    const bool is_constant = (qt_quals(canonical(s, type)) & kQualConst) != 0;
    putf(m->out, "@\"%.*s\" = %s%s %s ", S(name), linkage, is_constant ? "constant" : "global", mem_type(sc));
    if (sc.kind == kPointer) {
        put(m->out, str_lit("null"));
    } else if (sc.kind == kFloat) {
        put(m->out, floating);
    } else {
        putf(m->out, "%llu", static_cast<unsigned long long>(sc.kind == kBool ? (bits != 0 ? 1 : 0) : bits));
    }
    putf(m->out, "%s, align %u\n\n", comdat ? ", comdat" : "", scalar_align(sc));
    m->used.data[index].defined = true;
}

// ---- constant initializers -------------------------------------------------------------------
//
// An object in static storage whose initializer is all constants (UHT's tables: lists of
// numbers, string literals and the addresses of functions and of other tables) is written as
// its bytes, as clang writes it, and not made by a function when the program starts: its bytes,
// and the addresses in them, which the linker fills in.

struct ConstImage {
    u8* bytes;
    u64 size;
    Array<u64> address_at;  // where an address goes, in bytes from the start
    Array<Str> address_of;  // and what it is the address of: "@.str.3", "@\"name\""
};
UC_ASSERT_PLAIN_DATA(ConstImage);

static bool image_value(Emit* e, ConstImage* image, QualType type, u32 node, u64 offset, u32 depth);

// The address `node` writes, for a pointer of type `pointer`: a string literal's, a function's or
// a variable's ("&X", or an array "X" that becomes the address of its first element). Empty if
// it is not one of those.
static Str image_address(Emit* e, u32 node, QualType pointer) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 inner = node;
    for (u32 steps = 0; steps < 8 && inner != 0 && p->nodes.data[inner].kind == NodeKind::Paren; ++steps) inner = p->nodes.data[inner].first;
    if (inner != 0 && p->nodes.data[inner].kind == NodeKind::String) {
        Val v = string_literal(e, inner);
        if (e->why != nullptr || v.text.len == 0) return Str{};
        return v.text;
    }
    Str named = address_constant(e->m, node, pointer);
    if (named.len == 0 && inner != 0 && p->nodes.data[inner].kind == NodeKind::Name) {
        // An array of a namespace or a static member, named where a pointer is wanted.
        u32 target = p->nodes.data[inner].ref;
        if (target == 0 || p->decls.data[target].kind != DeclKind::Var || (p->decls.data[target].flags & kDeclTemplated)) return Str{};
        ScopeKind home = p->scopes.data[p->decls.data[target].scope].kind;
        bool static_member = home == ScopeKind::Class && has_specifier(s, member_declaration(s, target, 0), Kw::static_) && !decl_is_dependent(s, p->decls.data[target].parent);
        if (home != ScopeKind::Namespace && !static_member) return Str{};
        QualType of = decl_type(s, target, 0);
        if (of == 0 || is_unresolved(s, of) || canonical_type(s, of).kind != TypeKind::Array) return Str{};
        const Decl& td = p->decls.data[target];
        if (static_member && td.parent == p->scopes.data[td.scope].owner && td.init != 0 && has_specifier(s, target, Kw::constexpr_) &&
            !made_at_start(e->m, target, 0, of)) {
            // (A static member declared constexpr in its class, with its value there: inline,
            // defined here with the first that names it.)
            return Str{};
        }
        u64 at = arena_pos(e->scratch);
        if (!sema_mangle(s, target, 0, e->scratch)) return Str{};
        named = Str{reinterpret_cast<const char*>(e->scratch->base) + at, arena_pos(e->scratch) - at};
        note_used(e->m, named, target, 0, false);
    }
    if (named.len == 0) return Str{};
    char* text = static_cast<char*>(arena_push(e->scratch, named.len + 3, 1));
    text[0] = '@';
    text[1] = '"';
    std::memcpy(text + 2, named.data, named.len);
    text[named.len + 2] = '"';
    return Str{text, named.len + 3};
}

static bool image_scalar(Emit* e, ConstImage* image, QualType type, u32 node, u64 offset, u32 depth = 0) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Scalar sc = scalar_of(s, type);
    if (sc.kind == kNone || sc.kind == kVoid || sc.kind == kVector || is_reference(s, type) || depth > 8) return false;
    u32 bytes = sc.kind == kPointer ? 8 : sc.kind == kBool ? 1 : sc.bits / 8;
    if (bytes == 0 || offset + bytes > image->size) return false;
    if (p->nodes.data[node].kind == NodeKind::Nullptr) return true;
    if (sc.kind == kFloat) {
        // A float's four bytes or a double's eight, of the value the evaluator works out.
        double d = 0;
        if ((bytes != 4 && bytes != 8) || !eval_floating_node(s, node, e->typer.env, &d)) return false;
        u64 bits = 0;
        if (bytes == 4) {
            float f = static_cast<float>(d);
            u32 b32 = 0;
            std::memcpy(&b32, &f, sizeof(b32));
            bits = b32;
        } else {
            std::memcpy(&bits, &d, sizeof(bits));
        }
        for (u32 i = 0; i < bytes; ++i) image->bytes[offset + i] = static_cast<u8>(bits >> (8 * i));
        return true;
    }
    if (sc.kind == kPointer) {
        Str address = image_address(e, node, type);
        if (address.len != 0) {
            image->address_at.push(offset);
            image->address_of.push(address);
            return true;
        }
        if (e->why != nullptr) return false;
        // Another const pointer of a namespace, "= COLOR_DARK_WHITE": what it holds.
        u32 inner = node;
        while (inner != 0 && p->nodes.data[inner].kind == NodeKind::Paren) inner = p->nodes.data[inner].first;
        u32 target = inner != 0 && p->nodes.data[inner].kind == NodeKind::Name ? p->nodes.data[inner].ref : 0;
        if (target != 0 && p->decls.data[target].kind == DeclKind::Var && !(p->decls.data[target].flags & kDeclTemplated) &&
            p->scopes.data[p->decls.data[target].scope].kind == ScopeKind::Namespace) {
            const Decl& td = p->decls.data[target];
            QualType held = decl_type(s, target, 0);
            u32 init = td.init;
            if (init != 0 && (p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::ParenInit) && p->nodes.data[init].first != 0 &&
                p->nodes.data[init].first == p->nodes.data[init].last) {
                init = p->nodes.data[init].first;
            }
            if (held != 0 && !is_unresolved(s, held) && (qt_quals(canonical(s, held)) & kQualConst) && scalar_of(s, held).kind == kPointer && init != 0) {
                return image_scalar(e, image, type, init, offset, depth + 1);
            }
        }
    }
    Value value = {};
    Why why = Why::None;
    if (!eval_node(s, node, e->typer.env, &value, &why) || value.object != 0) return false;
    if (sc.kind == kPointer && value.bits != 0) return false;
    u64 bits = sc.kind == kBool ? (value.bits != 0 ? 1 : 0) : value.bits;
    for (u32 i = 0; i < bytes; ++i) image->bytes[offset + i] = static_cast<u8>(bits >> (8 * i));
    return true;
}

static bool image_record(Emit* e, ConstImage* image, QualType type, u32 node, u64 offset, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const RecordLayout* found = plain_layout(s, type);
    if (found == nullptr || (found->flags & (kLayoutUserCtorDtor | kLayoutPolymorphic | kLayoutUnion | kLayoutVbptr)) || found->vbase_count != 0) return false;
    if (needs_destruction(s, type, 0) || offset + found->size > image->size) return false;
    const RecordLayout layout = *found;
    u32 scope = p->decls.data[layout.decl].own_scope;
    if (scope == 0 || p->names.find((u64{scope} << 32) | kNameConstructor) != nullptr) return false;
    if (p->nodes.data[node].kind != NodeKind::InitList) return false;
    u32 item = p->nodes.data[node].first;
    // Bases first, each from a list of its own; then the members in order. What the list leaves
    // out is zero, where nothing else is said of it.
    for (u32 b = 0; b < layout.base_count; ++b) {
        const BasePlace base = s->bases.data[layout.first_base + b];
        Why why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &why);
        if (bl == nullptr) return false;
        QualType base_type = layout_type(s, bl);
        if (item == 0) {
            if (!zero_object(s, base_type, 0)) return false;
            continue;
        }
        if (p->nodes.data[item].kind != NodeKind::InitList || !image_record(e, image, base_type, item, offset + base.offset, depth + 1)) return false;
        item = p->nodes.data[item].next;
    }
    for (u32 i = 0; i < layout.field_count; ++i) {
        u32 field = s->field_decls.data[layout.first_field + i];
        const Decl& fd = p->decls.data[field];
        if (fd.kind != DeclKind::Field) return false;  // (an unnamed struct or union)
        bool bit_field = false;
        field_bit_width(s, field, layout.inst, &bit_field);
        u64 bits = s->field_offsets.data[layout.first_field + i];
        QualType field_type = decl_type(s, field, layout.inst);
        if (bit_field || bits % 8 != 0 || field_type == 0 || is_unresolved(s, field_type)) return false;
        if (item == 0) {
            if (fd.init != 0 || !zero_object(s, field_type, 0)) return false;
            continue;
        }
        NodeKind kind = p->nodes.data[item].kind;
        if (kind == NodeKind::Designator || kind == NodeKind::Pack) return false;
        // (A member that is a class or an array takes a list in braces of its own.)
        Type fc = canonical_type(s, field_type);
        if ((fc.kind == TypeKind::Record || fc.kind == TypeKind::Array) && kind != NodeKind::InitList) return false;
        if (!image_value(e, image, field_type, item, offset + bits / 8, depth + 1)) return false;
        item = p->nodes.data[item].next;
    }
    return item == 0;
}

static bool image_value(Emit* e, ConstImage* image, QualType type, u32 node, u64 offset, u32 depth) {
    Sema* s = e->s;
    const Parser* p = s->p;
    if (depth > 16 || node == 0) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Record) return image_record(e, image, type, node, offset, depth);
    if (c.kind == TypeKind::Array) {
        if (c.flags & kTypeIncomplete) return false;
        // An array of characters from a string literal, "= TEXT("TArray<")" or "= {"abc"}": its
        // characters, and zeros after them if the array is longer.
        u32 literal = node;
        if (p->nodes.data[literal].kind == NodeKind::InitList && p->nodes.data[literal].first != 0 && p->nodes.data[literal].first == p->nodes.data[literal].last) {
            literal = p->nodes.data[literal].first;
        }
        Scalar element = scalar_of(s, c.a);
        if (p->nodes.data[literal].kind == NodeKind::String && element.kind == kInt) {
            Val chars = string_literal(e, literal);
            const u32* known = e->m->string_of_node.find(u64{literal});
            if (e->why != nullptr || chars.text.len == 0 || known == nullptr || *known == 0) return false;
            Str bytes = e->m->strings.data[*known - 1];
            if (e->m->string_units.data[*known - 1] * 8u != element.bits) return false;
            u64 whole = static_cast<u64>(c.b) * (element.bits / 8);
            // (The zero that ends the literal is left out where the array is just long enough
            // for its characters.)
            if (bytes.len > whole + element.bits / 8) return false;
            std::memcpy(image->bytes + offset, bytes.data, bytes.len < whole ? bytes.len : whole);
            return true;
        }
        if (p->nodes.data[node].kind != NodeKind::InitList) return false;
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (!sema_size_align(s, c.a, &size, &align, &why) || size == 0) return false;
        bool of_lists = canonical_type(s, c.a).kind == TypeKind::Record || canonical_type(s, c.a).kind == TypeKind::Array;
        u64 index = 0;
        for (u32 item = p->nodes.data[node].first; item != 0; item = p->nodes.data[item].next, ++index) {
            NodeKind kind = p->nodes.data[item].kind;
            if (index >= c.b || kind == NodeKind::Designator || kind == NodeKind::Pack || (of_lists && kind != NodeKind::InitList)) return false;
            if (!image_value(e, image, c.a, item, offset + index * size, depth + 1)) return false;
        }
        // (Elements the list leaves out are zero.)
        return index == c.b || zero_object(s, c.a, 0);
    }
    u32 item = node;
    // ("{x}" for a number: x.)
    if (p->nodes.data[item].kind == NodeKind::InitList) {
        if (p->nodes.data[item].first == 0) return true;
        if (p->nodes.data[item].first != p->nodes.data[item].last) return false;
        item = p->nodes.data[item].first;
    }
    return image_scalar(e, image, type, item, offset);
}

// "[n x i8] c"..."" for bytes [from, to) of an image: those that are not plain characters as
// two hexadecimal digits.
static void put_image_bytes(Arena* out, const u8* bytes, u64 from, u64 to) {
    putf(out, "[%llu x i8] c\"", static_cast<unsigned long long>(to - from));
    for (u64 k = from; k < to; ++k) {
        u8 ch = bytes[k];
        if (ch >= 32 && ch < 127 && ch != '"' && ch != '\\') {
            *static_cast<u8*>(arena_push(out, 1, 1)) = ch;
        } else {
            putf(out, "\\%02X", ch);
        }
    }
    put(out, str_lit("\""));
}

// The lambdas written in a variable's initializer `node`, typed first, where they are written:
// each is then known to be the variable's, which the evaluator's judging of a conversion of its
// closure needs, "static const H Helper([]{ ... });".
static void type_lambdas_in(Emit* e, u32 node, u32 depth) {
    const Parser* p = e->s->p;
    if (node == 0 || depth > 16) return;
    if (p->nodes.data[node].kind == NodeKind::Lambda) {
        (void)body_expr(&e->typer, node);
        return;
    }
    for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) type_lambdas_in(e, child, depth + 1);
}

// Writes the definition of variable `name` with `linkage` as the constant bytes its
// initializer `init` gives an object of `type`, if every part of it is a constant. Nothing is
// written, and false returned, if one is not.
static bool constant_definition(Emit* e, Str name, const char* linkage, bool comdat, bool is_constant, QualType type, u32 var, u32 inst, u64 size, u32 align) {
    Sema* s = e->s;
    const Parser* p = s->p;
    u32 init = p->decls.data[var].init;
    if (size == 0 || size > (1u << 22)) return false;
    ConstImage image = {};
    image.size = size;
    image.bytes = push_array_zero<u8>(e->scratch, size);
    image.address_at.init(e->scratch, 16);
    image.address_of.init(e->scratch, 16);
    // (A list of initializers, or one value of a number or a pointer: = L"0000".)
    Scalar held = scalar_of(s, type);
    // (Or a string literal, for an array of characters: = TEXT("TArray<").)
    bool listed = init != 0 && (p->nodes.data[init].kind == NodeKind::InitList || p->nodes.data[init].kind == NodeKind::String ||
                                (held.kind != kNone && held.kind != kVoid && held.kind != kVector));
    if (!listed || !image_value(e, &image, type, init, 0, 0)) {
        // (The string literals it wrote stay, unused: LLVM drops them.)
        e->why = nullptr;
        image.address_at.count = 0;
        image.address_of.count = 0;
        // An object a constexpr constructor makes, which the evaluator works out: its bytes.
        // (Only a const one: one that may be written could be written before it is made.)
        if (!is_constant || !constant_variable_bytes(s, var, inst, type, image.bytes, size)) return false;
    }
    Arena* out = e->m->out;
    if (comdat) putf(out, "$\"%.*s\" = comdat any\n\n", S(name));
    putf(out, "@\"%.*s\" = %s%s ", S(name), linkage, is_constant ? "constant" : "global");
    // The bytes between the addresses, in order: "<{ [n x i8] c"...", ptr @x, ... }>".
    // (Sorted by where they go: the list is short.)
    for (u32 i = 1; i < image.address_at.count; ++i) {
        for (u32 j = i; j > 0 && image.address_at.data[j - 1] > image.address_at.data[j]; --j) {
            u64 at = image.address_at.data[j];
            image.address_at.data[j] = image.address_at.data[j - 1];
            image.address_at.data[j - 1] = at;
            Str of = image.address_of.data[j];
            image.address_of.data[j] = image.address_of.data[j - 1];
            image.address_of.data[j - 1] = of;
        }
    }
    if (image.address_at.count == 0) {
        put_image_bytes(out, image.bytes, 0, size);
    } else {
        // The type, then the value.
        for (u32 pass = 0; pass < 2; ++pass) {
            put(out, str_lit("<{ "));
            u64 at = 0;
            bool first = true;
            for (u32 i = 0; i <= image.address_at.count; ++i) {
                u64 next = i < image.address_at.count ? image.address_at.data[i] : size;
                if (next > at) {
                    if (!first) put(out, str_lit(", "));
                    first = false;
                    if (pass == 0) {
                        putf(out, "[%llu x i8]", static_cast<unsigned long long>(next - at));
                    } else {
                        put_image_bytes(out, image.bytes, at, next);
                    }
                }
                if (i == image.address_at.count) break;
                if (!first) put(out, str_lit(", "));
                first = false;
                put(out, str_lit("ptr"));
                if (pass == 1) {
                    put(out, str_lit(" "));
                    put(out, image.address_of.data[i]);
                }
                at = next + 8;
            }
            put(out, str_lit(" }>"));
            if (pass == 0) put(out, str_lit(" "));
        }
    }
    putf(out, "%s, align %u\n\n", comdat ? ", comdat" : "", align);
    return true;
}

// A variable of a namespace whose value is computed when the program starts (an object made by
// a constructor, a number from a call): defined as zero bytes, and a function "global.init.<n>"
// that llvm.global_ctors runs computes it, and has it ended when the program ends if it must
// be. One that cannot be computed is noted in Module::failed_globals, and is not defined.
void emit_global_made(Module* m, u32 var, QualType type, u32 inst) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    // (A variable template's specialization, `inst`, is each object file's that uses it, as an
    // inline variable is.)
    bool is_inline = inst != 0 || has_specifier(s, var, Kw::inline_);
    // (So is a static member declared constexpr in its class: inline.)
    if (p->scopes.data[d.scope].kind == ScopeKind::Class && d.parent == p->scopes.data[d.scope].owner && has_specifier(s, var, Kw::constexpr_)) is_inline = true;
    if (d.init == 0 && zero_object(s, type, 0) && !is_inline) return;  // (defined above, as zero)
    u64 at = arena_pos(m->scratch);
    if (!sema_mangle(s, var, inst, m->scratch)) {
        m->failed_globals.push(var);
        return;
    }
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
    u32 index = note_used(m, name, var, inst, false);
    if (m->used.data[index].defined) return;
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    QualType held = canonical(s, type) & ~kQualMask;
    bool object = canonical_type(s, held).kind == TypeKind::Record;
    if (!sema_size_align(s, held, &size, &align, &why) || size == 0 || (object && plain_layout(s, held) == nullptr)) {
        m->failed_globals.push(var);
        return;
    }
    u64 start = arena_pos(m->out);
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->fn = var;
    e->inst = inst;
    e->fn_start = start;
    e->labels = 1;
    pack_end(s, s->pack_subs.count);
    body_begin(s, &e->typer, var, inst);
    type_lambdas_in(e, d.init, 0);
    // One whose initializer is all constants is those bytes, as clang has it: nothing made
    // when the program starts.
    bool reference = is_reference(s, held);
    if (!needs_destruction(s, held, 0) && !reference) {
        const Type hc = canonical_type(s, held);
        QualType element = hc.kind == TypeKind::Array ? canonical(s, hc.a) : canonical(s, type);
        bool is_constant = ((qt_quals(canonical(s, type)) | qt_quals(element)) & kQualConst) != 0;
        bool comdat = is_inline;
        const char* linkage = is_inline ? "linkonce_odr dso_local " : linkage_of(s, var, 0, false, &comdat);
        if (constant_definition(e, name, linkage, comdat, is_constant, held, var, inst, size, align)) {
            index = note_used(m, name, var, inst, false);
            m->used.data[index].defined = true;
            return;
        }
    }
    // An inline variable is each object file's that uses it, kept once in the program by its
    // comdat, which keeps the function that makes it too ("??__E" and the variable's name).
    Str init_name = {};
    if (is_inline) {
        // (A static member's is named by its whole mangled name, as clang names it:
        // "??__E?TypeName@?$Policy@H@@2VFName@@B@@YAXXZ".)
        bool member = p->scopes.data[d.scope].kind == ScopeKind::Class;
        u64 name_at = arena_pos(m->scratch);
        putf(m->scratch, "??__E%.*s@@YAXXZ", static_cast<int>(member ? name.len : name.len - 1), member ? name.data : name.data + 1);
        init_name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    } else {
        u64 name_at = arena_pos(m->scratch);
        putf(m->scratch, "global.init.%u", m->global_inits);
        init_name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    }
    // An inline constant of a namespace ("inline constexpr VectorRegister4Float FloatOne = ...;",
    // "inline const TCHAR* const COLOR_RED = ..."): the translation unit's own copy, made by a function of its
    // own that no comdat ties to the variable. Then LLVM's GlobalOpt runs that function while
    // compiling and makes the variable a constant, as clang makes it in the first place; an
    // inline variable shared by the program, as such a constant would be, is not one it may
    // change. (Its initializer has no effect but its value: copies in other object files are
    // the same.)
    bool own_copy = is_inline && p->scopes.data[d.scope].kind == ScopeKind::Namespace && (has_specifier(s, var, Kw::constexpr_) || (d.init != 0 && (qt_quals(canonical(s, type)) & kQualConst) != 0)) &&
                    !needs_destruction(s, held, 0);
    if (own_copy) is_inline = false;
    bool zero_inline = is_inline && d.init == 0 && zero_object(s, type, 0);
    if (zero_inline) {
        putf(m->out, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr dso_local global [%llu x i8] zeroinitializer, comdat, align %u\n\n", S(name), S(name),
             static_cast<unsigned long long>(size), align);
        index = note_used(m, name, var, inst, false);
        m->used.data[index].defined = true;
        return;
    }
    putf(m->out, "define %s void @\"%.*s\"() %s{\nL0:\n", is_inline ? "linkonce_odr dso_local" : "internal", S(init_name), is_inline ? "comdat " : "");
    e->slots_at = arena_pos(m->out);
    char* text = static_cast<char*>(arena_push(m->scratch, name.len + 3, 1));
    text[0] = '@';
    text[1] = '"';
    std::memcpy(text + 2, name.data, name.len);
    text[name.len + 2] = '"';
    Str place = Str{text, name.len + 3};
    u32 init = d.init;
    // (A reference bound to a temporary: the temporary is a variable of its own that lives as
    // long as the reference, named "?$RT1@" and the reference's name without its "?", as clang
    // names it.)
    Str temporary = {};
    u64 temporary_size = 0;
    u32 temporary_align = 0;
    if (reference) {
        QualType referred = canonical(s, canonical_type(s, held).a) & ~kQualMask;
        const Node& in = p->nodes.data[init];
        u32 single = (in.kind == NodeKind::ParenInit || in.kind == NodeKind::InitList) && in.first != 0 && in.first == in.last ? in.first : init;
        Expr typed = in.kind == NodeKind::InitList && single == init ? Expr{} : body_expr(&e->typer, single);
        QualType from = canonical(s, typed.type) & ~kQualMask;
        u64 offset = 0;
        bool down = false;
        bool binds = typed.type != 0 && typed.category != kPrvalue &&
                     (from == referred || (canonical_type(s, from).kind == TypeKind::Record && canonical_type(s, referred).kind == TypeKind::Record &&
                                           class_offset(s, from, referred, &offset, &down) && !down));
        Str bound = {};
        if (binds) {
            Val referent = with_address(e, expr(e, single));
            if (e->why == nullptr && !referent.is_lvalue) fail(e, "a reference of a namespace bound to a temporary");
            bound = reference_to(e, referent, referred);
        } else if (typed.type != 0 && canonical_type(s, from).kind == TypeKind::Record && from != referred) {
            fail(e, "a reference of a namespace bound to a temporary of another class");
        } else if (!sema_size_align(s, referred, &temporary_size, &temporary_align, &why) || temporary_size == 0 ||
                   (canonical_type(s, referred).kind == TypeKind::Record && plain_layout(s, referred) == nullptr)) {
            fail(e, "a reference of a namespace bound to a temporary of this type");
        } else {
            u64 temporary_at = arena_pos(m->scratch);
            putf(m->scratch, "@\"?$RT1@%.*s\"", static_cast<int>(name.len - 1), name.data + 1);
            temporary = Str{reinterpret_cast<const char*>(m->scratch->base) + temporary_at, arena_pos(m->scratch) - temporary_at};
            if (canonical_type(s, referred).kind == TypeKind::Record) {
                construct_into(e, referred, single == init ? init : single, single == init && in.kind == NodeKind::InitList, temporary);
            } else {
                Val value = convert(e, rvalue(e, single), referred, false);
                store(e, value, temporary);
            }
            bound = temporary;
            held = referred;  // (what is ended when the program ends, if anything)
        }
        if (e->why == nullptr) {
            ensure_block(e);
            putf(e->out, "  store ptr %.*s, ptr %.*s, align 8\n", S(bound), S(place));
        }
    } else if (object) {
        NodeKind kind = init != 0 ? p->nodes.data[init].kind : NodeKind::None;
        bool direct = kind == NodeKind::ParenInit || kind == NodeKind::InitList;
        construct_into(e, held, init, direct, place);
    } else if (init != 0 && canonical_type(s, held).kind == TypeKind::Array && p->nodes.data[init].kind == NodeKind::InitList) {
        // An array from its list (UHT's metadata pairs).
        array_into(e, init, place, held);
    } else if (init != 0) {
        const Node& in = p->nodes.data[init];
        if ((in.kind == NodeKind::ParenInit || in.kind == NodeKind::InitList) && in.first != 0 && in.first == in.last) init = in.first;
        Val value = convert(e, rvalue(e, init), held, false);
        store(e, value, place);
    } else if (canonical_type(s, held).kind == TypeKind::Array && canonical_type(s, canonical_type(s, held).a).kind == TypeKind::Record &&
               canonical_type(s, held).b <= 256) {
        // An array of objects with no initializer ("FString GSplashScreenFileNames[N];"): each
        // made by its default constructor, in order.
        const Type hc = canonical_type(s, held);
        QualType element = hc.a & ~kQualMask;
        u64 element_size = 0;
        u32 element_align = 0;
        Why element_why = Why::None;
        if (!sema_size_align(s, element, &element_size, &element_align, &element_why)) fail(e, "a variable with no initializer");
        for (u32 i = 0; i < hc.b && e->why == nullptr; ++i) construct_into(e, element, 0, false, offset_address(e, place, i * element_size));
    } else {
        fail(e, "a variable with no initializer");
    }
    flush_temps(e);
    if (e->why == nullptr && (!reference || temporary.len != 0) && needs_destruction(s, held, 0)) {
        ensure_block(e);
        Str registered = temp_name(e);
        putf(e->out, "  %.*s = call i32 @atexit(ptr @\"static.end.%u\")\n", S(registered), m->static_end_names.count);
        m->static_end_names.push(reference ? temporary : place);
        m->static_end_types.push(held);
        m->uses_atexit = true;
    }
    if (e->why == nullptr && e->slot_count != 0) {
        u64 mark = arena_pos(e->scratch);
        for (u32 i = 0; i < e->slot_count; ++i) {
            putf(e->scratch, "  %%m%u = alloca [%u x i8], align %u\n", i, e->slot_sizes[i], e->slot_aligns[i] & ~kSlotZeroed);
            if (e->slot_aligns[i] & kSlotZeroed) putf(e->scratch, "  store i8 0, ptr %%m%u, align 1\n", i);
        }
        u64 len = arena_pos(e->scratch) - mark;
        u64 tail = arena_pos(e->out) - e->slots_at;
        arena_push(e->out, len, 1);
        std::memmove(e->out->base + e->slots_at + len, e->out->base + e->slots_at, tail);
        std::memcpy(e->out->base + e->slots_at, e->scratch->base + mark, len);
    }
    if (e->why != nullptr) {
        const char* reason = e->why;
        arena_reset_to(m->out, start);
        putf(m->out, "; not generated: the initializer of %.*s: %s\n\n", S(name), reason);
        m->failed_globals.push(var);
        return;
    }
    ensure_block(e);
    put(m->out, str_lit("  ret void\n}\n\n"));
    ++m->global_inits;
    m->global_init_names.push(init_name);
    m->global_init_keys.push(is_inline ? name : Str{});
    if (temporary.len != 0) {
        // (Its own comdat, for an inline reference's.)
        if (is_inline) putf(m->out, "$%.*s = comdat any\n\n", static_cast<int>(temporary.len - 1), temporary.data + 1);
        putf(m->out, "%.*s = %s global [%llu x i8] zeroinitializer%s, align %u\n\n", S(temporary), is_inline ? "linkonce_odr dso_local" : "internal",
             static_cast<unsigned long long>(temporary_size), is_inline ? ", comdat" : "", temporary_align);
    }
    if (is_inline) {
        putf(m->out, "$\"%.*s\" = comdat any\n\n$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr dso_local global [%llu x i8] zeroinitializer, comdat, align %u\n\n",
             S(init_name), S(name), S(name), static_cast<unsigned long long>(size), align);
        index = note_used(m, name, var, inst, false);
        m->used.data[index].defined = true;
        return;
    }
    bool comdat = false;
    const char* linkage = own_copy ? "internal " : linkage_of(s, var, 0, false, &comdat);
    putf(m->out, "@\"%.*s\" = %sglobal [%llu x i8] zeroinitializer, align %u\n\n", S(name), linkage, static_cast<unsigned long long>(size), align);
    index = note_used(m, name, var, inst, false);
    m->used.data[index].defined = true;
}

// The declaration of a function the module calls and does not define.
void declare_function(Module* m, const Used& used) {
    Sema* s = m->s;
    QualType type = decl_type(s, used.decl, used.inst);
    Type ft = canonical_type(s, type);
    const Decl& d = s->p->decls.data[used.decl];
    // A conversion function's type has no result: it returns what it converts to.
    if (ft.kind == TypeKind::Function && d.name == kNameConversion) ft.a = conversion_target(s, used.decl, used.inst);
    bool has_object = false;
    if (home_scope(s->p, used.decl).kind == ScopeKind::Class) {
        has_object = !(has_specifier(s, member_declaration(s, used.decl, used.inst), Kw::static_) || d.name == kNameOperatorNew || d.name == kNameOperatorDelete ||
                       d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray);
    }
    // One that could not be generated may be here without a call of it having been: its types
    // are then ones a call cannot have, and it needs no declaration.
    if (ft.kind != TypeKind::Function) return;
    Passing result = result_passing(m, s, ft.a, has_object);
    if (d.name == kNameConstructor) {
        result = Passing{};
        result.how = kPassScalar;
        result.scalar = Scalar{kPointer, 64, false};
    }
    bool callable = result.how != kPassBad;
    for (u32 i = 0; callable && i < ft.c; ++i) callable = param_passing(m, s, s->type_lists.data[ft.b + i]).how != kPassBad;
    if (!callable) {
        // Nothing here calls it, but a table may hold its address: any type does for that.
        if (used.by_address) putf(m->out, "declare dso_local void @\"%.*s\"()\n\n", S(used.name));
        return;
    }
    Emit emit = {};
    emit.s = s;
    emit.out = m->out;
    put(m->out, str_lit("declare dso_local "));
    if (d.name == kNameConstructor) {
        put(m->out, str_lit("ptr"));
    } else if (result.how == kPassScalar) {
        put_signature_type(&emit, ft.a, true);
    } else {
        put(m->out, str_from_cstr(result.how == kPassCoerced ? reg_type(result.scalar) : "void"));
    }
    putf(m->out, " @\"%.*s\"(", S(used.name));
    bool first = true;
    if (has_object) {
        put(m->out, str_lit("ptr"));
        first = false;
    }
    if (result.how == kPassAddress) {
        putf(m->out, "%sptr sret([%u x i8]) align %u", first ? "" : ", ", result.size, result.align);
        first = false;
    }
    for (u32 i = 0; i < ft.c; ++i) {
        if (!first) put(m->out, str_lit(", "));
        first = false;
        Passing pass = param_passing(m, s, s->type_lists.data[ft.b + i]);
        if (pass.how == kPassScalar) {
            put_signature_type(&emit, s->type_lists.data[ft.b + i], false);
        } else {
            put(m->out, str_from_cstr(pass.how == kPassAddress ? "ptr" : reg_type(pass.scalar)));
        }
    }
    if (constructor_takes_flag(s, used.decl, used.inst)) put(m->out, str_lit(", i32"));
    if (ft.flags & kTypeVariadic) put(m->out, first ? str_lit("...") : str_lit(", ..."));
    put(m->out, str_lit(")\n\n"));
}

}  // namespace


// The destructor "delete" calls for class `type`: it destroys the object and then, if its
// second argument is not 0, frees it; it returns the object's address.
static void emit_deleter(Module* m, QualType type) {
    Sema* s = m->s;
    Str name = deleter_name(m, type);
    Why why = Why::None;
    const RecordLayout* found = sema_type_layout(s, type, &why);
    if (name.len == 0 || found == nullptr) return;
    u32 size = found->size;
    u32 align = found->align;
    u32 cls = found->decl;
    u32 inst = found->inst;
    // A class that frees its own objects (an operator delete of its own, or a base's): the
    // one that takes the object's address alone, or else the one that takes its size too.
    u32 own_delete = 0;
    u32 delete_inst = 0;
    u32 frees = 0;       // the operator delete called, 0 for the global one
    bool frees_sized = false;
    Found has_own = lookup_in_class(s, cls, inst, kNameOperatorDelete, &own_delete, &delete_inst, &why, 0);
    if (has_own == Found::Yes) {
        const Parser* p = s->p;
        u32 scope = p->decls.data[own_delete].scope;
        const u32* latest = p->names.find((u64{scope} << 32) | kNameOperatorDelete);
        u32 sized = 0;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
            QualType dt = decl_type(s, x, delete_inst);
            const Type ft = dt != 0 && !is_unresolved(s, dt) ? canonical_type(s, dt) : Type{};
            if (ft.kind != TypeKind::Function || ft.c == 0 || (ft.flags & kTypeVariadic)) continue;
            if (ft.c == 1) frees = x;
            Scalar second = ft.c == 2 ? scalar_of(s, s->type_lists.data[ft.b + 1]) : Scalar{};
            if (ft.c == 2 && second.kind == kInt && second.bits == 64 && !second.is_signed) sized = x;
        }
        if (frees == 0 && sized != 0) {
            frees = sized;
            frees_sized = true;
        }
    }
    if (has_own != Found::No && frees == 0) {
        // (The table still names it: declared, so that the module is whole.)
        putf(m->out, "; not generated: %.*s: a class with an operator delete of its own\n\ndeclare dso_local ptr @\"%.*s\"(ptr, i32)\n\n", S(name), S(name));
        return;
    }
    u64 start = arena_pos(m->out);
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->labels = 3;
    const Type deleted = canonical_type(s, type);
    bool own = deleted.kind == TypeKind::Record && object_file_class(s, deleted.a, deleted.d);
    putf(m->out, "define %s ptr @\"%.*s\"(ptr %%this, i32 %%flags) %s{\nL0:\n", own ? "internal" : "linkonce_odr dso_local", S(name), own ? "" : "comdat ");
    e->slots_at = arena_pos(m->out);
    if (found->vbase_count != 0 && class_abstract(s, found)) {
        // (An abstract class's, with virtual bases: never called, as clang makes it.)
        put(m->out, str_lit("  call void @llvm.trap()\n  unreachable\n}\n\n"));
        putf(m->out, "$\"%.*s\" = comdat any\n\n", S(name));
        bool listed = false;
        for (u32 i = 0; i < m->intrinsics.count; ++i) listed = listed || str_eq(m->intrinsics.data[i], str_lit("void @llvm.trap()"));
        if (!listed) m->intrinsics.push(str_lit("void @llvm.trap()"));
        return;
    }
    // ("this" is where the destructor's slot is: moved back to the object's start.)
    u64 shift = deleter_shift(s, found);
    if (shift != 0) {
        putf(m->out, "  %%start = getelementptr inbounds i8, ptr %%this, i64 -%llu\n", static_cast<unsigned long long>(shift));
        destroy_object(e, str_lit("%start"), type, 0);
    } else {
        destroy_object(e, str_lit("%this"), type, 0);
    }
    const char* self = shift != 0 ? "%start" : "%this";
    put_temp_slots(e);  // (the count of an array member ended in a loop)
    if (e->why != nullptr) {
        arena_reset_to(m->out, start);
        putf(m->out, "; not generated: %.*s: %s\n\ndeclare dso_local ptr @\"%.*s\"(ptr, i32)\n\n", S(name), e->why, S(name));
        return;
    }
    put(m->out, str_lit("  %keep = icmp eq i32 %flags, 0\n  br i1 %keep, label %L2, label %L1\nL1:\n"));
    if (frees != 0) {
        // The class's own: called by its name, and generated if only this module can define it.
        const Parser* p = s->p;
        u64 name_at = arena_pos(m->scratch);
        if (!sema_mangle(s, frees, delete_inst, m->scratch)) {
            arena_reset_to(m->out, start);
            putf(m->out, "; not generated: %.*s: a class with an operator delete of its own, which has no mangled name yet\n\ndeclare dso_local ptr @\"%.*s\"(ptr, i32)\n\n", S(name), S(name));
            return;
        }
        Str free_name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
        note_used(m, free_name, frees, delete_inst, true);
        u32 definition = definition_of(s, frees, delete_inst);
        const Decl& dd = p->decls.data[definition];
        bool comdat = false;
        if (dd.init != 0 && p->nodes.data[dd.init].kind == NodeKind::Body && on_demand(s, definition, delete_inst, &comdat)) {
            bool added = false;
            m->is_wanted.find_or_add((u64{delete_inst} << 32) | definition, 1, &added);
            if (added) m->wanted.push(Entity{definition, delete_inst});
        }
        if (frees_sized) {
            putf(m->out, "  call void @\"%.*s\"(ptr %s, i64 %u)\n", S(free_name), self, size);
        } else {
            putf(m->out, "  call void @\"%.*s\"(ptr %s)\n", S(free_name), self);
        }
        putf(m->out, "  br label %%L2\nL2:\n  ret ptr %s\n}\n\n", self);
    } else if (align > 16) {
        m->uses_delete_aligned = true;
        putf(m->out, "  call void @\"??3@YAXPEAX_KW4align_val_t@std@@@Z\"(ptr %s, i64 %u, i64 %u)\n  br label %%L2\nL2:\n  ret ptr %s\n}\n\n", self, size, align, self);
    } else {
        m->uses_delete = true;
        putf(m->out, "  call void @\"??3@YAXPEAX_K@Z\"(ptr %s, i64 %u)\n  br label %%L2\nL2:\n  ret ptr %s\n}\n\n", self, size, self);
    }
    putf(m->out, "$\"%.*s\" = comdat any\n\n", S(name));
}

// The function that ends static local `index` of those to end with the program: atexit calls it.
static void emit_static_end(Module* m, u32 index) {
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = m->s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->labels = 1;
    u64 start = arena_pos(m->out);
    putf(m->out, "define internal void @\"static.end.%u\"() {\nL0:\n", index);
    e->slots_at = arena_pos(m->out);
    destroy_object(e, m->static_end_names.data[index], m->static_end_types.data[index], 0);
    put_temp_slots(e);  // (the count of an array ended in a loop)
    if (e->why != nullptr) {
        // (Still defined, so that the module is whole: the object is then not ended.)
        arena_reset_to(m->out, start);
        putf(m->out, "; not generated: static.end.%u: %s\n\ndefine internal void @\"static.end.%u\"() {\nL0:\n", index, e->why, index);
    }
    put(m->out, str_lit("  ret void\n}\n\n"));
}

// The number a Microsoft name writes: 1 to 10 as one digit less, else the hexadecimal digits
// as the letters A to P, and "@".
static void put_ms_number(Arena* out, u64 n) {
    if (n >= 1 && n <= 10) {
        putf(out, "%c", static_cast<char>('0' + (n - 1)));
        return;
    }
    char digits[17] = {};
    u32 count = 0;
    for (; n != 0; n >>= 4) digits[count++] = static_cast<char>('A' + (n & 15));
    for (u32 i = count; i-- > 0;) putf(out, "%c", digits[i]);
    put(out, str_lit("@"));
}

// A thunk's adjustment in its name, for a function whose access letter is `access` ("U" public,
// "M" protected, "E" private): "W" and what "this" is moved back by; or, through a vtordisp,
// "$4", where the vtordisp is, and that.
static bool put_thunk_adjustment(Arena* out, char access, i64 adjust, i32 vtordisp) {
    if (vtordisp == 0) {
        const char* adjustor = access == 'U' ? "W" : access == 'M' ? "O" : access == 'E' ? "G" : nullptr;
        if (adjustor == nullptr || adjust <= 0) return false;
        put(out, str_from_cstr(adjustor));
        put_ms_number(out, static_cast<u64>(adjust));
        return true;
    }
    const char* adjustor = access == 'U' ? "$4" : access == 'M' ? "$2" : access == 'E' ? "$0" : nullptr;
    if (adjustor == nullptr) return false;
    put(out, str_from_cstr(adjustor));
    put_ms_number(out, static_cast<u32>(vtordisp));
    if (adjust == 0) {
        put(out, str_lit("A@"));
    } else {
        put_ms_number(out, static_cast<u32>(adjust));
    }
    return true;
}

// The start of a thunk's body: "this" moved back by the vtordisp, if any, and by `adjust`, as
// %t0.
static void put_thunk_this(Arena* out, i64 adjust, i32 vtordisp) {
    Str from = str_lit("%this");
    if (vtordisp != 0) {
        putf(out, "  %%d0 = getelementptr inbounds i8, ptr %%this, i64 %d\n", vtordisp);
        put(out, str_lit("  %d1 = load i32, ptr %d0, align 4\n  %d2 = sub i32 0, %d1\n  %d3 = getelementptr i8, ptr %this, i32 %d2\n"));
        from = str_lit("%d3");
    }
    putf(out, "  %%t0 = getelementptr i8, ptr %.*s, i64 %lld\n", S(from), static_cast<long long>(-adjust));
}

// The destructor "delete" calls through the table of a base that is `offset` bytes into an
// object of class `type`: "??_E" with the adjustment in its name, which moves "this" back to
// the object's start and calls the class's own. Its name, on the scratch arena.
static Str emit_deleter_thunk(Module* m, QualType type, i64 offset, i32 vtordisp) {
    Str target = deleter_name(m, type);
    if (target.len == 0) return Str{};
    // "??_GC@@UEAAPEAXI@Z" -> "??_EC@@W<offset>EAAPEAXI@Z": the access letter becomes the
    // adjustor's ("G" private, "O" protected, "W" public; through a vtordisp "$0", "$2", "$4").
    u64 tail = target.len - 11;  // where the access letter is
    char access = target.data[tail];
    u64 start = arena_pos(m->scratch);
    put(m->scratch, str_lit("??_E"));
    put(m->scratch, Str{target.data + 4, tail - 4});
    if (!put_thunk_adjustment(m->scratch, access == 'E' || access == 'M' ? access : 'U', offset, vtordisp)) return Str{};
    put(m->scratch, Str{target.data + tail + 1, target.len - tail - 1});
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + start, arena_pos(m->scratch) - start};
    u64 key = ((u64{type} << 32) ^ static_cast<u64>(offset)) ^ (u64{static_cast<u32>(vtordisp)} * 0x9E3779B97F4A7C15ull);
    for (u32 i = 0; i < m->thunks.count; ++i) {
        if (m->thunks.data[i] == key) return name;
    }
    m->thunks.push(key);
    bool listed = false;
    for (u32 k = 0; k < m->deleters.count; ++k) listed = listed || m->deleters.data[k] == type;
    if (!listed) m->deleters.push(type);
    putf(m->out, "define linkonce_odr dso_local ptr @\"%.*s\"(ptr %%this, i32 %%flags) comdat {\nL0:\n", S(name));
    put_thunk_this(m->out, offset, vtordisp);
    putf(m->out, "  %%t1 = tail call ptr @\"%.*s\"(ptr %%t0, i32 %%flags)\n  ret ptr %%t1\n}\n\n$\"%.*s\" = comdat any\n\n", S(target), S(name));
    return name;
}

// A virtual function's adjustor thunk, for a table `adjust` bytes past where the function
// takes "this" (an override of functions of two bases, "_getUObject" of each interface): it
// moves "this" back and calls the function. Named as the function is, with its access letter
// replaced by the adjustor's and the adjustment ("U" -> "W8"). Its name, on the scratch arena;
// empty if the function is not one a thunk is made for.
static Str emit_adjustor_thunk(Module* m, u32 fn, u32 inst, i64 adjust, i32 vtordisp) {
    Sema* s = m->s;
    const Parser* p = s->p;
    u64 at = arena_pos(m->scratch);
    if (!sema_mangle(s, fn, inst, m->scratch)) return Str{};
    Str target = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
    u32 owner = p->decls.data[member_declaration(s, fn, inst)].parent;
    u64 cls_at = arena_pos(m->scratch);
    if (owner == 0 || !sema_mangle_class(s, type_record(s, tag_key(s, owner), class_instance(s, inst)), m->scratch)) return Str{};
    Str cls = Str{reinterpret_cast<const char*>(m->scratch->base) + cls_at, arena_pos(m->scratch) - cls_at};
    // The access letter: just past the class's name in the function's.
    u64 access_at = 0;
    for (u64 i = 1; i + cls.len < target.len && access_at == 0; ++i) {
        if (std::memcmp(target.data + i, cls.data, cls.len) == 0) access_at = i + cls.len;
    }
    if (access_at == 0) return Str{};
    char access = target.data[access_at];
    if (access != 'U' && access != 'M' && access != 'E') return Str{};
    QualType type = decl_type(s, fn, inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || (ft.flags & kTypeVariadic)) return Str{};
    Passing result = result_passing(m, s, ft.a, true);
    if (result.how == kPassBad) return Str{};
    u64 name_at = arena_pos(m->scratch);
    put(m->scratch, Str{target.data, access_at});
    if (!put_thunk_adjustment(m->scratch, access, adjust, vtordisp)) return Str{};
    put(m->scratch, Str{target.data + access_at + 1, target.len - access_at - 1});
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    u64 key = ((u64{fn} << 32) ^ (u64{inst} << 16) ^ static_cast<u64>(adjust)) ^ (u64{static_cast<u32>(vtordisp)} * 0x9E3779B97F4A7C15ull);
    for (u32 i = 0; i < m->thunks.count; ++i) {
        if (m->thunks.data[i] == key) return name;
    }
    // The parameters' types, as the function takes them.
    Emit emit = {};
    emit.s = s;
    emit.out = m->scratch;
    u64 params_at = arena_pos(m->scratch);
    for (u32 i = 0; i < ft.c; ++i) {
        Passing pass = param_passing(m, s, s->type_lists.data[ft.b + i]);
        if (pass.how == kPassBad) return Str{};
        put(m->scratch, str_lit(", "));
        if (pass.how == kPassScalar) {
            if (!put_signature_type(&emit, s->type_lists.data[ft.b + i], false)) return Str{};
        } else {
            put(m->scratch, str_from_cstr(pass.how == kPassAddress ? "ptr" : reg_type(pass.scalar)));
        }
        putf(m->scratch, " %%a%u", i);
    }
    Str params = Str{reinterpret_cast<const char*>(m->scratch->base) + params_at, arena_pos(m->scratch) - params_at};
    u64 result_at = arena_pos(m->scratch);
    if (result.how == kPassScalar) {
        if (!put_signature_type(&emit, ft.a, true)) return Str{};
    } else {
        put(m->scratch, str_from_cstr(result.how == kPassCoerced ? reg_type(result.scalar) : "void"));
    }
    Str returned = Str{reinterpret_cast<const char*>(m->scratch->base) + result_at, arena_pos(m->scratch) - result_at};
    m->thunks.push(key);
    note_used(m, target, fn, inst, true);
    bool sret = result.how == kPassAddress;
    putf(m->out, "define linkonce_odr dso_local %.*s @\"%.*s\"(ptr %%this%s%.*s) comdat {\nL0:\n", S(returned), S(name), sret ? ", ptr %ret" : "", S(params));
    put_thunk_this(m->out, adjust, vtordisp);
    bool value = !str_eq(returned, str_lit("void"));
    putf(m->out, "  %stail call %.*s @\"%.*s\"(ptr %%t0%s", value ? "%t1 = " : "", S(returned), S(target), sret ? ", ptr %ret" : "");
    // (The arguments as the parameters were written, names and all.)
    put(m->out, params);
    put(m->out, str_lit(")\n"));
    if (value) {
        // (Returned as its type alone: "zeroext i1" is said of the function, not of the ret.)
        Str plain = returned;
        for (bool more = true; more;) {
            more = false;
            static const char* const attributes[] = {"zeroext ", "signext ", "noundef "};
            for (const char* attribute : attributes) {
                Str a = str_from_cstr(attribute);
                if (plain.len > a.len && std::memcmp(plain.data, a.data, a.len) == 0) {
                    plain = Str{plain.data + a.len, plain.len - a.len};
                    more = true;
                }
            }
        }
        putf(m->out, "  ret %.*s %%t1\n}\n\n", S(plain));
    } else {
        put(m->out, str_lit("  ret void\n}\n\n"));
    }
    putf(m->out, "$\"%.*s\" = comdat any\n\n", S(name));
    // The function itself, if this module defines it.
    u32 definition = definition_of(s, fn, inst);
    bool comdat = false;
    if (has_body(s, definition) && on_demand(s, definition, inst, &comdat)) {
        bool added = false;
        m->is_wanted.find_or_add((u64{inst} << 32) | definition, 1, &added);
        if (added) m->wanted.push(Entity{definition, inst});
    }
    return name;
}

// The tables of virtual functions of class `type`: for each, a constant that holds its
// functions' addresses in slot order, one for the program. Each function is asked for.
static void emit_table(Module* m, QualType type) {
    Sema* s = m->s;
    const Parser* p = s->p;
    Why why = Why::None;
    const RecordLayout* found = sema_type_layout(s, type, &why);
    if (found == nullptr) return;
    const RecordLayout layout = *found;
    Array<VTableAt> tables = {};
    tables.init(m->scratch);
    if (!sema_vtables(s, layout.decl, layout.inst, &tables)) {
        put(m->out, str_lit("; not generated: a table of virtual functions\n\n"));
        return;
    }
    for (u32 t = 0; t < tables.count; ++t) {
        u64 offset = tables.data[t].offset;
        Array<VSlot> slots = {};
        slots.init(m->scratch);
        bool known = sema_vtable_at(s, layout.decl, layout.inst, offset, &slots);
        Str table = known ? table_name(s, type, tables.data, tables.count, t, m->scratch) : Str{};
        if (table.len == 0) {
            put(m->out, str_lit("; not generated: a table of virtual functions\n\n"));
            continue;
        }
        // (The thunks a table names are written before it.)
        Array<Str> entries = {};
        entries.init(m->scratch);
        for (u32 i = 0; i < slots.count; ++i) {
            const VSlot slot = slots.data[i];
            if (slot.kind == kSlotPure) {
                m->uses_purecall = true;
                entries.push(str_lit("_purecall"));
                continue;
            }
            if (slot.kind == kSlotDestructor) {
                // The destructor "delete" calls, of the class the slot is for: defined below.
                Why slot_why = Why::None;
                const RecordLayout* sl = layout_of(s, slot.decl, slot.inst, &slot_why);
                QualType of = sl != nullptr ? layout_type(s, sl) : 0;
                u64 shift = sl != nullptr ? deleter_shift(s, sl) : 0;
                const BasePlace* vb = of != 0 ? vtordisp_base(s, found, offset) : nullptr;
                if (vb != nullptr) {
                    // (In a virtual base with a vtordisp: through a vtordisp thunk.)
                    i32 vtordisp = static_cast<i32>(static_cast<i64>(vb->offset) - static_cast<i64>(offset) - 4);
                    entries.push(emit_deleter_thunk(m, of, static_cast<i64>(offset) - static_cast<i64>(shift), vtordisp));
                    continue;
                }
                if (of != 0 && offset != shift) {
                    entries.push(offset > shift ? emit_deleter_thunk(m, of, static_cast<i64>(offset - shift), 0) : Str{});
                    continue;
                }
                Str deleter = of != 0 ? deleter_name(m, of) : Str{};
                entries.push(deleter);
                if (deleter.len == 0) continue;
                bool listed = false;
                for (u32 k = 0; k < m->deleters.count; ++k) listed = listed || m->deleters.data[k] == of;
                if (!listed) m->deleters.push(of);
                continue;
            }
            if (slot.kind == kSlotFunction && offset != 0) {
                i32 vtordisp = 0;
                i64 adjust = 0;
                if (slot_vtordisp(s, found, offset, slot, &vtordisp, &adjust) == kVtordisp) {
                    entries.push(emit_adjustor_thunk(m, slot.decl, slot.inst, adjust, vtordisp));
                    continue;
                }
            }
            if (slot.kind == kSlotFunction && offset != 0) {
                // (A function that takes "this" elsewhere in the object: through a thunk.)
                u64 place = 0;
                u32 index = 0;
                u32 owner = p->decls.data[slot.decl].parent;
                Why owner_why = Why::None;
                const RecordLayout* ol = owner != 0 ? layout_of(s, tag_key(s, owner), slot.inst, &owner_why) : nullptr;
                // (The class's layout as Sema keeps it: the places compare layouts by address.)
                const RecordLayout* self = ol != nullptr ? sema_type_layout(s, type, &owner_why) : nullptr;
                if (self != nullptr && sema_vtable_place(s, slot.decl, slot.inst, &place, &index) && place <= offset &&
                    !base_layout_at(s, self, ol, offset - place, 0)) {
                    u64 owner_at = 0;
                    if (base_layout_place(s, self, ol, &owner_at, 0) && owner_at + place < offset) {
                        entries.push(emit_adjustor_thunk(m, slot.decl, slot.inst, static_cast<i64>(offset - owner_at - place), 0));
                        continue;
                    }
                }
            }
            u64 at = arena_pos(m->scratch);
            if (slot.kind != kSlotFunction || !sema_mangle(s, slot.decl, slot.inst, m->scratch)) {
                entries.push(Str{});
                continue;
            }
            Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
            entries.push(name);
            u32 index = note_used(m, name, slot.decl, slot.inst, true);
            m->used.data[index].by_address = true;
            u32 definition = definition_of(s, slot.decl, slot.inst);
            const Decl& dd = p->decls.data[definition];
            bool comdat = false;
            bool has_body = dd.init != 0 && p->nodes.data[dd.init].kind == NodeKind::Body;
            if (has_body && on_demand(s, definition, slot.inst, &comdat)) {
                bool added = false;
                m->is_wanted.find_or_add((u64{slot.inst} << 32) | definition, 1, &added);
                if (added) m->wanted.push(Entity{definition, slot.inst});
            }
        }
        // (An exported class's tables are exported with it, and those of an instance it derives
        // from, as its members are.)
        bool exported = layout.inst == 0 ? sema_declspec(s, layout.decl, str_lit("dllexport")) : sema_exported_base(s, layout.inst);
        bool own = !exported && object_file_class(s, layout.decl, layout.inst);
        putf(m->out, "@\"%.*s\" = %s unnamed_addr constant [%u x ptr] [", S(table), exported ? "weak_odr dso_local dllexport" : own ? "internal" : "linkonce_odr dso_local",
             entries.count);
        for (u32 i = 0; i < entries.count; ++i) {
            if (i != 0) put(m->out, str_lit(", "));
            if (entries.data[i].len == 0) {
                put(m->out, str_lit("ptr null"));
            } else {
                putf(m->out, "ptr @\"%.*s\"", S(entries.data[i]));
            }
        }
        if (own) {
            put(m->out, str_lit("], align 8\n\n"));
        } else {
            putf(m->out, "], comdat, align 8\n\n$\"%.*s\" = comdat any\n\n", S(table));
        }
    }
}

// Generates function `decl`, or writes the line that says why not.
// ---- the special members of exported classes ------------------------------------------------
//
// A class declared "__declspec(dllexport)" exports its special members that the program does
// not write, as clang-cl does: those that are not trivial, and the copy and move assignments
// whatever they are (another library may take their address). Each object file whose
// translation unit defines the class defines them, weak_odr in a comdat. Members declared
// "= default" are exported the same way.

// Whether class `decl` is declared "__declspec(dllexport)": the word between its key and its name.
static bool class_is_exported(Sema* s, u32 decl) {
    u32 name_tok = s->p->decls.data[decl].tok;
    for (u32 tok = name_tok; tok > 0 && name_tok - tok < 64;) {
        --tok;
        Kw k = kw_at(s, tok);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_) return false;
        const PpToken& word = tok_at(s, tok);
        if (word.kind == Tok::Semi || word.kind == Tok::LBrace || word.kind == Tok::RBrace) return false;
        if (word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), str_lit("dllexport"))) return true;
    }
    return false;
}

// How many parameters function `fn` must be given: those up to its last one with no default
// argument (a pack needs none).
static u32 needed_params(const Parser* p, u32 fn) {
    u32 needed = 0;
    u32 at = 0;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].owner != fn) continue;
        ++at;
        if (pd.init == 0 && !(pd.flags & kDeclPack)) needed = at;
    }
    return needed;
}

static DeclaredSpecials declared_specials(Sema* s, const RecordLayout* layout) {
    const Parser* p = s->p;
    DeclaredSpecials out = {};
    QualType self = type_record(s, tag_key(s, layout->name_decl != 0 ? layout->name_decl : layout->decl), layout->inst);
    for (u32 child = p->decls.data[layout->decl].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind == DeclKind::FunctionTemplate && d.target != 0 && p->decls.data[d.target].name == kNameConstructor) {
            out.any_constructor = true;
            out.callable_empty = true;  // (a template may take nothing: taken for one)
            continue;
        }
        if (d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
        u32 kind = 0;
        if (d.name == kNameDestructor) {
            kind = kSpecialDestructor;
        } else if (d.name == kNameConstructor || d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal)) {
            bool constructor = d.name == kNameConstructor;
            if (constructor) {
                out.any_constructor = true;
                if (needed_params(p, child) == 0) out.callable_empty = true;
            }
            QualType type = decl_type(s, child, layout->inst);
            const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
            if (ft.kind == TypeKind::Function && ft.c == 0 && constructor) {
                kind = kSpecialDefault;
            } else if (ft.kind == TypeKind::Function && ft.c >= 1 && takes_own_class(s, child, layout->inst, self)) {
                if (needed_params(p, child) <= 1) {
                    bool rvalue = canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
                    kind = constructor ? (rvalue ? kSpecialMove : kSpecialCopy) : (rvalue ? kSpecialMoveAssign : kSpecialCopyAssign);
                }
            }
        }
        if (kind == 0) continue;
        const DeclSyntax* fx = syntax_or_null(s, child);
        out.decl[kind] = child;
        out.defaulted[kind] = fx != nullptr && (fx->extra & kSyntaxDefaulted) != 0;
        out.deleted[kind] = fx != nullptr && (fx->extra & kSyntaxDeleted) != 0;
    }
    return out;
}

// Whether the class implicitly declares the special member `kind` ([class.default.ctor],
// [class.copy.ctor], [class.copy.assign], [class.dtor]).
static bool implicitly_declared(const DeclaredSpecials& d, u32 kind) {
    if (d.decl[kind] != 0) return false;
    switch (kind) {
        case kSpecialDefault: return !d.any_constructor;
        case kSpecialCopy:
        case kSpecialCopyAssign: return true;  // (deleted where the class declares a move: special_deleted)
        case kSpecialMove:
        case kSpecialMoveAssign:
            return d.decl[kSpecialCopy] == 0 && d.decl[kSpecialCopyAssign] == 0 && d.decl[kSpecialMove] == 0 && d.decl[kSpecialMoveAssign] == 0 &&
                   d.decl[kSpecialDestructor] == 0;
        case kSpecialDestructor: return true;
        default: return false;
    }
}

static bool special_deleted(Sema* s, const RecordLayout* layout, u32 kind, u32 depth);

// Whether a member or base of type `type` keeps the special member `kind` of a class that has
// it from being made: a class whose own is deleted; for an assignment, a reference or a const
// object.
static bool member_blocks(Sema* s, QualType type, u32 kind, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > kMaxObjectNesting) return true;
    QualType q = canonical(s, type);
    const Type c = type_of(s, q);
    bool assign = kind == kSpecialCopyAssign || kind == kSpecialMoveAssign;
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return assign || kind == kSpecialDefault;
    if (c.kind == TypeKind::Array) return member_blocks(s, c.a, kind, depth + 1);
    if (assign && (qt_quals(q) & kQualConst)) return true;
    if (c.kind != TypeKind::Record) return false;
    Why why = Why::None;
    const RecordLayout* inner = sema_type_layout(s, q & ~kQualMask, &why);
    return inner == nullptr || special_deleted(s, inner, kind, depth + 1);
}

// Whether the class's special member `kind` cannot be used: deleted, declared so or by the
// rules for an implicit one; a move with none declared is the copy.
static bool special_deleted(Sema* s, const RecordLayout* layout, u32 kind, u32 depth) {
    const Parser* p = s->p;
    if (depth > kMaxObjectNesting) return true;
    const RecordLayout copy = *layout;
    DeclaredSpecials d = declared_specials(s, &copy);
    if (d.decl[kind] != 0 && !d.defaulted[kind]) return d.deleted[kind];
    if (d.decl[kind] == 0 && !implicitly_declared(d, kind)) {
        if (kind == kSpecialMove) return special_deleted(s, &copy, kSpecialCopy, depth + 1);
        if (kind == kSpecialMoveAssign) return special_deleted(s, &copy, kSpecialCopyAssign, depth + 1);
        if (kind == kSpecialDefault) return !d.callable_empty;
        return true;
    }
    // (An implicit copy is deleted where the class declares a move.)
    if ((kind == kSpecialCopy || kind == kSpecialCopyAssign) && d.decl[kind] == 0 && (d.decl[kSpecialMove] != 0 || d.decl[kSpecialMoveAssign] != 0)) return true;
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr || special_deleted(s, inner, kind, depth + 1)) return true;
    }
    for (u32 child = p->decls.data[copy.decl].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Field) continue;
        QualType member = decl_type(s, child, copy.inst);
        // (A default constructor is not kept from being made by a member with an initializer.)
        if (kind == kSpecialDefault && p->decls.data[child].init != 0) continue;
        if (member_blocks(s, member, kind, depth)) return true;
    }
    return false;
}

// Whether the class's special member `kind` is trivial: none of its own that the program
// writes, no virtual function, and its bases' and members' trivial too (for a default
// constructor, no member with an initializer).
static bool special_trivial(Sema* s, const RecordLayout* layout, u32 kind, u32 depth) {
    const Parser* p = s->p;
    if (depth > kMaxObjectNesting) return false;
    const RecordLayout copy = *layout;
    if (copy.flags & kLayoutPolymorphic) return false;
    DeclaredSpecials d = declared_specials(s, &copy);
    if (d.decl[kind] != 0 && !d.defaulted[kind]) return false;
    // (A move that is the copy: the copy's.)
    if (d.decl[kind] == 0 && !implicitly_declared(d, kind) && (kind == kSpecialMove || kind == kSpecialMoveAssign)) {
        return special_trivial(s, &copy, kind == kSpecialMove ? kSpecialCopy : kSpecialCopyAssign, depth + 1);
    }
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner == nullptr || !special_trivial(s, inner, kind, depth + 1)) return false;
    }
    for (u32 child = p->decls.data[copy.decl].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Field) continue;
        if (kind == kSpecialDefault && p->decls.data[child].init != 0) return false;
        QualType member = decl_type(s, child, copy.inst);
        if (member == 0 || is_unresolved(s, member)) return false;
        QualType q = canonical(s, member);
        while (canonical_type(s, q).kind == TypeKind::Array) q = canonical(s, canonical_type(s, q).a);
        if (canonical_type(s, q).kind != TypeKind::Record) continue;
        Why why = Why::None;
        const RecordLayout* inner = sema_type_layout(s, q & ~kQualMask, &why);
        if (inner == nullptr || !special_trivial(s, inner, kind, depth + 1)) return false;
    }
    return true;
}

// Whether the class's destructor is virtual: declared so, or a base's is.
static bool destructor_virtual(Sema* s, const RecordLayout* layout, u32 depth) {
    if (depth > 16 || !(layout->flags & kLayoutPolymorphic)) return false;
    const RecordLayout copy = *layout;
    DeclaredSpecials d = declared_specials(s, &copy);
    if (d.decl[kSpecialDestructor] != 0) {
        const DeclSyntax* fx = syntax_or_null(s, d.decl[kSpecialDestructor]);
        if (fx != nullptr && (fx->extra & (kSyntaxVirtual | kSyntaxOverride | kSyntaxFinal))) return true;
    }
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        if (inner != nullptr && destructor_virtual(s, inner, depth + 1)) return true;
    }
    return false;
}

// Defines the special member `kind` of class `type` (whose own declaration, if it is declared
// "= default", is `decl`), exported.
static void emit_special(Module* m, QualType type, u32 kind, u32 decl, bool is_virtual, IrStats* stats, bool exported) {
    Sema* s = m->s;
    ++stats->functions;
    u64 name_at = arena_pos(m->scratch);
    // (One declared "= default" in a class template: its instance's, "virtual ~TCommands() = default;".)
    u32 decl_inst = decl != 0 && canonical_type(s, type).kind == TypeKind::Record ? canonical_type(s, type).d : 0;
    bool named = decl != 0 ? sema_mangle(s, decl, decl_inst, m->scratch) : sema_mangle_special(s, type, kind, is_virtual, m->scratch);
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    if (!named || name.len == 0) {
        putf(m->out, "; not generated: a special member of an exported class: a function with no mangled name yet\n\n");
        return;
    }
    u32 index = note_used(m, name, decl, decl_inst, true);
    if (m->used.data[index].defined) {
        --stats->functions;
        return;
    }
    const RecordLayout* layout = plain_layout(s, type);
    u64 start = arena_pos(m->out);
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->fn_start = start;
    e->this_class = canonical(s, type) & ~kQualMask;
    e->labels = 1;
    {
        // (Typed as in the class: its members' initializers are expressions of it.)
        const Parser* p = s->p;
        u32 member = 0;
        u32 cls = layout != nullptr ? layout->decl : 0;
        for (u32 child = cls != 0 ? p->decls.data[cls].first_child : 0; child != 0 && member == 0; child = p->decls.data[child].next) {
            if (p->decls.data[child].kind == DeclKind::Field) member = child;
        }
        body_begin_variable(s, &e->typer, member != 0 ? member : cls);
    }
    bool destructor = kind == kSpecialDestructor;
    bool takes_other = kind != kSpecialDefault && !destructor;
    bool constructor = kind == kSpecialDefault || kind == kSpecialCopy || kind == kSpecialMove;
    // (A constructor of a class with virtual bases is told last whether it makes the whole object.)
    bool flagged = constructor && layout != nullptr && layout->vbase_count != 0;
    // (A virtual destructor that overrides only a virtual base's is given "this" at that base's
    // table.)
    u64 shift = destructor && is_virtual && layout != nullptr ? deleter_shift(s, layout) : 0;
    putf(m->out, "define %s %s @\"%.*s\"(ptr %%this%s%s%s) comdat {\nL0:\n", exported ? "weak_odr dso_local dllexport" : "linkonce_odr dso_local",
         destructor ? "void" : "ptr", S(name), shift != 0 ? ".in" : "", takes_other ? ", ptr %other" : "", flagged ? ", i32 %is_most_derived" : "");
    if (shift != 0) putf(m->out, "  %%this = getelementptr inbounds i8, ptr %%this.in, i64 -%llu\n", static_cast<unsigned long long>(shift));
    e->slots_at = arena_pos(e->out);
    put(e->out, str_lit("  %this.addr = alloca ptr, align 8\n  store ptr %this, ptr %this.addr, align 8\n"));
    if (layout == nullptr) fail(e, "a special member of a class that is not plain");
    e->moving = kind == kSpecialMove || kind == kSpecialMoveAssign;
    if (flagged && !class_abstract(s, layout)) {
        // The whole object's: its vbptrs, and its virtual bases, made as the constructor's kind
        // makes them, a copy's from where the other object's vbtable says they are.
        const RecordLayout whole = *layout;
        const RecordLayout* order[32] = {};
        u32 vbases = 0;
        if (!collect_vbases(s, &whole, order, &vbases, 32, 0)) fail(e, "an object with more virtual bases than are followed");
        put(e->out, str_lit("  %whole = icmp ne i32 %is_most_derived, 0\n  br i1 %whole, label %L1, label %L2\nL1:\n"));
        e->labels = 3;
        store_vbptrs(e, str_lit("%this"), &whole);
        for (u32 k = 0; k < vbases && e->why == nullptr; ++k) {
            u64 offset = 0;
            u32 slot = 0;
            if (!vbase_offset(s, &whole, order[k], &offset) || !vbtable_index(s, &whole, order[k], &slot, 0)) {
                fail(e, "a virtual base whose place is not known");
                break;
            }
            Str at = offset_address(e, str_lit("%this"), offset);
            e->part = true;
            if (kind == kSpecialDefault) {
                construct_into(e, layout_type(s, order[k]), 0, true, at);
            } else {
                copy_object(e, at, virtual_base_address(e, str_lit("%other"), whole.vbptr_offset, slot), layout_type(s, order[k]), false, 0);
            }
        }
        if (e->why == nullptr) {
            ensure_block(e);
            put(e->out, str_lit("  br label %L2\nL2:\n"));
        }
        layout = plain_layout(s, type);
    }
    // (The rest member by member, as the class's own: not by a call of this.)
    e->special_body = true;
    switch (kind) {
        case kSpecialDefault: default_into(e, type, str_lit("%this"), false, 0); break;
        case kSpecialCopy:
        case kSpecialMove:
            copy_object(e, str_lit("%this"), str_lit("%other"), type, false, 0);
            // (The object is one of this class, whatever the one copied is.)
            if (e->why == nullptr && (plain_layout(s, type)->flags & kLayoutPolymorphic)) store_table(e, str_lit("%this"), plain_layout(s, type));
            break;
        case kSpecialCopyAssign:
        case kSpecialMoveAssign: copy_object(e, str_lit("%this"), str_lit("%other"), type, true, 0); break;
        case kSpecialDestructor:
            // (Not the virtual bases: "??_D" ends those.)
            e->special_body = false;
            e->part = true;
            // (The object is one of this class again while its members end, as a destructor
            // written for it has it: its table, for virtual calls made meanwhile.)
            if (plain_layout(s, type)->flags & kLayoutPolymorphic) store_table(e, str_lit("%this"), plain_layout(s, type));
            destroy_object(e, str_lit("%this"), type, 0);
            break;
        default: fail(e, "a special member of this kind"); break;
    }
    if (e->why == nullptr) flush_temps(e);
    if (e->why == nullptr) {
        ensure_block(e);
        put(e->out, destructor ? str_lit("  ret void\n") : str_lit("  ret ptr %this\n"));
    }
    if (e->why == nullptr && e->slot_count != 0) {
        u64 mark = arena_pos(e->scratch);
        for (u32 i = 0; i < e->slot_count; ++i) {
            putf(e->scratch, "  %%m%u = alloca [%u x i8], align %u\n", i, e->slot_sizes[i], e->slot_aligns[i] & ~kSlotZeroed);
            if (e->slot_aligns[i] & kSlotZeroed) putf(e->scratch, "  store i8 0, ptr %%m%u, align 1\n", i);
        }
        u64 len = arena_pos(e->scratch) - mark;
        u64 tail = arena_pos(e->out) - e->slots_at;
        arena_push(e->out, len, 1);
        std::memmove(e->out->base + e->slots_at + len, e->out->base + e->slots_at, tail);
        std::memcpy(e->out->base + e->slots_at, e->scratch->base + mark, len);
    }
    if (e->why != nullptr) {
        arena_reset_to(m->out, start);
        putf(m->out, "; not generated: %.*s: %s\n\n", S(name), e->why);
        return;
    }
    putf(m->out, "}\n\n$\"%.*s\" = comdat any\n\n", S(name));
    m->used.data[index].defined = true;
    ++stats->generated;
}

// ---- throw ----------------------------------------------------------------------------------
//
// "throw x" as the Microsoft ABI has it: the exception object is made in this frame and
// _CxxThrowException is given its address and a ThrowInfo, which names the types a handler may
// catch it as (CatchableTypes: its own, its bases' at their offsets, void* for a pointer), each
// by its TypeDescriptor, and the functions that copy and end it. These are this module's own,
// one for the program (comdat), as clang-cl writes them.

// `name` = `text`, once in the module.
static void eh_define(Module* m, Str name, Str text) {
    u32 index = note_used(m, name, 0, 0, false);
    if (m->used.data[index].defined) return;
    m->used.data[index].defined = true;
    m->static_definitions.push(text);
}

// An image-relative reference to `name`, as the tables hold them.
static void put_rva(Arena* out, Str name) {
    putf(out, "i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @\"%.*s\" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)", S(name));
}

// The function that copies (kSpecialCopy) or ends (kSpecialDestructor) an object of class
// `type`, for the tables: empty if that is a copy of the bytes or nothing. The program's own is
// called by its name; one the class is given without declaring it is made here.
static Str eh_special(Emit* e, QualType type, u32 kind) {
    Sema* s = e->s;
    Module* m = e->m;
    const Parser* p = s->p;
    Why why = Why::None;
    const RecordLayout* found = sema_type_layout(s, type, &why);
    if (found == nullptr) {
        fail(e, "a thrown object of a class whose layout is not known");
        return Str{};
    }
    const RecordLayout layout = *found;
    if (kind == kSpecialDestructor ? !needs_destruction(s, type, 0) : special_trivial(s, &layout, kind, 0)) return Str{};
    DeclaredSpecials declared = declared_specials(s, &layout);
    u32 own = declared.decl[kind];
    if (own != 0 && !declared.defaulted[kind]) {
        u64 at = arena_pos(m->scratch);
        if (!sema_mangle(s, own, layout.inst, m->scratch)) {
            fail(e, "a thrown object whose copy or destructor has no mangled name yet");
            return Str{};
        }
        Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
        u32 index = note_used(m, name, own, layout.inst, true);
        m->used.data[index].by_address = true;
        u32 definition = definition_of(s, own, layout.inst);
        const Decl& dd = p->decls.data[definition];
        bool comdat = false;
        bool has_body = dd.init != 0 && p->nodes.data[dd.init].kind == NodeKind::Body;
        if (has_body && on_demand(s, definition, layout.inst, &comdat)) {
            bool added = false;
            m->is_wanted.find_or_add((u64{layout.inst} << 32) | definition, 1, &added);
            if (added) m->wanted.push(Entity{definition, layout.inst});
        }
        return name;
    }
    bool is_virtual = kind == kSpecialDestructor && destructor_virtual(s, &layout, 0);
    u64 at = arena_pos(m->scratch);
    if (!sema_mangle_special(s, type, kind, is_virtual, m->scratch)) {
        fail(e, "a thrown object whose copy or destructor has no mangled name yet");
        return Str{};
    }
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
    // (Made after this function: its text goes where the module is being written.)
    IrStats ignored = {};
    u64 here = arena_pos(m->out);
    u64 fn_len = here - e->fn_start;
    char* saved = static_cast<char*>(arena_push(m->scratch, fn_len + 1, 1));
    std::memcpy(saved, m->out->base + e->fn_start, fn_len);
    arena_reset_to(m->out, e->fn_start);
    emit_special(m, type & ~kQualMask, kind, own, is_virtual, &ignored, false);
    u64 special_len = arena_pos(m->out) - e->fn_start;
    char* special = static_cast<char*>(arena_push(m->scratch, special_len + 1, 1));
    std::memcpy(special, m->out->base + e->fn_start, special_len);
    arena_reset_to(m->out, e->fn_start);
    char* back = static_cast<char*>(arena_push(m->out, fn_len, 1));
    std::memcpy(back, saved, fn_len);
    m->static_definitions.push(Str{special, special_len});
    return name;
}

// The TypeDescriptor of `type` (its type_info), defined; its name. Empty if it has no name yet.
static Str eh_type_descriptor(Emit* e, QualType type) {
    Sema* s = e->s;
    Module* m = e->m;
    Arena* a = m->scratch;
    // (A lambda's closure is a class too: ".?AV<lambda_1>@...".)
    TypeKind kind = canonical_type(s, type).kind;
    bool record = kind == TypeKind::Record || kind == TypeKind::Closure;
    u64 code_at = arena_pos(a);
    if (!sema_mangle_type(s, canonical(s, type) & ~kQualMask, a)) {
        fail(e, "an exception of a type with no mangled name yet");
        return Str{};
    }
    Str code = Str{reinterpret_cast<const char*>(a->base) + code_at, arena_pos(a) - code_at};
    u64 td_at = arena_pos(a);
    putf(a, "??_R0%s%.*s@8", record ? "?A" : "", S(code));
    Str td = Str{reinterpret_cast<const char*>(a->base) + td_at, arena_pos(a) - td_at};
    eh_define(m, str_lit("??_7type_info@@6B@"), str_lit("@\"??_7type_info@@6B@\" = external constant ptr\n\n"));
    u64 text_at = arena_pos(a);
    u64 chars = code.len + (record ? 3 : 1) + 1;
    putf(a, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr global { ptr, ptr, [%llu x i8] } { ptr @\"??_7type_info@@6B@\", ptr null, [%llu x i8] c\".%s%.*s\\00\" }, comdat\n\n",
         S(td), S(td), static_cast<unsigned long long>(chars), static_cast<unsigned long long>(chars), record ? "?A" : "", S(code));
    eh_define(m, td, Str{reinterpret_cast<const char*>(a->base) + text_at, arena_pos(a) - text_at});
    return td;
}

Str type_descriptor(Emit* e, QualType type) { return eh_type_descriptor(e, type); }

// One catchable type: its TypeDescriptor and CatchableType, defined; the CatchableType's name.
static Str eh_catchable(Emit* e, QualType type, u64 offset, bool simple, Str copy, u64 size) {
    Module* m = e->m;
    Arena* a = m->scratch;
    Str td = eh_type_descriptor(e, type);
    if (e->why != nullptr) return Str{};
    u64 ct_at = arena_pos(a);
    putf(a, "_CT%.*s%.*s", S(td), S(copy));
    if (offset != 0) putf(a, "%llu", static_cast<unsigned long long>(offset));
    putf(a, "%llu", static_cast<unsigned long long>(size));
    Str ct = Str{reinterpret_cast<const char*>(a->base) + ct_at, arena_pos(a) - ct_at};
    u64 text_at = arena_pos(a);
    putf(a, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 %u, ", S(ct), S(ct), simple ? 1u : 0u);
    put_rva(a, td);
    putf(a, ", i32 %llu, i32 -1, i32 0, i32 %llu, ", static_cast<unsigned long long>(offset), static_cast<unsigned long long>(size));
    if (copy.len != 0) {
        put_rva(a, copy);
    } else {
        put(a, str_lit("i32 0"));
    }
    put(a, str_lit(" }, section \".xdata\", comdat\n\n"));
    eh_define(m, ct, Str{reinterpret_cast<const char*>(a->base) + text_at, arena_pos(a) - text_at});
    return ct;
}

// The bases of class `type` as catchable types, at `offset` in the thrown object, appended to
// `list`; false if one is virtual (whose place is found at run time, not followed here).
static bool eh_bases(Emit* e, QualType type, u64 offset, Str* list, u32* count, u32 depth) {
    Sema* s = e->s;
    Why why = Why::None;
    const RecordLayout* found = depth < 16 ? sema_type_layout(s, type, &why) : nullptr;
    if (found == nullptr) return false;
    const RecordLayout layout = *found;
    if (layout.vbase_count != 0 || (layout.flags & kLayoutVbptr)) return false;
    for (u32 i = 0; i < layout.base_count; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        Why base_why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
        if (bl == nullptr || *count == 32) return false;
        QualType base_type = layout_type(s, bl);
        Str copy = eh_special(e, base_type, kSpecialCopy);
        if (e->why != nullptr) return false;
        list[(*count)++] = eh_catchable(e, base_type, offset + base.offset, false, copy, bl->size);
        if (e->why != nullptr || !eh_bases(e, base_type, offset + base.offset, list, count, depth + 1)) return false;
    }
    return true;
}

Val throw_expr(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    Module* m = e->m;
    const Node& n = p->nodes.data[node];
    use_intrinsic(e, "void @_CxxThrowException(ptr, ptr)");
    Val none = {};
    none.type = type_builtin(s, Builtin::Void);
    if (n.first == 0) {
        // "throw;": the exception being handled, again.
        ensure_block(e);
        put(e->out, str_lit("  call void @_CxxThrowException(ptr null, ptr null)\n  unreachable\n"));
        e->terminated = true;
        return none;
    }
    Expr typed = body_expr(&e->typer, n.first);
    if (typed.type == 0) return fail(e, "a thrown object with no type");
    QualType type = canonical(s, typed.type) & ~kQualMask;
    Type tc = canonical_type(s, type);
    if (tc.kind == TypeKind::Array) type = type_pointer(s, tc.a);
    if (tc.kind == TypeKind::Function) type = type_pointer(s, type);
    tc = canonical_type(s, type);
    eh_define(m, str_lit("__ImageBase"), str_lit("@__ImageBase = external dso_local constant i8\n\n"));
    eh_define(m, str_lit("??_7type_info@@6B@"), str_lit("@\"??_7type_info@@6B@\" = external constant ptr\n\n"));
    Str list[32] = {};
    u32 count = 0;
    Str destructor = {};
    Str slot = {};
    if (tc.kind == TypeKind::Record) {
        Why why = Why::None;
        const RecordLayout* found = sema_type_layout(s, type, &why);
        if (found == nullptr) return fail(e, "a thrown object of a class whose layout is not known");
        const RecordLayout layout = *found;
        Str copy = eh_special(e, type, kSpecialCopy);
        destructor = eh_special(e, type, kSpecialDestructor);
        if (e->why != nullptr) return Val{};
        list[count++] = eh_catchable(e, type, 0, false, copy, layout.size);
        if (e->why == nullptr && !eh_bases(e, type, 0, list, &count, 0)) return fail(e, "a thrown object of a class with a virtual base");
        if (e->why != nullptr) return Val{};
        slot = temp_slot(e, layout.size != 0 ? layout.size : 1, layout.align);
        if (e->why != nullptr) return Val{};
        object_into(e, n.first, slot, type);
    } else {
        Scalar sc = scalar_of(s, type);
        if (sc.kind == kNone || sc.kind == kVoid || sc.kind == kPair) return fail(e, "a thrown object of this type");
        if (tc.kind == TypeKind::Pointer && canonical_type(s, tc.a).kind == TypeKind::Record) return fail(e, "a thrown pointer to a class");
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (!sema_size_align(s, type, &size, &align, &why)) return fail(e, "a thrown object of this type");
        list[count++] = eh_catchable(e, type, 0, true, Str{}, size);
        // (A pointer may be caught as void* too.)
        if (e->why == nullptr && tc.kind == TypeKind::Pointer) list[count++] = eh_catchable(e, type_pointer(s, type_builtin(s, Builtin::Void)), 0, true, Str{}, size);
        if (e->why != nullptr) return Val{};
        slot = temp_slot(e, static_cast<u32>(size), align);
        Val value = convert(e, rvalue(e, n.first), type, false);
        if (e->why != nullptr) return Val{};
        store(e, value, slot);
    }
    if (e->why != nullptr) return Val{};
    // The CatchableTypeArray and the ThrowInfo.
    Arena* a = m->scratch;
    u64 code_at = arena_pos(a);
    if (tc.kind == TypeKind::Record) put(a, str_lit("?A"));
    if (!sema_mangle_type(s, type, a)) return fail(e, "a thrown object of a type with no mangled name yet");
    Str code = Str{reinterpret_cast<const char*>(a->base) + code_at, arena_pos(a) - code_at};
    u64 cta_at = arena_pos(a);
    putf(a, "_CTA%u%.*s", count, S(code));
    Str cta = Str{reinterpret_cast<const char*>(a->base) + cta_at, arena_pos(a) - cta_at};
    u64 text_at = arena_pos(a);
    putf(a, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr unnamed_addr constant { i32, [%u x i32] } { i32 %u, [%u x i32] [", S(cta), S(cta), count, count, count);
    for (u32 i = 0; i < count; ++i) {
        if (i != 0) put(a, str_lit(", "));
        put_rva(a, list[i]);
    }
    put(a, str_lit("] }, section \".xdata\", comdat\n\n"));
    eh_define(m, cta, Str{reinterpret_cast<const char*>(a->base) + text_at, arena_pos(a) - text_at});
    u64 ti_at = arena_pos(a);
    putf(a, "_TI%u%.*s", count, S(code));
    Str ti = Str{reinterpret_cast<const char*>(a->base) + ti_at, arena_pos(a) - ti_at};
    text_at = arena_pos(a);
    putf(a, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, ", S(ti), S(ti));
    if (destructor.len != 0) {
        put_rva(a, destructor);
    } else {
        put(a, str_lit("i32 0"));
    }
    put(a, str_lit(", i32 0, "));
    put_rva(a, cta);
    put(a, str_lit(" }, section \".xdata\", comdat\n\n"));
    eh_define(m, ti, Str{reinterpret_cast<const char*>(a->base) + text_at, arena_pos(a) - text_at});
    ensure_block(e);
    putf(e->out, "  call void @_CxxThrowException(ptr %.*s, ptr @\"%.*s\")\n  unreachable\n", S(slot), S(ti));
    e->terminated = true;
    return none;
}

// ---- try -------------------------------------------------------------------------------------
//
// "try { ... } catch (T x) { ... }" as clang-cl writes it for the Microsoft model: every call in
// the try block is an invoke that unwinds to a catchswitch, which names one catchpad for each
// handler (T's TypeDescriptor, flags, and the slot the exception goes in). A handler is a funclet:
// each call in it carries the pad's "funclet" bundle, and it leaves by catchret, to where the
// try statement ends or to wherever it jumps or returns. The blocks are written as any others
// are, then their text is changed: a try in a try or in a handler is not generated yet.

// The function is given __CxxFrameHandler3 as its personality, once; or __C_specific_handler,
// for structured exceptions ("__try"), which a function cannot have beside a try.
static bool put_personality(Emit* e, bool seh) {
    if (seh ? e->seh_personality : e->personality) return true;
    if (seh ? e->personality : e->seh_personality) {
        fail(e, "a try and a __try in one function");
        return false;
    }
    const char* tail = " {\nL0:\n";
    if (e->slots_at < e->fn_start + 7 || std::memcmp(e->out->base + e->slots_at - 7, tail, 7) != 0) {
        fail(e, "a try in a function whose start is not followed");
        return false;
    }
    use_intrinsic(e, seh ? "i32 @__C_specific_handler(...)" : "i32 @__CxxFrameHandler3(...)");
    Str text = seh ? str_lit(" personality ptr @__C_specific_handler") : str_lit(" personality ptr @__CxxFrameHandler3");
    u64 at = e->slots_at - 7;
    u64 tail_len = arena_pos(e->out) - at;
    arena_push(e->out, text.len, 1);
    std::memmove(e->out->base + at + text.len, e->out->base + at, tail_len);
    std::memcpy(e->out->base + at, text.data, text.len);
    e->slots_at += text.len;
    if (seh) {
        e->seh_personality = true;
    } else {
        e->personality = true;
    }
    return true;
}

static bool eh_starts(const char* line, u64 len, const char* prefix) {
    u64 n = std::strlen(prefix);
    return len >= n && std::memcmp(line, prefix, n) == 0;
}

static const char* eh_find(const char* line, u64 len, const char* needle) {
    u64 n = std::strlen(needle);
    for (u64 i = 0; i + n <= len; ++i) {
        if (std::memcmp(line + i, needle, n) == 0) return line + i;
    }
    return nullptr;
}

// The number after "%L" at `at`, which ends at *end; kNoLabel if there is none.
static u32 eh_label_at(const char* at, const char* limit, const char** end) {
    u32 value = 0;
    const char* c = at;
    while (c < limit && *c >= '0' && *c <= '9') value = value * 10 + static_cast<u32>(*c++ - '0');
    *end = c;
    return c == at ? kNoLabel : value;
}

// A call that may throw: "  call ..." or "  %x = call ...", not of an intrinsic.
static bool eh_call(const char* line, u64 len, u64* call_at, bool asm_too) {
    u64 at = 2;
    if (!eh_starts(line, len, "  ")) return false;
    if (len > 3 && line[2] == '%') {
        const char* eq = eh_find(line, len, " = call ");
        if (eq == nullptr) return false;
        at = static_cast<u64>(eq - line) + 3;
        for (const char* c = line + 2; c < eq; ++c) {
            if (*c == ' ') return false;
        }
    }
    if (!eh_starts(line + at, len - at, "call ")) return false;
    *call_at = at;
    return eh_find(line, len, " @llvm.") == nullptr && (asm_too || eh_find(line, len, " asm ") == nullptr);
}

// The text of the function from `from` (past fn_start) on, taken out of `out` to be written again.
static Str eh_take(Emit* e, u64 from) {
    u64 begin = e->fn_start + from;
    u64 len = arena_pos(e->out) - begin;
    char* copy = static_cast<char*>(arena_push(e->scratch, len + 1, 1));
    std::memcpy(copy, e->out->base + begin, len);
    arena_reset_to(e->out, begin);
    return Str{copy, len};
}

// The calls of the try block (written from `from`) as invokes that unwind to `dispatch`. A block
// a call ends goes on in a new one, so a phi that names it as where it came from names the last.
static void eh_invokes(Emit* e, u64 from, u32 start_block, u32 dispatch) {
    Str text = eh_take(e, from);
    u32 first_new = e->labels;
    u32* last = static_cast<u32*>(arena_push(e->scratch, (u64{first_new} + 1) * sizeof(u32), alignof(u32)));
    for (u32 i = 0; i < first_new; ++i) last[i] = i;
    u32 current = start_block;
    u32 next = first_new;
    // Where each block ends up, first.
    for (u64 at = 0; at < text.len;) {
        const char* line = text.data + at;
        const char* nl = static_cast<const char*>(std::memchr(line, '\n', text.len - at));
        u64 len = nl != nullptr ? static_cast<u64>(nl - line) : text.len - at;
        at += len + 1;
        const char* end = nullptr;
        u64 call_at = 0;
        if (len > 2 && line[0] == 'L' && line[len - 1] == ':') {
            u32 label = eh_label_at(line + 1, line + len - 1, &end);
            if (label < first_new) current = label;
        } else if (eh_call(line, len, &call_at, false)) {
            if (current < first_new) last[current] = next;
            ++next;
        }
    }
    u32 label = first_new;
    for (u64 at = 0; at < text.len;) {
        const char* line = text.data + at;
        const char* nl = static_cast<const char*>(std::memchr(line, '\n', text.len - at));
        u64 len = nl != nullptr ? static_cast<u64>(nl - line) : text.len - at;
        at += len + 1;
        u64 call_at = 0;
        if (eh_call(line, len, &call_at, false)) {
            put(e->out, Str{line, call_at});
            putf(e->out, "invoke %.*s\n          to label %%L%u unwind label %%L%u\nL%u:\n", static_cast<int>(len - call_at - 5), line + call_at + 5, label, dispatch, label);
            ++label;
            continue;
        }
        if (eh_find(line, len, " = phi ") != nullptr) {
            // "[ v, %Ln ]": the block n ends in.
            const char* c = line;
            const char* limit = line + len;
            while (c < limit) {
                const char* found = eh_find(c, static_cast<u64>(limit - c), "%L");
                if (found == nullptr) break;
                put(e->out, Str{c, static_cast<u64>(found - c)});
                const char* end = nullptr;
                u32 n = eh_label_at(found + 2, limit, &end);
                if (n < first_new && end + 2 <= limit && end[0] == ' ' && end[1] == ']') {
                    putf(e->out, "%%L%u", last[n]);
                } else {
                    put(e->out, Str{found, static_cast<u64>(end - found)});
                }
                c = end;
            }
            put(e->out, Str{c, static_cast<u64>(limit - c)});
            put(e->out, str_lit("\n"));
            continue;
        }
        put(e->out, Str{line, nl != nullptr ? len + 1 : len});
    }
    e->labels = label;
    if (e->block < first_new) e->block = last[e->block];
}

// The handler written from `from`, whose pad is %cp<pad>, as a funclet: its calls carry the
// bundle, and a jump out of it or a return is a catchret first.
static void eh_funclet(Emit* e, u64 from, u32 pad) {
    Str text = eh_take(e, from);
    u32 limit_label = e->labels;
    u8* inside = static_cast<u8*>(arena_push(e->scratch, u64{limit_label} + 1, 1));
    std::memset(inside, 0, u64{limit_label} + 1);
    for (u64 at = 0; at < text.len;) {
        const char* line = text.data + at;
        const char* nl = static_cast<const char*>(std::memchr(line, '\n', text.len - at));
        u64 len = nl != nullptr ? static_cast<u64>(nl - line) : text.len - at;
        at += len + 1;
        const char* end = nullptr;
        if (len > 2 && line[0] == 'L' && line[len - 1] == ':') {
            u32 label = eh_label_at(line + 1, line + len - 1, &end);
            if (label < limit_label) inside[label] = 1;
        }
    }
    Str result_slot = {};
    for (u64 at = 0; at < text.len && e->why == nullptr;) {
        const char* line = text.data + at;
        const char* nl = static_cast<const char*>(std::memchr(line, '\n', text.len - at));
        u64 len = nl != nullptr ? static_cast<u64>(nl - line) : text.len - at;
        at += len + 1;
        u64 call_at = 0;
        if (eh_call(line, len, &call_at, true)) {
            if (line[len - 1] != ')') {
                fail(e, "a call in a handler written with attributes after it");
                return;
            }
            putf(e->out, "%.*s [ \"funclet\"(token %%cp%u) ]\n", static_cast<int>(len), line, pad);
            continue;
        }
        if (eh_starts(line, len, "  ret ")) {
            u32 out_label = e->labels++;
            if (len == 10 && eh_starts(line, len, "  ret void")) {
                putf(e->out, "  catchret from %%cp%u to label %%L%u\nL%u:\n  ret void\n", pad, out_label, out_label);
                continue;
            }
            // "ret T v": v is kept in a slot while the funclet ends.
            const char* space = line + len;
            while (space > line + 6 && space[-1] != ' ') --space;
            Str type = Str{line + 6, static_cast<u64>(space - 1 - (line + 6))};
            Str value = Str{space, static_cast<u64>(line + len - space)};
            if (space <= line + 7 || value.len == 0 || value.data[value.len - 1] == '}' || value.data[value.len - 1] == ']' || value.data[value.len - 1] == '>') {
                fail(e, "a return of this kind in a handler");
                return;
            }
            if (result_slot.len == 0) result_slot = temp_slot(e, 64, 32);
            if (e->why != nullptr) return;
            Str loaded = temp_name(e);
            putf(e->out, "  store %.*s %.*s, ptr %.*s\n  catchret from %%cp%u to label %%L%u\nL%u:\n  %.*s = load %.*s, ptr %.*s\n  ret %.*s %.*s\n",
                 S(type), S(value), S(result_slot), pad, out_label, out_label, S(loaded), S(type), S(result_slot), S(type), S(loaded));
            continue;
        }
        if (eh_starts(line, len, "  br label %L")) {
            const char* end = nullptr;
            u32 target = eh_label_at(line + 13, line + len, &end);
            if (target != kNoLabel && end == line + len && (target >= limit_label || !inside[target])) {
                putf(e->out, "  catchret from %%cp%u to label %%L%u\n", pad, target);
                continue;
            }
        } else {
            // A jump on a condition out of the handler is not followed.
            const char* c = line;
            const char* limit = line + len;
            while (c < limit) {
                const char* found = eh_find(c, static_cast<u64>(limit - c), "label %L");
                if (found == nullptr) break;
                const char* end = nullptr;
                u32 target = eh_label_at(found + 8, limit, &end);
                if (target != kNoLabel && (target >= limit_label || !inside[target])) {
                    fail(e, "a jump on a condition out of a handler");
                    return;
                }
                c = end;
            }
        }
        put(e->out, Str{line, nl != nullptr ? len + 1 : len});
    }
}

void try_statement(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (e->try_depth != 0) {
        fail(e, "a try in a try or in a handler");
        return;
    }
    u32 handlers[64] = {};
    u32 count = 0;
    for (u32 child = p->nodes.data[n.first].next; child != 0; child = p->nodes.data[child].next) {
        if (count == 64) {
            fail(e, "a try with this many handlers");
            return;
        }
        handlers[count++] = child;
    }
    if (!put_personality(e, false)) return;
    ensure_block(e);
    u32 dispatch = e->labels++;
    u32 after = e->labels++;
    u32 start_block = e->block;
    u64 body_from = arena_pos(e->out) - e->fn_start;
    ++e->try_depth;
    statement(e, n.first);
    --e->try_depth;
    if (e->why != nullptr) return;
    if (!e->terminated) branch(e, after);
    eh_invokes(e, body_from, start_block, dispatch);
    u32 first_pad = e->labels;
    e->labels += count;
    putf(e->out, "L%u:\n  %%cs%u = catchswitch within none [", dispatch, dispatch);
    for (u32 i = 0; i < count; ++i) putf(e->out, "%slabel %%L%u", i != 0 ? ", " : "", first_pad + i);
    put(e->out, str_lit("] unwind to caller\n"));
    for (u32 i = 0; i < count && e->why == nullptr; ++i) {
        const Node& h = p->nodes.data[handlers[i]];
        u32 block = h.first;
        u32 decl = 0;
        if (block != 0 && p->nodes.data[block].kind == NodeKind::DeclStmt) {
            const Node& ds = p->nodes.data[block];
            if (ds.extra > ds.ref) decl = ds.ref;
            block = ds.next;
        }
        u32 pad = first_pad + i;
        putf(e->out, "L%u:\n", pad);
        e->block = pad;
        e->terminated = false;
        if (decl == 0) {
            putf(e->out, "  %%cp%u = catchpad within %%cs%u [ptr null, i32 64, ptr null]\n", pad, dispatch);
        } else {
            e->at_tok = p->decls.data[decl].tok;
            QualType type = declared_type(e, decl);
            if (type == 0 || is_unresolved(s, type)) {
                fail(e, "a catch parameter with no type");
                return;
            }
            u32 flags = 0;
            QualType caught = type;
            if (is_reference(s, type)) {
                flags |= 8;
                caught = canonical_type(s, type).a;
            }
            Type ct = canonical_type(s, caught);
            if (ct.kind == TypeKind::Pointer) {
                QualType pointee = canonical(s, ct.a);
                if (pointee & kQualConst) flags |= 1;
                if (pointee & kQualVolatile) flags |= 2;
            }
            if (!(flags & 8) && ct.kind == TypeKind::Record && needs_destruction(s, caught, 0)) {
                fail(e, "a class caught by value that has a destructor");
                return;
            }
            Str td = eh_type_descriptor(e, caught);
            if (e->why != nullptr) return;
            bool named = p->decls.data[decl].name != 0;
            putf(e->out, "  %%cp%u = catchpad within %%cs%u [ptr @\"%.*s\", i32 %u, ptr ", pad, dispatch, S(td), flags);
            if (named) {
                put_slot(e, decl);
            } else {
                put(e->out, str_lit("null"));
            }
            put(e->out, str_lit("]\n"));
        }
        u64 from = arena_pos(e->out) - e->fn_start;
        ++e->try_depth;
        statement(e, block);
        --e->try_depth;
        if (e->why != nullptr) return;
        if (!e->terminated) branch(e, after);
        eh_funclet(e, from, pad);
    }
    if (e->why != nullptr) return;
    e->terminated = true;
    begin_block(e, after);
}

// ---- __try --------------------------------------------------------------------------------
//
// "__try { ... } __except (filter) { ... }" as clang-cl writes it: the personality is
// __C_specific_handler, every call in the __try block is an invoke that unwinds to a catchswitch
// with one catchpad, which names the filter's function (or null for a filter that is 1, which
// takes every exception). The pad leaves by catchret to the __except block, which is written as
// any other block is: it is no funclet. A function with a __try has no objects whose destructors
// would have to run as an exception passes (clang-cl and MSVC refuse one), so nothing else unwinds.

// The filter's function, "?filt$<n>@0@<the function's name>", written before the function it is
// in, as emit_lambda writes a lambda's. The personality calls it with the exception's
// EXCEPTION_POINTERS and the frame; it names nothing of the function's own, which would need
// llvm.localrecover. False, with nothing written, if it cannot be generated.
static bool emit_seh_filter(Emit* outer, u32 filter, Str name) {
    Module* m = outer->m;
    u64 from = outer->fn_start;
    u64 kept = arena_pos(m->out) - from;
    char* saved = static_cast<char*>(arena_push(m->scratch, kept != 0 ? kept : 1, 1));
    std::memcpy(saved, m->out->base + from, kept);
    arena_reset_to(m->out, from);
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = outer->s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->fn = outer->fn;
    e->inst = outer->inst;
    e->fn_start = from;
    e->typer = outer->typer;
    e->initializers = outer->initializers;
    e->seh_filter = true;
    putf(e->out, "define internal noundef i32 @\"%.*s\"(ptr noundef %%seh.info, ptr noundef %%seh.frame) {\nL0:\n", S(name));
    e->labels = 1;
    e->slots_at = arena_pos(e->out);
    Val value = rvalue(e, filter);
    Str result = e->why == nullptr ? to_scalar(e, value, Scalar{kInt, 32, true}, false) : Str{};
    if (e->why == nullptr && e->temp_count != 0) fail(e, "a filter that makes an object with a destructor");
    if (e->why == nullptr) {
        ensure_block(e);
        putf(e->out, "  ret i32 %.*s\n}\n\n", S(result));
    }
    put_temp_slots(e);
    bool ok = e->why == nullptr;
    if (!ok) {
        outer->why = e->why;  // (and Module::fail_tok, where the filter stopped)
        arena_reset_to(m->out, from);
    }
    // The function the __try is in goes on after it.
    u64 added = arena_pos(m->out) - from;
    std::memcpy(arena_push(m->out, kept, 1), saved, kept);
    outer->fn_start += added;
    outer->slots_at += added;
    return ok;
}

void seh_try_statement(Emit* e, u32 node) {
    Sema* s = e->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 body = n.first;
    u32 handler = body != 0 ? p->nodes.data[body].next : 0;
    if (handler == 0 || p->nodes.data[handler].kind != NodeKind::SehExcept) {
        fail(e, "a __try with a __finally");
        return;
    }
    if (e->try_depth != 0) {
        fail(e, "a __try in a try or in a handler");
        return;
    }
    u32 filter = p->nodes.data[handler].first;
    u32 block = filter != 0 ? p->nodes.data[filter].next : 0;
    if (block == 0) {
        fail(e, "a __except with no block");
        return;
    }
    Value known = {};
    Why known_why = Why::None;
    bool catch_all = eval_node(s, filter, e->typer.env, &known, &known_why) && known.bits == 1;
    Str filter_name = {};
    if (!catch_all) {
        if (e->typer.lambda_count != 0) {
            fail(e, "a __try with a filter in a lambda");
            return;
        }
        // "?run@@YAHH@Z": the function's name is what is between the "?" and the "@@" that ends it.
        Str parent = mangled(e, e->fn, e->inst);
        u64 end = 0;
        bool plain = parent.len > 2 && parent.data[0] == '?';
        for (u64 i = 1; plain && i + 1 < parent.len && end == 0; ++i) {
            if (parent.data[i] == '?' || parent.data[i] == '$') plain = false;
            if (parent.data[i] == '@' && parent.data[i + 1] == '@') end = i + 2;
        }
        if (!plain || end == 0) {
            fail(e, "a __try with a filter in a function of this name");
            return;
        }
        char* text = static_cast<char*>(arena_push(e->scratch, end + 32, 1));
        int len = std::snprintf(text, end + 32, "?filt$%u@0@%.*s", e->seh_filters++, static_cast<int>(end - 1), parent.data + 1);
        filter_name = Str{text, static_cast<u64>(len)};
        if (!emit_seh_filter(e, filter, filter_name)) return;
    }
    if (!put_personality(e, true)) return;
    ensure_block(e);
    u32 dispatch = e->labels++;
    u32 after = e->labels++;
    u32 start_block = e->block;
    u64 body_from = arena_pos(e->out) - e->fn_start;
    u32 outer_leave = e->seh_leave;
    e->seh_leave = after;
    ++e->try_depth;
    statement(e, body);
    --e->try_depth;
    e->seh_leave = outer_leave;
    if (e->why != nullptr) return;
    if (!e->terminated) branch(e, after);
    eh_invokes(e, body_from, start_block, dispatch);
    u32 pad = e->labels++;
    u32 handler_block = e->labels++;
    putf(e->out, "L%u:\n  %%cs%u = catchswitch within none [label %%L%u] unwind to caller\nL%u:\n  %%cp%u = catchpad within %%cs%u [ptr ", dispatch, dispatch, pad, pad, pad,
         dispatch);
    if (catch_all) {
        put(e->out, str_lit("null"));
    } else {
        putf(e->out, "@\"%.*s\"", S(filter_name));
    }
    putf(e->out, "]\n  catchret from %%cp%u to label %%L%u\n", pad, handler_block);
    e->terminated = true;
    begin_block(e, handler_block);
    statement(e, block);
    if (e->why != nullptr) return;
    if (!e->terminated) branch(e, after);
    e->terminated = true;
    begin_block(e, after);
}

// The special members exported class `type` exports; and those of each base that is a class
// template's specialization, which the class's export makes exported too (as MSVC does).
static void export_class_specials(Module* m, QualType type, IrStats* stats, u32 depth) {
    Sema* s = m->s;
    Why why = Why::None;
    const RecordLayout* found = depth <= 8 ? sema_type_layout(s, type, &why) : nullptr;
    if (found == nullptr) return;
    const RecordLayout layout = *found;
    DeclaredSpecials declared = declared_specials(s, &layout);
    for (u32 kind = kSpecialDefault; kind <= kSpecialDestructor; ++kind) {
        u32 own = declared.decl[kind];
        // (One declared "= default" is as one not declared: made where it is not trivial.)
        bool made = own != 0 ? declared.defaulted[kind] && !declared.deleted[kind] : implicitly_declared(declared, kind);
        if (made) {
            bool assign = kind == kSpecialCopyAssign || kind == kSpecialMoveAssign;
            made = kind == kSpecialDestructor ? needs_destruction(s, type, 0) : assign || !special_trivial(s, &layout, kind, 0);
        }
        if (!made || (kind != kSpecialDestructor && special_deleted(s, &layout, kind, 0))) continue;
        emit_special(m, type, kind, own, kind == kSpecialDestructor && own == 0 && destructor_virtual(s, &layout, 0), stats, true);
    }
    if (layout.vbase_count != 0 && depth == 0) {
        // Its vbtables, exported with it whether or not a constructor here stores them.
        Emit emit = {};
        emit.m = m;
        emit.s = s;
        emit.out = m->out;
        emit.scratch = m->scratch;
        store_vbptrs(&emit, Str{}, &layout);
    }
    for (u32 i = 0; i < layout.base_count; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        if (base.inst == 0) continue;
        Why base_why = Why::None;
        const RecordLayout* bl = layout_of(s, base.decl, base.inst, &base_why);
        if (bl != nullptr) export_class_specials(m, layout_type(s, bl), stats, depth + 1);
    }
}

// The default constructor closure of class `decl` ("??_F"), as MSVC and clang-cl give a class
// whose exported default constructor has parameters, every one with a default: a function that
// takes only the object and calls that constructor with the defaults, for what cannot pass
// them (an array's elements made by "new T[n]" in another module).
static void emit_constructor_closure(Module* m, u32 decl, IrStats* stats) {
    Sema* s = m->s;
    const Parser* p = s->p;
    u32 scope = p->decls.data[decl].own_scope;
    const u32* latest = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    u32 ctor = 0;
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
        QualType type = decl_type(s, x, 0);
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) continue;
        u32 params = 0;
        u32 defaulted = 0;
        for (u32 child = d.first_child; child != 0; child = p->decls.data[child].next) {
            const Decl& pd = p->decls.data[child];
            if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].owner != x) continue;
            ++params;
            if (pd.init != 0) ++defaulted;
        }
        if (params != 0 && defaulted == params && params == canonical_type(s, type).c) ctor = x;
    }
    const DeclSyntax* cx = ctor != 0 ? syntax_or_null(s, ctor) : nullptr;
    if (ctor == 0 || (cx != nullptr && (cx->extra & kSyntaxDeleted))) return;
    // (Where the constructor is defined and exported: an exported class's, or one declared so.)
    if (!has_body(s, definition_of(s, ctor, 0)) || !sema_declspec(s, ctor, str_lit("dllexport"))) return;
    if (m->pch_object && decl >= m->prefix_decls) return;
    u64 name_at = arena_pos(m->scratch);
    put(m->scratch, str_lit("??_F"));
    if (!sema_mangle_class(s, type_record(s, tag_key(s, decl), 0), m->scratch)) return;
    put(m->scratch, str_lit("QEAAXXZ"));
    Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + name_at, arena_pos(m->scratch) - name_at};
    u32 index = note_used(m, name, 0, 0, true);
    if (m->used.data[index].defined) return;
    ++stats->functions;
    u64 start = arena_pos(m->out);
    Emit emit = {};
    Emit* e = &emit;
    e->m = m;
    e->s = s;
    e->out = m->out;
    e->scratch = m->scratch;
    e->labels = 1;
    putf(m->out, "$\"%.*s\" = comdat any\n\ndefine weak_odr dso_local dllexport void @\"%.*s\"(ptr %%this) comdat {\nL0:\n", S(name), S(name));
    e->slots_at = arena_pos(m->out);
    emit_call(e, 0, ctor, 0, 0, false, nullptr, 0, false, str_lit("%this"));
    // (The defaults' temporaries are ended after the call, and their slots made first.)
    if (e->why == nullptr) flush_temps(e);
    if (e->why == nullptr) {
        ensure_block(e);
        put(m->out, str_lit("  ret void\n}\n\n"));
    }
    if (e->why == nullptr && e->slot_count != 0) {
        u64 mark = arena_pos(e->scratch);
        for (u32 i = 0; i < e->slot_count; ++i) {
            putf(e->scratch, "  %%m%u = alloca [%u x i8], align %u\n", i, e->slot_sizes[i], e->slot_aligns[i] & ~kSlotZeroed);
            if (e->slot_aligns[i] & kSlotZeroed) putf(e->scratch, "  store i8 0, ptr %%m%u, align 1\n", i);
        }
        u64 len = arena_pos(e->scratch) - mark;
        u64 tail = arena_pos(e->out) - e->slots_at;
        arena_push(e->out, len, 1);
        std::memmove(e->out->base + e->slots_at + len, e->out->base + e->slots_at, tail);
        std::memcpy(e->out->base + e->slots_at, e->scratch->base + mark, len);
    }
    if (e->why != nullptr) {
        arena_reset_to(m->out, start);
        putf(m->out, "; not generated: %.*s: %s\n\n", S(name), e->why);
        return;
    }
    m->used.data[index].defined = true;
    ++stats->generated;
}

// The special members every exported class defined in the translation unit exports.
static void emit_exported_specials(Module* m, IrStats* stats) {
    Sema* s = m->s;
    const Parser* p = s->p;
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Class || !(d.flags & kDeclDefinition) || d.name == 0) continue;
        if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal)) continue;
        ScopeKind where = p->scopes.data[d.scope].kind;
        if (where != ScopeKind::Namespace && where != ScopeKind::Class) continue;
        if (decl_is_dependent(s, decl)) continue;
        // (A closure goes with an exported constructor defined here, its class exported or not.)
        emit_constructor_closure(m, decl, stats);
        if (!class_is_exported(s, decl)) continue;
        if (!m->pch_object && decl < m->prefix_decls) continue;  // (the precompiled prefix's object's)
        export_class_specials(m, type_record(s, tag_key(s, decl), 0), stats, 0);
    }
}

// Whether function `decl` of `inst` is defined in the precompiled prefix's object and not here:
// one of the prefix's that is exported (IrOptions::prefix_decls).
static bool in_pch_object(Module* m, u32 decl, u32 inst) {
    if (m->pch_object || inst != 0 || decl >= m->prefix_decls) return false;
    bool comdat = false;
    return std::strstr(linkage_of(m->s, decl, 0, true, &comdat), "dllexport") != nullptr;
}

static void emit_one(Module* m, u32 decl, u32 inst, IrStats* stats) {
    Sema* s = m->s;
    const Decl& d = s->p->decls.data[decl];
    ++stats->functions;
    u64 mark = arena_pos(m->scratch);
    const char* why = nullptr;
    Str name = {};
    if (sema_mangle(s, decl, inst, m->scratch)) {
        name = Str{reinterpret_cast<const char*>(m->scratch->base) + mark, arena_pos(m->scratch) - mark};
    } else {
        why = "a function with no mangled name yet";
        m->fail_tok = d.tok;  // (where it is declared)
    }
    if (why == nullptr) {
        // Defined once, though a call may have named it already.
        u32 index = note_used(m, name, decl, inst, true);
        if (m->used.data[index].defined || in_pch_object(m, decl, inst)) {
            --stats->functions;
            return;
        }
        m->fail_tok = 0;
        m->closure_elsewhere = false;
        if (emit_function(m, decl, inst, name, &why)) {
            m->used.data[index].defined = true;
            ++stats->generated;
            return;
        }
        if (m->closure_elsewhere && !m->no_deferring) {
            // (Its lambda's function may be among those still to be generated: tried again then.)
            m->deferred.push(Entity{decl, inst});
            --stats->functions;
            return;
        }
    }
    Str shown = name.len != 0 ? name : d.name != 0 && d.name < kNameSpecial ? ident_text(s, d.name) : str_lit("(a function)");
    putf(m->out, "; not generated: %.*s: %s\n", S(shown), why);
    // (And where, as far as it is known: the file and line of what was being generated.)
    if (m->fail_tok != 0) {
        Str file = {};
        u32 line = 0;
        parse_token_place(const_cast<Parser*>(s->p), m->fail_tok, &file, &line);
        putf(m->out, ";   at %.*s(%u)\n", S(file), line);
    }
    put(m->out, str_lit("\n"));
}

// The text of adjacent plain string literals from `at`, joined ("a" "b" is "ab"), into `scratch`;
// *at moves past them.
// The linker options' metadata is numbered from here, apart from the debug information's.
const u32 kLinkerOptionIds = 1u << 30;

static Str joined_strings(const Parser* p, Arena* scratch, const PpToken* t, u32 count, u32* at) {
    Str pieces[16] = {};
    u32 piece_count = 0;
    u64 total = 0;
    for (; *at < count && t[*at].kind == Tok::StringLiteral; ++*at) {
        Str text = pp_spelling(p->pp, scratch, t[*at]);
        if (text.len < 2 || text.data[0] != '"' || piece_count == 16) return Str{};
        pieces[piece_count++] = Str{text.data + 1, text.len - 2};
        total += text.len - 2;
    }
    char* joined = push_array<char>(scratch, total + 1);
    u64 len = 0;
    for (u32 i = 0; i < piece_count; ++i) {
        std::memcpy(joined + len, pieces[i].data, pieces[i].len);
        len += pieces[i].len;
    }
    return Str{joined, len};
}

// What the translation unit's pragmas tell the linker, as clang writes it into the object file:
// "#pragma comment(lib, "x")" is /DEFAULTLIB:x.lib, "#pragma comment(linker, "...")" the text,
// and "#pragma detect_mismatch("n", "v")" /FAILIFMISMATCH:"n=v".
static void emit_linker_options(Sema* s, Arena* out, Arena* scratch) {
    const Parser* p = s->p;
    const u32* words = p->keywords->words;
    u32 count = 0;
    for (u32 i = 0; i + 1 < p->linker_pragmas.count; i += 2) {
        Temp temp = temp_begin(scratch);
        const PpToken* t = p->pp->out.data + p->linker_pragmas.data[i];
        u32 n = p->linker_pragmas.data[i + 1];
        Str option = {};
        u32 at = 2;
        if (n >= 4 && t[1].kind == Tok::LParen && t[0].ident == words[kWord_comment] && t[2].kind == Tok::Identifier && t[3].kind == Tok::Comma) {
            u32 kind = t[2].ident;
            at = 4;
            Str text = joined_strings(p, scratch, t, n, &at);
            u64 mark = arena_pos(scratch);
            if (kind == words[kWord_lib] && text.len != 0) {
                bool quote = false;
                for (u64 k = 0; k < text.len; ++k) quote |= text.data[k] == ' ';
                bool has_lib = text.len >= 4 && (text.data[text.len - 4] == '.') && (text.data[text.len - 3] | 32) == 'l' &&
                               (text.data[text.len - 2] | 32) == 'i' && (text.data[text.len - 1] | 32) == 'b';
                bool has_a = text.len >= 2 && text.data[text.len - 2] == '.' && (text.data[text.len - 1] | 32) == 'a';
                putf(scratch, "/DEFAULTLIB:%s%.*s%s%s", quote ? "\"" : "", S(text), has_lib || has_a ? "" : ".lib", quote ? "\"" : "");
                option = Str{reinterpret_cast<const char*>(scratch->base) + mark, arena_pos(scratch) - mark};
            } else if (kind == words[kWord_linker]) {
                option = text;
            }
        } else if (n >= 5 && t[1].kind == Tok::LParen && t[0].ident == words[kWord_detect_mismatch]) {
            Str name = joined_strings(p, scratch, t, n, &at);
            if (at < n && t[at].kind == Tok::Comma) {
                ++at;
                Str value = joined_strings(p, scratch, t, n, &at);
                u64 mark = arena_pos(scratch);
                putf(scratch, "/FAILIFMISMATCH:\"%.*s=%.*s\"", S(name), S(value));
                option = Str{reinterpret_cast<const char*>(scratch->base) + mark, arena_pos(scratch) - mark};
            }
        }
        if (option.len != 0) {
            putf(out, "%s!%u = !{!\"", count == 0 ? "\n" : "", kLinkerOptionIds + count);
            for (u64 k = 0; k < option.len; ++k) {
                unsigned char c = static_cast<unsigned char>(option.data[k]);
                if (c == '\\' || c == '"' || c < 0x20 || c >= 0x7F) {
                    putf(out, "\\%02X", c);
                } else {
                    putf(out, "%c", c);
                }
            }
            put(out, str_lit("\"}\n"));
            ++count;
        }
        temp_end(temp);
    }
    if (count == 0) return;
    put(out, str_lit("!llvm.linker.options = !{"));
    for (u32 k = 0; k < count; ++k) putf(out, "%s!%u", k == 0 ? "" : ", ", kLinkerOptionIds + k);
    put(out, str_lit("}\n"));
}

Str ir_emit_module(Sema* s, Arena* out, Arena* scratch, IrStats* stats, IrOptions options) {
    const Parser* p = s->p;
    u64 start = arena_pos(out);
    Temp temp = temp_begin(scratch);
    Module module = {};
    Module* m = &module;
    m->s = s;
    m->out = out;
    m->scratch = scratch;
    m->used.init(scratch, 64);
    m->used_index.init(scratch, 64);
    m->string_of_node.init(scratch, 64);
    m->wanted.init(scratch, 64);
    m->is_wanted.init(scratch, 64);
    m->deferred.init(scratch, 16);
    m->strings.init(scratch, 64);
    m->string_units.init(scratch, 64);
    m->tables.init(scratch, 64);
    m->intrinsics.init(scratch, 16);
    m->lambdas.init(scratch, 16);
    m->static_keys.init(scratch, 16);
    m->static_names.init(scratch, 16);
    m->static_definitions.init(scratch, 16);
    m->static_guards.init(scratch, 16);
    m->static_bits.init(scratch, 16);
    m->static_end_names.init(scratch, 16);
    m->static_end_types.init(scratch, 16);
    m->captures.init(scratch, 32);
    m->deleters.init(scratch, 64);
    m->specials.init(scratch, 16);
    m->special_kinds.init(scratch, 16);
    m->special_decls.init(scratch, 16);
    m->thunks.init(scratch, 16);
    m->failed_globals.init(scratch, 16);
    m->global_init_names.init(scratch, 16);
    m->global_init_keys.init(scratch, 16);
    m->debug = !options.no_debug_info;
    m->prefix_decls = options.prefix_decls;
    m->pch_object = options.pch_object;
    m->debug_files.init(scratch, 16);
    m->debug_fns.init(scratch, 256);
    m->debug_vars.init(scratch, 256);
    *stats = IrStats{};
    put(out, str_lit("target datalayout = \"e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128\"\n"));
    put(out, str_lit("target triple = \"x86_64-pc-windows-msvc\"\n\n"));
    // The variables first: each one whose value is computed when the program starts is then
    // known, made or not, before a function names it.
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        ScopeKind where = p->scopes.data[d.scope].kind;
        if (d.kind != DeclKind::Var || (where != ScopeKind::Namespace && where != ScopeKind::Class)) continue;
        // A variable of a namespace, or a static member's definition outside its class.
        if (where == ScopeKind::Namespace || d.parent != p->scopes.data[d.scope].owner) emit_variable(m, decl);
    }
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        ScopeKind where = p->scopes.data[d.scope].kind;
        if (where != ScopeKind::Namespace && where != ScopeKind::Class) continue;
        if (d.kind == DeclKind::Var) continue;
        // (A member of a class template's instance that the program defines for that instance,
        // "template <> void C<int>::f() {}", is a function like any other.)
        u32 member_inst = 0;
        if (where == ScopeKind::Class) {
            // A member of a class that is a template, or inside one or a function, is not one function.
            u32 owner = p->scopes.data[d.scope].owner;
            if (owner == 0 || (d.flags & kDeclFriend)) continue;
            if ((p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal)) || decl_is_dependent(s, owner)) {
                if (d.kind != DeclKind::Function || d.parent == owner || (d.flags & kDeclTemplated)) continue;
                member_inst = specialized_member_inst(s, decl);
                if (member_inst == 0) continue;
            }
        }
        if (d.kind != DeclKind::Function || !has_body(s, decl)) continue;
        if ((d.flags & (kDeclTemplated | kDeclLocal | kDeclHidden | kDeclLambda)) || (member_inst == 0 && decl_is_dependent(s, decl))) continue;
        // A friend defined inside a class template is made anew by each of its specializations.
        bool in_template = false;
        for (u32 up = d.parent; up != 0 && !in_template; up = p->decls.data[up].parent) {
            DeclKind kind = p->decls.data[up].kind;
            in_template = (p->decls.data[up].flags & (kDeclTemplated | kDeclSpecialization)) != 0 || kind == DeclKind::ClassTemplate ||
                          kind == DeclKind::FunctionTemplate;
        }
        if (in_template && member_inst == 0) continue;
        // A function template's instance the program specializes itself is that instance, which
        // other object files may call as they may any function, as clang-cl has it.
        u32 spec_inst = member_inst;
        if (member_inst == 0 && (d.flags & kDeclSpecialization) && specialized_template(s, decl, &spec_inst) == 0) continue;
        // One that other object files cannot call waits until something here calls it.
        bool comdat = false;
        const char* linkage = linkage_of(s, decl, spec_inst, true, &comdat);
        if (linkage[0] != 'd' && linkage[0] != 'w') continue;
        // (The precompiled prefix's object: only its exported functions, and what they need.)
        if (m->pch_object && std::strstr(linkage, "dllexport") == nullptr) continue;
        emit_one(m, decl, spec_inst, stats);
    }
    emit_exported_specials(m, stats);
    // The members of the class templates' instances an exported class derives from: exported with
    // it, each one, whether used here or not.
    sema_exported_base(s, 1);
    // (With a precompiled prefix's object, those an exported class of the prefix derives from
    // are its; this module is that object if it has no others.)
    HashMap<u64, u32> prefix_bases = {};
    prefix_bases.init(scratch, 16);
    if (m->prefix_decls != 0) {
        for (u32 x = 1; x < m->prefix_decls && x < p->decls.count; ++x) {
            const Decl& d = p->decls.data[x];
            if (d.kind != DeclKind::Class || d.own_scope == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal)) || decl_is_dependent(s, x)) continue;
            if (!sema_declspec(s, x, str_lit("dllexport"))) continue;
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, tag_key(s, x), 0, &why);
            if (layout == nullptr) continue;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace base = s->bases.data[layout->first_base + i];
                if (base.inst != 0) prefix_bases.find_or_add(base.inst, 1);
            }
        }
    }
    for (u32 i = 0; i < s->exported_bases.count; ++i) {
        Entity base = s->exported_bases.data[i];
        if ((prefix_bases.find(base.inst) != nullptr) != m->pch_object) continue;
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, base.decl, base.inst, &why);
        if (layout == nullptr) continue;
        for (u32 child = p->decls.data[layout->decl].first_child; child != 0; child = p->decls.data[child].next) {
            const Decl& cd = p->decls.data[child];
            if (cd.kind == DeclKind::Var && cd.init == 0) {
                // A static member defined outside the class for every instance, as zero.
                u32 outside = sema_template_member_definition(s, child);
                u32 init = outside != 0 ? p->decls.data[outside].init : 0;
                QualType type = outside != 0 ? decl_type(s, child, base.inst) : 0;
                if (type == 0 || is_unresolved(s, type) || is_reference(s, type)) continue;
                Value value = {};
                Why value_why = Why::None;
                bool zero = init == 0 ? zero_object(s, type, 0) || scalar_of(s, type).kind != kNone
                                      : p->nodes.data[init].kind == NodeKind::Nullptr ||
                                            (scalar_of(s, type).kind != kNone && eval_node(s, init, Env{base.inst, child}, &value, &value_why) && value.bits == 0);
                if (!zero) continue;
                u64 at = arena_pos(m->scratch);
                if (!sema_mangle(s, child, base.inst, m->scratch)) continue;
                Str name = Str{reinterpret_cast<const char*>(m->scratch->base) + at, arena_pos(m->scratch) - at};
                u32 index = note_used(m, name, child, base.inst, false);
                if (m->used.data[index].defined) continue;
                u64 size = 0;
                u32 align = 1;
                if (!sema_size_align(s, type, &size, &align, &value_why) || size == 0) continue;
                putf(m->out, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = weak_odr dso_local dllexport global [%llu x i8] zeroinitializer, comdat, align %u\n\n", S(name), S(name),
                     static_cast<unsigned long long>(size), align);
                index = note_used(m, name, child, base.inst, false);
                m->used.data[index].defined = true;
                continue;
            }
            if (cd.kind != DeclKind::Function || (cd.flags & (kDeclFriend | kDeclTemplated))) continue;
            u32 definition = definition_of(s, child, base.inst);
            bool comdat = false;
            if (!has_body(s, definition) || linkage_of(s, definition, base.inst, true, &comdat)[0] != 'w') continue;
            bool added = false;
            m->is_wanted.find_or_add((u64{base.inst} << 32) | definition, 1, &added);
            if (added) m->wanted.push(Entity{definition, base.inst});
        }
    }
    // The functions asked for, and the tables of the classes objects were made of; a table
    // asks for its functions, and a function may make objects of more classes.
    u32 wanted_done = 0;
    u32 tables_done = 0;
    u32 deleters_done = 0;
    u32 ends_done = 0;
    u32 specials_done = 0;
    u32 deferred_done = 0;
    for (;;) {
        while (wanted_done < m->wanted.count || tables_done < m->tables.count || deleters_done < m->deleters.count || ends_done < m->static_end_names.count ||
               specials_done < m->specials.count) {
            for (; specials_done < m->specials.count; ++specials_done) {
                emit_special(m, m->specials.data[specials_done], m->special_kinds.data[specials_done], m->special_decls.data[specials_done], false, stats, false);
            }
            for (; deleters_done < m->deleters.count; ++deleters_done) emit_deleter(m, m->deleters.data[deleters_done]);
            for (; ends_done < m->static_end_names.count; ++ends_done) emit_static_end(m, ends_done);
            for (; wanted_done < m->wanted.count; ++wanted_done) {
                Entity wanted = m->wanted.data[wanted_done];
                emit_one(m, wanted.decl, wanted.inst, stats);
            }
            for (; tables_done < m->tables.count; ++tables_done) emit_table(m, m->tables.data[tables_done]);
        }
        // Those that needed a closure from a function not generated then, tried again: while one
        // more is generated each time, and at last without deferring again.
        if (deferred_done == m->deferred.count) break;
        u32 generated_before = stats->generated;
        u32 end = m->deferred.count;
        for (; deferred_done < end; ++deferred_done) emit_one(m, m->deferred.data[deferred_done].decl, m->deferred.data[deferred_done].inst, stats);
        if (stats->generated == generated_before) {
            m->no_deferring = true;
            for (u32 i = deferred_done; i < m->deferred.count; ++i) emit_one(m, m->deferred.data[i].decl, m->deferred.data[i].inst, stats);
            deferred_done = m->deferred.count;
        }
    }
    if (m->uses_purecall) put(out, str_lit("declare dso_local void @_purecall()\n\n"));
    if (m->uses_guards) {
        put(out, str_lit("@_Init_thread_epoch = external thread_local global i32, align 4\n\ndeclare dso_local void @_Init_thread_header(ptr)\n\n"
                         "declare dso_local void @_Init_thread_footer(ptr)\n\n"));
    }
    if (m->global_inits != 0) {
        // What runs when the program starts, in the order the variables are declared.
        putf(out, "@llvm.global_ctors = appending global [%u x { i32, ptr, ptr }] [", m->global_inits);
        for (u32 i = 0; i < m->global_inits; ++i) {
            Str key = m->global_init_keys.data[i];
            putf(out, "%s{ i32, ptr, ptr } { i32 65535, ptr @\"%.*s\", ", i != 0 ? ", " : "", S(m->global_init_names.data[i]));
            if (key.len != 0) {
                putf(out, "ptr @\"%.*s\" }", S(key));
            } else {
                put(out, str_lit("ptr null }"));
            }
        }
        put(out, str_lit("]\n\n"));
    }
    if (m->uses_atexit) put(out, str_lit("declare dso_local i32 @atexit(ptr)\n\n"));
    if (m->uses_tlregdtor) put(out, str_lit("declare dso_local i32 @__tlregdtor(ptr)\n\n"));
    for (u32 i = 0; i < m->intrinsics.count; ++i) putf(out, "declare %.*s\n\n", S(m->intrinsics.data[i]));
    // (Not where the program calls that function by name too: its own declaration is written.)
    if (m->uses_delete && !is_used(m, str_lit("??3@YAXPEAX_K@Z"))) put(out, str_lit("declare dso_local void @\"??3@YAXPEAX_K@Z\"(ptr, i64)\n\n"));
    if (m->uses_new_aligned) put(out, str_lit("declare dso_local noundef nonnull ptr @\"??2@YAPEAX_KW4align_val_t@std@@@Z\"(i64, i64)\n\n"));
    if (m->uses_delete_aligned) put(out, str_lit("declare dso_local void @\"??3@YAXPEAX_KW4align_val_t@std@@@Z\"(ptr, i64, i64)\n\n"));
    if (m->uses_new && !is_used(m, str_lit("??2@YAPEAX_K@Z"))) put(out, str_lit("declare dso_local noundef nonnull ptr @\"??2@YAPEAX_K@Z\"(i64)\n\n"));
    if (m->uses_new_array) put(out, str_lit("declare dso_local noundef nonnull ptr @\"??_U@YAPEAX_K@Z\"(i64)\n\n"));
    if (m->uses_delete_array) put(out, str_lit("declare dso_local void @\"??_V@YAXPEAX@Z\"(ptr)\n\n"));
    if (m->uses_delete_array_sized) put(out, str_lit("declare dso_local void @\"??_V@YAXPEAX_K@Z\"(ptr, i64)\n\n"));
    // The string literals: bytes that are not plain characters are written as two hexadecimal digits.
    for (u32 i = 0; i < m->strings.count; ++i) {
        Str bytes = m->strings.data[i];
        u32 unit = m->string_units.data[i];
        u32 align = 1;
        if (unit & 0x80) {
            align = unit & 0x7F;
            unit = 1;
        }
        if (unit != 1) {
            // Wider characters are written as numbers.
            putf(out, "@.str.%u = private unnamed_addr constant [%llu x i%u] [", i, static_cast<unsigned long long>(bytes.len / unit), unit * 8);
            for (u64 k = 0; k < bytes.len; k += unit) {
                u32 value = 0;
                for (u32 b = 0; b < unit; ++b) value |= static_cast<u32>(static_cast<u8>(bytes.data[k + b])) << (8 * b);
                putf(out, "%si%u %u", k != 0 ? ", " : "", unit * 8, static_cast<unsigned>(value));
            }
            putf(out, "], align %u\n\n", unit);
            continue;
        }
        putf(out, "@.str.%u = private unnamed_addr constant [%llu x i8] c\"", i, static_cast<unsigned long long>(bytes.len));
        for (u64 k = 0; k < bytes.len; ++k) {
            u8 c = static_cast<u8>(bytes.data[k]);
            if (c >= 32 && c < 127 && c != '"' && c != '\\') {
                *static_cast<u8*>(arena_push(out, 1, 1)) = c;
            } else {
                putf(out, "\\%02X", c);
            }
        }
        putf(out, "\", align %u\n\n", align);
    }
    for (u32 i = 0; i < m->static_definitions.count; ++i) put(out, m->static_definitions.data[i]);
    if (m->uses_memcpy) put(out, str_lit("declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)\n\n"));
    if (m->uses_memset) put(out, str_lit("declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)\n\n"));
    // What is used and not defined here is declared.
    for (u32 i = 0; i < m->used.count; ++i) {
        const Used used = m->used.data[i];
        if (used.defined) continue;
        if (used.is_function) {
            // (A function declared "= default" has no body to generate: where one is called
            // by its name all the same, the call is of nothing this module or any other
            // defines, and is counted as a function not generated.)
            const DeclSyntax* ux = used.decl != 0 ? syntax_or_null(s, member_declaration(s, used.decl, used.inst)) : nullptr;
            if (ux != nullptr && (ux->extra & kSyntaxDefaulted)) {
                ++stats->functions;
                putf(m->out, "; not generated: %.*s: a function declared \"= default\" that is called by its name%c%c", S(used.name), 10, 10);
            }
            if (used.decl != 0) {
                // (And one with a body that only this module can define, inline or a
                // template's instance: every call of one asks for it to be generated. One
                // that was never asked for would be missing when the program is linked.)
                u32 definition = definition_of(s, used.decl, used.inst);
                const Decl& dd = s->p->decls.data[definition];
                bool comdat = false;
                bool has_body = dd.init != 0 && s->p->nodes.data[dd.init].kind == NodeKind::Body;
                if (has_body && on_demand(s, definition, used.inst, &comdat) &&
                    m->is_wanted.find((u64{used.inst} << 32) | definition) == nullptr) {
                    ++stats->functions;
                    putf(m->out, "; not generated: %.*s: a function that is called and was never asked for%c%c", S(used.name), 10, 10);
                }
            }
            // (One the module also calls as the compiler's own, "__builtin_strlen", is declared
            // once, as that.)
            bool declared_already = false;
            for (u32 k = 0; k < m->intrinsics.count && !declared_already; ++k) {
                Str d = m->intrinsics.data[k];
                for (u64 at = 0; at + used.name.len + 2 <= d.len && !declared_already; ++at) {
                    declared_already = d.data[at] == '@' && std::memcmp(d.data + at + 1, used.name.data, used.name.len) == 0 && d.data[at + 1 + used.name.len] == '(';
                }
            }
            if (!declared_already) declare_function(m, used);
            continue;
        }
        bool var_template = used.inst != 0 && s->insts.data[used.inst].tmpl != 0 && s->p->decls.data[s->insts.data[used.inst].tmpl].kind == DeclKind::VarTemplate;
        u64 member_bits = 0;
        bool inline_member = used.decl != 0 && !var_template && inline_member_value(s, used.decl, used.inst, &member_bits);
        if (inline_member && member_bits != 0) {
            // A static member declared inline (or constexpr) in its class with a number for its
            // value: defined here, and one kept by the program.
            QualType var_type = decl_type(s, used.decl, used.inst);
            Scalar sc = scalar_of(s, var_type);
            // (A floating one's bits are a double's, written in hexadecimal as LLVM takes them.)
            putf(out, sc.kind == kFloat ? "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr dso_local %s %s 0x%016llX, comdat, align %u\n\n"
                                        : "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr dso_local %s %s %llu, comdat, align %u\n\n",
                 S(used.name), S(used.name), (qt_quals(canonical(s, var_type)) & kQualConst) ? "constant" : "global", mem_type(sc),
                 static_cast<unsigned long long>(member_bits), scalar_align(sc));
            continue;
        }
        if (var_template || inline_member) {
            // A variable template's specialization: defined here, zero, and one kept by the program.
            putf(out, "$\"%.*s\" = comdat any\n\n@\"%.*s\" = linkonce_odr dso_local global ", S(used.name), S(used.name));
            u64 at = arena_pos(out);
            u32 var_align = 1;
            QualType var_type = decl_type(s, used.decl, used.inst);
            if (!put_object_type(s, out, var_type, &var_align)) {
                // (An object whose class is not one of plain bytes: as many bytes.)
                arena_reset_to(out, at);
                u64 var_size = 1;
                Why size_why = Why::None;
                sema_size_align(s, var_type, &var_size, &var_align, &size_why);
                putf(out, "[%llu x i8]", static_cast<unsigned long long>(var_size));
            }
            putf(out, " zeroinitializer, comdat, align %u\n\n", var_align);
            continue;
        }
        // A variable defined elsewhere: its type here only says how it is aligned, and one
        // that is not plain bytes (an object with a constructor) is named as a byte.
        // (One in another module's DLL is reached through the address the loader fills in.)
        putf(out, "@\"%.*s\" = external %s global ", S(used.name), is_imported(s, used.decl) ? "dllimport" : "dso_local");
        u64 type_at = arena_pos(out);
        u32 align = 1;
        if (!put_object_type(s, out, decl_type(s, used.decl, used.inst), &align)) {
            arena_reset_to(out, type_at);
            put(out, str_lit("i8"));
            align = 1;
        }
        putf(out, ", align %u\n\n", align);
    }
    if (m->debug) debug_finish(m, start);
    emit_linker_options(s, out, scratch);
    temp_end(temp);
    return Str{reinterpret_cast<const char*>(out->base) + start, arena_pos(out) - start};
}

}  // namespace uc
