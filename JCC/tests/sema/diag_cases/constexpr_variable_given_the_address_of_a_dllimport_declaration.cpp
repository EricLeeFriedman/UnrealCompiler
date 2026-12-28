// The address of what a DLL exports is known only at load time: it is no constant.
extern int __attribute__((dllimport)) imported_var;
extern __attribute__((dllimport)) void imported_fun();
__declspec(dllimport) int imported_int;
struct Foo {
    void __declspec(dllimport) imported_method();
    void plain_method();
};
int local;
void local_fun();

constexpr int* fine1 = &local;
constexpr void (*fine2)() = &local_fun;
constexpr void (Foo::*fine3)() = &Foo::plain_method;
int* const fine4 = &imported_var;
void (*const fine5)() = &imported_fun;

constexpr int* bad1 = &imported_var;                   // error
constexpr void (*bad2)() = &imported_fun;              // error
constexpr int* bad3(&imported_int);                    // error
constexpr void (Foo::*bad4)() = &Foo::imported_method; // error
