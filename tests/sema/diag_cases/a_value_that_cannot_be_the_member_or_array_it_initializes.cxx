struct S { int a; void f() {} void g() {} };
struct X { float a; };
void arrays(int* p, int (&source)[2]) {
    char s[3] = 1;               // error
    int t[2] = p;                // error
    int u[2] = source;           // error
    double d[1] = 1.5;           // error
}
void members(int S::*pm, float X::*fm) {
    pm = fm;                     // error
    int X::*a = 1;               // error
    float X::*b = pm;            // error
}
void braces(int* p, double* d) {
    int b{p};                    // error
    int* q{d};                   // error
    int* r = {d};                // error
    r = {d};                     // error
    new int*(5);                 // error
    new int(p);                  // error
    new int*{d};                 // error
}
double* returned(int* p) { return {p}; }   // error
struct Bad {
    int* p;
    int S::*m;
    Bad() : p(1),                // error
            m(2) {}              // error
    Bad(double* d) : p(d) {}     // error
};

// Valid.
#define TEXT "ab"
char global[] = TEXT;
void valid(int* p, int S::*pm) {
    char s[3] = "ab";
    char w[] = ("ab");
    int t[2] = {1, 2};
    char v[3] = TEXT;
    int S::*a = &S::a;
    int S::*b = 0;
    int S::*c = nullptr;
    int S::*e = pm;
    void (S::*f)() = &S::f;
    a = &S::a;
    auto copy = p;
}
struct Good {
    int* p;
    bool b;
    long n;
    int S::*m;
    int* q;
    Good(int* v) : p(v), b(v), n(1), m(&S::a), q(0) {}
    Good(char) : p(), b(false), n('a'), m(), q(nullptr) {}
};
template <class T> struct Held {
    T value;
    int* p;
    Held(T v) : value(v), p(v) {}
    template <class U> Held(U u, int) : value(u), p(u) {}
};
template <class... Ts> struct Packed { int n; Packed(Ts... ts) : n(ts...) {} };

struct Agg { int a; int b; };
enum class Small : char {};
int* made(int* p) { return {p}; }
int* none() { return {}; }
void braced(int* p, char c) {
    int a{c};
    int b = {'x'};
    int* q{p};
    int* r = {0};
    int* z{nullptr};
    bool t{false};
    Small e{1};
    Agg g{1, 2};
    q = {p};
    q = {};
    a = {c};
    new int(c);
    new int*{p};
    new int*();
    new int{};
    new Agg{1, 2};
    new Agg(g);
    new int[2]{1, 2};
    new auto(p);
}
template <class T> void deep(T v) { int* p{v}; new int(v); p = {v}; }
