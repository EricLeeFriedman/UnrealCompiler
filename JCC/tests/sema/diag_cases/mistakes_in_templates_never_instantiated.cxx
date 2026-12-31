// What is wrong in a template whatever its arguments are.
struct A { A() {} };
template <class T> void values() { const int y; } // error
template <class T> void references() { int& r; } // error
template <class T> void of_parameter() { T&& r; } // error
template <class T> void deduced() { auto y; } // error
template <class T> struct Holder { void f() { const int y; } }; // error
template <class T> void cases() { switch (1) { case 1: case 1: ; } } // error
template <class T> void uncaptured() { int y = 0; auto l = [] { return y; }; } // error
template <class T> void uncaptured_assigned() { int y = 0; auto l = [] { y = 1; }; } // error
template <class T> void no_object() { this->m = 1; } // error
template <class T> void gives_a_value() { return "x"; } // error
template <class T> void valid() {
    const T y; const A a; const T* p; extern int& e; extern const int k;
    int b[2] = {}; for (auto& v : b) {} int& r = b[0]; auto&& q = 1;
    switch (1) { case sizeof(T): case 4: ; }
    switch (1) { case sizeof(T) + 1: case sizeof(int): ; }
    int z = 0; static int s; const int c = 3;
    auto l = [z] { return z + s + c + (int)sizeof(z); };
    auto m = [&] { return z; };
    auto n = [w = z] { return w; };
    auto o = [] { int z = 1; return z; };
}
template <int N, int M> void two(int x) { switch (x) { case N: case M: ; } }
template <class T> struct C {
    int m;
    void f() { this->m = 1; auto l = [this] { this->m = 2; }; auto k = [=] { return this->m; }; }
    static const int a = sizeof(T); static const int b = 1;
    void g(int x) { switch (x) { case a: case b: ; } }
};
void nothing();
template <class T> void gives_nothing() { return T(); }
template <class T> void gives_void() { return nothing(); }
