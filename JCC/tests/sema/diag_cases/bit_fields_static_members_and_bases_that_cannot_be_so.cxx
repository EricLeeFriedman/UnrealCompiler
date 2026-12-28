struct A {
    int a : 3;
    int b : 33; // error
    int c : -1; // error
    int d : 0; // error
    int : 0;
    double e : 3; // error
    int* f : 3; // error
    bool g : 1;
    static int h = 1; // error
    static const int i = 1;
    static inline int j = 1;
    static constexpr int k = 2;
    static constexpr int l; // error
};
struct F final {};
union U { int a; };
struct Base {};
struct Other {};
struct G : F {}; // error
struct H : U {}; // error
struct I : Base, Base {}; // error
union J : Base { int a; }; // error
struct K : Base, Other {};
template <class T> struct V {};
struct L : V<int>, V<char> {};
struct M : V<int>, V<int> {}; // error

struct Declared;
struct X : Declared {}; // error
struct Y : Y { virtual int f(); }; // error
struct Declared {};
struct Z : Declared {};
int run() { return 0; }
