// flags: -Werror
// Alignments above what a Windows object file can ask for, and attribute arguments clang refuses.
struct alignas(16384) A { int x; };  // error
struct __declspec(align(8192)) B { int x; };
struct __declspec(align(16384)) C { int x; };  // error
