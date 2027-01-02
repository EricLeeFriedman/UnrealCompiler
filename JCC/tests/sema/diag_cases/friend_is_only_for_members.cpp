friend int y; // error
struct S { friend class Q; template <class T> friend void g(T); friend void h() {} };
template <class T> struct U { friend struct W; template <class V> struct X { friend V; }; };
void f() { struct L { friend int k(); }; } // error
