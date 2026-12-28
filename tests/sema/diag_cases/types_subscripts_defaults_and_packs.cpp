struct A { static int count; int m; int operator[](int); };
enum Color { Red };
void valid() {
    A a;
    a.m = 1;
    (&a)->m = 2;
    A::count = 3;
    int list[3] = {};
    int* p = list;
    int x = list[0] + p[1] + a[2] + Color::Red;
    auto f = [](int v = 1) { return v; };
    int (*pointer)(int) = [](int v) { return v; };
}
typedef void (*Callback)(int);
template <class... T> void packs(T... values);
void (*q)(int = 1); // error
typedef void U(int = 1); // error
void k(int (*g)(int x = 5)); // error
void f0() { A.m = 1; } // error
int f1() { return A->count; } // error
int f2() { return A.count; } // error
void f3() { int a[3]; a[] = 1; } // error
int f4(int* p) { return p[]; } // error
void f5() { int ...y = 17; } // error
struct S { int ...m; }; // error
// (A lambda's own parameters take defaults, wherever it is written.)
int fine1([](int x = 2) { return x; }());
int fine2{[](int x = 2) { return x; }()};
int fine3([]<class T>(T x, int (*p)(int) = nullptr) { return x; }(1));
