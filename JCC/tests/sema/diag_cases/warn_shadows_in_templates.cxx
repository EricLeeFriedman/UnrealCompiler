// flags: -Werror -Wshadow
// -Wshadow in templates, which clang says with nothing instantiated.
template <class N, bool E> class A;
template <class N> class A<N, false> { N* P; void set(N* P) { this->P = P; } }; // error
template <class T> class B { T* Q; void set(T* Q) { this->Q = Q; } }; // error
template <class T> struct D { T* S; void f() { for (int S = 0; S;) {} } }; // error
struct G { int v; template <class C> G(const C& v) {} template <class C> void h(C&& v) {} }; // error
template <class T> void k(T) { if (int X = 0) {} else if (int X = 1) {} } // error
template <class T> struct F { F(T t); template <class U> void add(U&& Targets); int Targets; };
template <class T> void only(T a) { T b = a; (void)b; }
