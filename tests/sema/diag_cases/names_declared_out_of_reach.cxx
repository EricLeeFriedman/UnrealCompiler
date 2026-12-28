// A name that the file declares, but not where it is looked for, in templates and lambdas that nothing uses too.
namespace N { int inner; int fun(); struct Holder { int mem; }; enum class K { Kind }; }
struct Has { int mem2; int mem3; enum { Late }; };
template <class T> struct Dep : T { int f() { return mem2; } };           // (the base may have it)
template <class T> struct A {
    int f() { return inner; }                                             // error
    int g() const { return fun(); }
    bool h(N::K k) { return k == Kind; }                                  // error
    int member() { return after; }
    int after;
};
template <class T> int b(T t) { return t.x + mem2; }                      // error
template <class T> int c(T t) { return fun(t); }                          // (found by the argument's type)
template <class T> int d(T t) { return later + t; }                       // error
int later;
template <class T> int e(T t) { return later + t; }
auto g = [](auto x) { return x + mem3; };                                 // error
template <class T> struct G : N::Holder { int f() { return mem; } int k() { return mem3; } };  // error
template <class T> struct H { template <class U> int k(U u) { goto out; out: return Late; } };  // error
template <class T> unsigned k() requires (inner == 1);                    // error
template <class T, class U = decltype(mem3)> int l(T*);                   // error
template <class T> void p() {
    using namespace N;
    inner = 1;
    { int block; }
    block = 1;                                                            // error
}
template <class T> void q(T t) {
    for (int i = 0; i < 3; ++i) {}
    i = 2;                                                                // error
    void* to = &&out;
out:
    return;
}
struct C { int f() { return fun(); } };                                   // error
auto h = [] { return fun(); };                                            // error
namespace M {
struct S { enum { One = 1 }; struct T { enum { Two = 2 }; enum class E; }; };
enum class S::T::E { A = One, B = Two };
}
template <class T> concept Any = true;
template <template <class Q> requires Any<Q> class X> struct Takes {};
// (The compiler's own functions need no declaration, whatever scope declares them too.)
namespace other { extern "C" void* _ReturnAddress(void); }
void given(void* = _ReturnAddress()); inline void* back() { return _ReturnAddress(); }
