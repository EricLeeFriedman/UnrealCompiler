struct F {
    [[noreturn]] friend void fr1(); // error
    friend [[noreturn]] void fr2(); // error
    friend __declspec(noinline) void fr3();
    [[noreturn]] friend void defined() { for (;;) {} }
    [[maybe_unused]] static int a;
    static [[maybe_unused]] int b; // error
};
static [[noreturn]] void st(int); // error
extern [[deprecated]] int y; // error
inline [[nodiscard]] int f(); // error
const [[deprecated]] int c = 1; // error
[[maybe_unused]] static int ok1;
extern int ok2 [[maybe_unused]];
int static ok3 [[maybe_unused]];
static __declspec(noinline) void ok4();

void t1();
void t2();
void g() {
    [[noreturn]] void t1(); // error
    void t2();
    [[noreturn]] void t3();
    void t4();
}
[[noreturn]] void h();
void i() { void h(); [[noreturn]] void h(); }
namespace N {
void t();
void g() { [[noreturn]] void t(); } // error
}

#undef defined // error
#if 0
#ifdef A
#else
#else // error
#endif
#endif
