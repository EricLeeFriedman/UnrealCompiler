// Calls of functions that only the namespaces of the arguments have, no declaration of the name being in sight: wrong ones are errors as
// those of any call are, in a template's instance too. And two bases that are not derived from each other are as near.
namespace a {
struct A { int x; };
class P : A { };
struct X1 : A {};
struct X2 : A {};
struct R : X1, X2 {};
struct Q : X2 { int q; };
struct Far : X1, Q {};
struct Conv { operator int(); operator long(); };
int base(const A&);
int gone(A) = delete;
int amb(A, long);
int amb(A, char);
int none(A, int);
int two(const X1&);
int two(const X2&);
template <class T> int deleted(T) = delete;
int conv(Conv, double);
int fine(A, const int (&)[2]);
int fine(A, int (*)(int));
}
int one(int);
long one(long);
a::A x;
a::R r;
a::P p;
a::Far far_one;
a::Conv c;
int g;
void f1() { base(r); } // error
void f2() { gone(x); } // error
void f3() { amb(x, 1); } // error
void f4() { none(x); } // error
void f5() { none(x, &g); } // error
void f6() { two(r); } // error
void f7() { deleted(x); } // error
void f8() { base(p); } // error
void f9() { conv(c, c); } // error
void f10() { two(far_one); } // error
void f11() { fine(x, {1, 2, 3}); } // error
void f12() { fine(x, {1, 2}); fine(x, one); base(x); none(x, 'a'); amb(x, 1L); two(a::X1()); }
template <class T> void t1(T& v) { base(v); } // error
template <class T> void t2(T& v) { gone(v); } // error
template <class T> void t3(T& v) { amb(v, 1); } // error
template <class T> void t4(T& v) { none(v); } // error
template <class T> void t5(T& v) { deleted(v); } // error
template <class T> void t6(T& v) { two(v); } // error
template <class T> void t7(T& v) { fine(v, {1, 2}); fine(v, one); none(v, 'a'); amb(v, 1L); }
void all() {
    t1(r);
    t2(x);
    t3(x);
    t4(x);
    t5(x);
    t6(r);
    t7(x);
}

// (A name in no scope that begins with an underscore may be the compiler's own.)
unsigned long long counter(int which) { return __builtin_ia32_rdpmc(which); }

// (A deleted template that the program specializes for some arguments.)
template <class T> int only_some() = delete;
template <> int only_some<int>();
template <> int only_some<char>() { return 1; }
template <class T> int through() { return only_some<T>(); }
int some = only_some<int>() + only_some<char>() + through<int>();
int none = only_some<long>();  // error

// (An overloaded function given as an argument: the namespaces of the types of all it can be, [basic.lookup.argdep]/4.)
namespace sets { struct A {}; void k(A); void k(int); int taken(void (*)(int)); int taken(void (*)(char)); template <int I> int numbered(void (*)(int)); }
int from_set = taken(sets::k) + taken(&sets::k) + numbered<3>(sets::k);
int not_there = missing(sets::k);  // error
