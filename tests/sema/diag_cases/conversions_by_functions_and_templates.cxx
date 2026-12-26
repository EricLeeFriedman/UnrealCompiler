// A number wanted of an object whose class has conversion functions and a conversion template, none of them the best.
struct A { operator double(); operator int() &; template<class T> operator T() const; };
void f(long); void g(int); void h(bool);
void z(A& a, const A& c) { f(a); g(a); h(a); f(c); long x = a; long y(a); f(static_cast<A&&>(a)); if (a) {} } // error
struct B { operator double() const; template<class T> operator T() const; };
void y(B& b) { f(b); double d = b; h(b); if (b) {} }
struct C { operator double() const; explicit operator int() const; template<class T> operator T*() const; };
void x(C& b) { f(b); double d = b; h(b); if (b) {} int* p = b; bool q(b); }
struct D { operator double(); operator int(); template<class T> operator T*() const; };
void w(D& b) { f(b); int* p = b; bool q(b); f(static_cast<long>(b)); b + 1; } // error
