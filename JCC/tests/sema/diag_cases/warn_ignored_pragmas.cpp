// flags: -Werror -Wignored-pragmas
#pragma pack(pop)  // error
#pragma pack 10  // error
#pragma pack(hello)  // error
#pragma pack(push, 1, 2)  // error
#pragma pack(3)  // error
#pragma pack(1) x  // error
#pragma pack(pop, foo)
#pragma pack(push, foo  // error
#pragma vtordisp(pop)  // error
#pragma pack(show)
#pragma warning(pop)
#pragma pack(push,"x")  // error
struct S { int a; };
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wignored-pragmas"
#pragma pack(pop)
#pragma clang diagnostic pop
#pragma pack(pop)  // error
