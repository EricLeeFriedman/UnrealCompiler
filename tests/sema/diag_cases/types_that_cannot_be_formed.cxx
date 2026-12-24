int a[2][]; // error
extern int b[][2];
int c[]; // error
extern int d[];
int e[] = {1};
void f[2]; // error
int& g[2]; // error
int&* h; // error
int i()[2]; // error
int j()(); // error
int (&k())[2];
int (*l())();
typedef int Two[2];
Two m(); // error
Two& n();
typedef int& Ref;
typedef Ref* Pointer; // error
Pointer o;
void p; // error
int q(void, int); // error
int r(int, void); // error
int s(void, ...); // error
int t(const void); // error
typedef void Nothing;
int u(Nothing);
int v(void);
struct A {
    void a; // error
    A b; // error
    A c[2]; // error
    static A d;
    A* e;
    int f[]; // error
    int g;
    int h()[2]; // error
    int i[];
};
template <class T> struct B {
    T* a;
    T& b;
    T c[];
};
B<int>* w;
int x(int = 1, int); // error
int y(int, int = 1);
int y(int = 1, int);
template <class... T> int z(int = 1, T...);
namespace N {
char main();
}
int main(int, char**, char**);
int run() { return 0; }
struct Values { static constexpr int all[] = {1, 2}; static const int some[]; };
const int Values::all[];
const int Values::some[] = {3};

// A member or a function with the "&" written out, no typedef named.
struct WrittenOut {
    int& *pointer;       // error
    int&& *moved;        // error
    int*& fine;
    int** also_fine;
    int& *returned();    // error
    static int& *of_class(int);  // error
};
int& *in_namespace(int);  // error
int*& fine_too(int*&, int&&);
