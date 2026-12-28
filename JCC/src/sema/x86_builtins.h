#pragma once

#include "base/core.h"

namespace uc {

// The x86 builtins ("__builtin_ia32_addsubpd") that are one call of an LLVM intrinsic, which the
// intrinsic headers (<immintrin.h> and the rest) are written with. Semantic analysis takes what a
// call gives from here, and the generator the intrinsic and the types of its operands.

enum class X86Type : u8 {
    Void, I8, I16, I32, I64, F32, F64, Ptr,
    B16, B32, W8, W16, D4, D8, Q2, Q4, F4, F8, P2, P4,  // vectors: bytes, words, dwords, qwords, floats, doubles
    B64, W32, D16, Q8,  // of 64 bytes, which only a function that says it is for AVX-512 has
    Count,
};

// The instruction sets a function needs for one, beyond what every function has: bits of the
// generator's Emit::features, in the order of their names there.
enum : u16 {
    kX86Sha = 1 << 0,
    kX86Aes = 1 << 1,
    kX86Pclmul = 1 << 2,
    kX86F16c = 1 << 3,
    kX86Avx = 1 << 4,
    kX86Avx2 = 1 << 5,
    kX86Fma = 1 << 6,
    kX86Bmi = 1 << 7,
    kX86Bmi2 = 1 << 8,
    kX86Lzcnt = 1 << 9,
    kX86Xsave = 1 << 10,
    kX86Rdrnd = 1 << 11,
    kX86Rdseed = 1 << 12,
    kX86Vaes = 1 << 13,
};

// How one is written: most are the call alone.
enum : u8 {
    kX86Call,
    kX86Zero,   // no instruction: any value ("undef128"), written as zeros as clang writes it
    kX86Step,   // "rdrand16_step(p)": the number is stored through p, and the flag given back
    kX86Store,  // a plain store of the second operand through the first (the hint that it goes around the cache is left out)
    kX86Split,  // the last operand, 64 bits, is passed as its high and low halves
    // Of AVX-512, with a mask that has a bit for each lane:
    kX86Compare,          // two vectors by the predicate that the third operand is, then the mask: a mask
    kX86CompareUnsigned,
    kX86Select,           // the mask, then what a lane whose bit is set has, and another
    kX86LoadMasked,       // from the pointer, or for a lane whose bit is not set from the second operand
    kX86RotateLeft,       // each lane by the other operand's
    kX86RotateRight,
    kX86StoreMasked,  // through the pointer, only the lanes whose bit is set
    kX86Compress,     // the lanes whose bit is set, one after the other from the first, then the second operand's
    kX86ExtractMasked,  // the part of the first operand that the second numbers, or for a lane whose bit is not set the third operand's
    // Of two masks, without a vector:
    kX86NoneSet,  // whether no bit of either is set
    kX86AllSet,   // whether each bit is set in one of them
};

struct X86Builtin {
    const char* name;       // after "__builtin_ia32_"
    const char* intrinsic;  // after "llvm."
    X86Type args[5];
    X86Type result;
    bool result_unsigned;   // an integer result that C++ sees as unsigned
    u8 arg_count;
    u8 immediates;          // bit i: argument i is a constant in the instruction
    u16 features;           // kX86*
    u8 how;                 // kX86Call, ...
};
UC_ASSERT_PLAIN_DATA(X86Builtin);

// The row for "__builtin_ia32_" + `name`, or null.
const X86Builtin* x86_builtin(Str name);

}  // namespace uc
