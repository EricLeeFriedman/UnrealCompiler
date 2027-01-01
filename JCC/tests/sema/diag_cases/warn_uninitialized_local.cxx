// flags: -Werror -Wuninitialized
// A local with no value that the first statement to name it only reads (clang 20 says each of these).
struct Ar { Ar& operator<<(int&); };
struct In { In& operator>>(int&); };
struct S { int m; };
void by_ref(int&); void by_value(int); void by_const(const int&); void by_ptr(int*); void many(const char*, ...);
enum E { A, B };
int f1() { int x; return x; } // error
int f2() { int x; return x + 1; } // error
void f3() { int x; by_value(x); } // error
void f4() { int x; int y = x; by_value(y); } // error
void f5() { int x; x += 1; } // error
void f6() { int x; x++; } // error
void f7() { int* p; *p = 1; } // error
void f8() { int* p; p[0] = 1; } // error
void f9() { S* s; s->m = 1; } // error
void f10() { E e; if (e == A) {} } // error
void f11() { float v; by_value((int)v); } // error
void f12() { int x; many("%d", x); } // error
void f13() { void (*fp)(); fp(); } // error
void f14(bool b) { int x; if (b) by_value(x); } // error
void g1(Ar& a) { int x; a << x; by_value(x); }
void g2(In& a) { int x; a >> x; by_value(x); }
void g3() { int x; by_ref(x); by_value(x); }
void g4() { int x; by_const(x); }
void g5() { int x; by_ptr(&x); by_value(x); }
void g6() { int x; (void)x; }
void g7() { int x; x = 1; by_value(x); }
void g8() { int x; int& r = x; r = 1; by_value(x); }
void g9() { int x; (void)sizeof(x); x = 1; }
void g10() { int x; auto l = [&] { x = 1; }; l(); by_value(x); }
void g11(bool b) { int x; if (b) x = 1; else x = 2; by_value(x); }
void g12() { int x; for (;;) { by_value(x); break; } } // error
void g14() { int x; x = x + 1; } // error
void g15() { int a, b; a = 1, b = 2; by_value(a + b); }
void g16(bool c) { int x; c ? x = 1 : x = 2; by_value(x); }
void g17(int k) { int x; switch (k) { case 0: x = 1; break; default: x = 2; } by_value(x); }
void g18() { static int x; by_value(x); }
void g19() { int x; goto done; x = 1; done: by_value(x); }
void g21() { int x; auto& y = x; y = 2; by_value(x); }
void g22() { int x; decltype(x) y = 1; x = y; }
void g23() { char buf[4]; char* p; p = buf; *p = 0; }
template<class T> void t1() { T x; by_value((int)x); }
template<class T> void t2() { int x; by_value(x); }
void use() { t1<int>(); t2<int>(); }
struct Table { int operator[](int&) const; };
int g24(Table table) { int x; table[x]; return x; }
int f15() { int x; int a[2] = {}; return a[x]; } // error

// A function template's name before its arguments is not read by itself: the overload that it would then be has a body no call asks for.
namespace casts {
struct Linker { int kind(); };
struct Made {};
struct Given {};
template <class T> T* Cast(Linker* from) { return from && T::id() == from->kind() ? (T*)from : nullptr; }
template <class T, class F> T* Cast(F* from) { return (T*)from; }
int asked(Given* given) { int n; n = Cast<Made>(given) != nullptr; return n; }
}
