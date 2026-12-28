// Lambdas in every kind of scope, for the names cl.exe gives them. `call` shows the class's name in an instance's;
// `Tag` shows a type's by a function's parameter.
template <class F> __declspec(noinline) int call(F f) { return f(); }
template <class F> __declspec(noinline) int callg(F f) { return f(1) + f(2.0); }

// Namespace-scope variable initializers.
int v1 = call([] { return 1; });
int v2 = call([] { return 2; }) + call([] { return 3; });
namespace NS { int v3 = call([] { return 4; }); }
struct SV { static inline int sv = call([] { return 5; }); int m = call([] { return 6; }); };
template <class T> int vt = call([] { return (int)sizeof(T); });
int usevt() { return vt<int>; }

// Default arguments.
int d1(int a = call([] { return 7; })) { return a; }
struct DM { int m(int a = call([] { return 8; })) { return a; } };
int usedm() { return d1() + DM().m(); }

// Member functions, plain and template.
struct M {
    int a() { return call([] { return 9; }); }
    int b() const { return call([] { return 10; }) + call([] { return 11; }); }
    static int c() { return call([] { return 12; }); }
    template <class T> int t() { return call([] { return (int)sizeof(T); }); }
    int inl() { return call([this] { return 13; }); }
};
int usem() { return M().a() + M().b() + M::c() + M().t<int>() + M().inl(); }

// Nested blocks and two lambdas in different scopes of one function.
int n1(bool b) {
    int r = call([] { return 14; });
    if (b) { r += call([] { return 15; }); }
    for (int i = 0; i < 2; ++i) { r += call([] { return 16; }); { r += call([] { return 17; }); } }
    return r;
}
int n2() { return call([] { return 18; }); }

// Lambda inside lambda, and statics.
int l1() { return call([] { return call([] { return call([] { return 19; }); }); }); }
int l2() { return call([] { static int s; return call([] { static int t; return ++s + ++t; }); }); }
int l3() { auto o = [] { return call([] { return 20; }); }; return call(o) + call(o); }

// Generic lambdas.
int g1() { return callg([](auto x) { return (int)x; }); }
template <class T> int g2() { return callg([](auto x) { return (int)x + (int)sizeof(T); }); }
int g3() { return callg([](auto x) { static int s; return (int)x + ++s; }); }
int useg() { return g1() + g2<int>() + g3(); }

// Captures, mutable, and a lambda in a lambda's capture initializer.
int c1(int k) { int y = k; return call([y] { return y; }) + call([=]() mutable { return ++y; }); }
int c2() { return call([z = call([] { return 21; })] { return z; }); }

// Members of a class defined in a function, and a local class's member with a lambda.
int loc() { struct L { int f() { return call([] { return 22; }); } }; return L().f(); }

// In a template function and a class template member.
template <class T> struct CT { int f() { return call([] { return (int)sizeof(T); }); } static int g() { return call([] { static int q; return ++q; }); } };
template <class T> int ft() { return call([] { return call([] { return (int)sizeof(T); }); }); }
int uset() { return CT<int>().f() + CT<char>::g() + ft<short>(); }

// A lambda converted to a function pointer.
int fp() { int (*p)() = [] { return 23; }; return p(); }
int use() { return v1 + v2 + NS::v3 + SV::sv + SV().m + usevt() + usedm() + usem() + n1(true) + n2() + l1() + l2() + l3() + useg() + c1(1) + c2() + loc() + uset() + fp(); }
