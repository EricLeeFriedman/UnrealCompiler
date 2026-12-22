// The backend's interpreter: runs a module of the backend's IR (ir.h) as it is, with no code made.
//
// It is the reference for what our IR means. A program is run from its modules by ucc-objrun
// (tests/objrun), beside objects LLVM made and against the same stand-in C runtime, so the
// interpreter's run of a module can be compared with LLVM's object of the same module, and a module
// can be run before and after one of our own passes.
//
// How a program sees it:
//   - Memory is the machine's: a pointer in the program is a real address. Variables are placed in
//     the loader's image, stack slots (alloca) in a stack of the interpreter's that grows downward.
//   - Every function of a module has a small piece of machine code, its thunk, whose address is the
//     function's address. Code that is not interpreted (the runtime's qsort, an object LLVM made)
//     calls an interpreted function through its thunk, with the Windows x64 calling convention; the
//     interpreter calls anything that is not a thunk the same way. So function pointers work in both
//     directions and the two kinds of code mix in one program.
//   - A call from interpreted code to interpreted code does not go through machine code.
//
// What it does not do: C++ exceptions and SEH (nothing unwinds in ucc-objrun either), threads,
// inline assembly with text, x86_fp80 and half arithmetic.
//
// Runs on Linux x86-64 only, where ucc-objrun does.
#pragma once

#include "backend/ir.h"

#if defined(__linux__) && defined(__x86_64__)
#define UC_INTERP_SUPPORTED 1
#else
#define UC_INTERP_SUPPORTED 0
#endif

namespace uc::be {

// Bytes of a function's thunk. Thunk i of a program is at Interp::thunk_base + i * INTERP_THUNK_SIZE.
constexpr u32 INTERP_THUNK_SIZE = 96;

// What the interpreter keeps about a type, worked out the first time the type is met.
struct InterpType {
    u8 ready;
    u8 cls;      // a ValueClass (interp.cpp)
    u8 kind;     // the TypeKind
    u8 pad;
    u32 bits;    // an integer's bits; 32 or 64 for float, double and pointers
    u32 elem;    // a vector's element type
    u32 count;   // a vector's element count
    u64 size;    // bytes in memory, padding included
    u32 store;   // bytes a store writes
    u32 cell;    // bytes its value takes in a frame
};
static_assert(sizeof(InterpType) == 32);
UC_ASSERT_PLAIN_DATA(InterpType);

// One module of the program. The loader makes the arrays (interp_module_init) and fills
// symbol_address for what the module defines; the rest is filled as the program runs.
struct InterpModule {
    Module* m;
    const char* path;
    u64* symbol_address;  // by symbol: where it is; 0: not asked for yet (Interp::resolve finds it)
    u16* callee_kind;     // by symbol: 0 for a function that is called, else which intrinsic it is
    u32* value_offset;    // by instruction: where its value is in its function's frame
    u32* frame_size;      // by function: bytes of frame, plus one (0: not worked out yet)
    u32* sret_param;      // by function: the parameter (plus one) that is the address of the result
    u8** const_bytes;     // by constant: its bytes, for a constant that is not a scalar
    const Inst** insts;   // by function: its instructions as they are run, when not the module's own (0)
    InterpType* types;    // by type
    u32 type_capacity;
    u32 first_thunk;      // function f of the module has thunk first_thunk + f - 1
    u32 index;            // in Interp::modules
};
UC_ASSERT_PLAIN_DATA(InterpModule);

struct InterpThunk {
    u32 module;
    u32 function;
};
UC_ASSERT_PLAIN_DATA(InterpThunk);

// A setjmp that an interpreted function made: where a longjmp to it continues.
struct InterpJump {
    u64 buffer;      // the program's jmp_buf
    u64 activation;  // which activation of which function made it
    void* host;      // that activation's own jump buffer
    u64 stack;       // the interpreter's stack then
    u64 slots;       // and the program's stack slots
    u32 ip;
    u32 block;
    u32 prev;
    u32 pad;
};
UC_ASSERT_PLAIN_DATA(InterpJump);

struct Interp {
    InterpModule* modules;
    u32 module_count;
    u32 thunk_count;
    InterpThunk* thunks;
    u64 thunk_base;
    Arena stack;   // frames and what a call passes
    Arena memory;  // the tables above, and constants' bytes
    // The program's stack slots (alloca). They are given out downward, as a machine's stack is: a
    // program may compare the addresses of two of them (GCC's pr36321.c does).
    u64 slot_top;        // the lowest slot in use: the next one ends here
    u64 slot_committed;  // memory is there from here up
    u64 slot_low;        // and reserved from here
    // The address of a symbol the module does not define. Does not return when there is none.
    u64 (*resolve)(InterpModule* im, u32 symbol);
    u64 gs_base;   // what gs points at: `ptr addrspace(256)` is relative to it
    u8* zeros;     // a zero value of any type met so far
    u64 zeros_size;
    InterpJump* jumps;
    u32 jump_count;
    u32 jump_capacity;
    u64 next_activation;
    InterpJump* jump_target;  // a longjmp in flight
    u64 jump_value;
    u32 running_module;    // the function being interpreted: its module, plus one (0: none), for a fault's message
    u32 running_function;
    u8* code;      // a page for one instruction of the machine's (the llvm.x86.* intrinsics)
};
UC_ASSERT_PLAIN_DATA(Interp);

// The one interpreter of the process.
Interp* interp();

#if UC_INTERP_SUPPORTED
// Reserves the interpreter's memory. `module_count` modules and `thunk_count` functions will follow.
bool interp_init(u32 module_count, u32 thunk_count);
// Makes module `index` of the program from a module that was read and verified.
InterpModule* interp_module_init(u32 index, Module* m, const char* path, u32 first_thunk);
// Writes thunk `thunk` at its place (Interp::thunk_base must be set, and the memory executable).
void interp_write_thunk(u32 thunk);
// The value of an address constant, and of the constant an alias stands for.
u64 interp_addr_value(InterpModule* im, const ConstAddr& addr);
u64 interp_const_address(InterpModule* im, u32 constant);
#endif

}  // namespace uc::be
