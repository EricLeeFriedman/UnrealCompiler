// A static member of a class template that is not const, an address of a literal, and a name used in its own declarator.
template <class T> struct Y { static int c; };
template <class T> struct Z {
    static bool v = false;   // error
    static T t = 0;          // error
    static auto q = 1;       // error
    static int* p = 0;       // error
    static const int a = 1;
    static int const b = 2;
    static constexpr bool d = true;
    static inline int e = 3;
    static int f;
};
template <class T> struct W {
    using C = const int;
    static C c = 0;
};
template <int N> struct D {};
struct H { D<grid> grid; };  // error
template <int N> struct V { double values[N ? sizeof(values) : 1]; };  // error
void h() {
    D<sizeof(dd)> dd;        // error
    int n = sizeof(n);
    int m[3];
    int k[sizeof(m)];
    (void)n;
    (void)k;
}
template <class T> void g() {
    T* p = &true;            // error
    (void)p;
}
