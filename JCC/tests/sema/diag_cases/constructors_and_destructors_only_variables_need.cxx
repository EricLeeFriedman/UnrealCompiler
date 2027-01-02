// A constructor or destructor that only a static member, a variable template or a member's own initializer uses is read.
template <class T> struct R {
    T* p;
    R(int v) : p(v) {}   // error
};
template <class T> struct D {
    ~D() { T x = 1; }    // error
    D() {}
};
struct H {
    static R<int> a;
    static D<char*> d;
};
R<int> H::a(1);
D<char*> H::d;
template <class T> R<T> v(1);
auto x = &v<long>;
template <class T> D<T> w;
auto* y = &w<short*>;
template <class T> struct G {
    static R<T> s;
};
template <class T> R<T> G<T>::s(1);
auto* z = &G<unsigned>::s;
struct M { R<char> m{1}; };
M m;
template <class T> struct Q {
    static const int* p = 0;   // error
    static int* const q = 0;
};
template <class T> extern R<T> elsewhere;
auto* e = &elsewhere<unsigned char>;
