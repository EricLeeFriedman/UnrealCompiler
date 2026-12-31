// A function of a local class that uses what only the function around it has, and delegation to no fitting constructor in made classes.
int global_value;
int by_reference(const int& r) {
    struct L { int g() { return r; } };  // error
    return 0;
}
int by_const_value(const int r) {
    struct L { int g() { return r; } };  // error
    return 0;
}
struct P { int v; };
int by_member(const P& p) {
    struct L { int g() { return p.v; } };  // error
    return 0;
}
int by_local_reference() {
    int x = 0;
    int& r = x;
    struct L { int g() { return r; } };  // error
    return 0;
}
int allowed(int r) {
    static int kept = 0;
    static int& to_kept = kept;
    int& to_global = global_value;
    const int constant = 1;
    struct L {
        int r;
        int g() { return r + kept + to_kept + to_global + constant; }
        int h(int r) { return r; }
        int i() { return sizeof(r); }
    };
    return L{r}.g();
}
template <class T> struct S { S(int); S() : S(1, 2) {} };  // error
template <class T> struct Good { Good(T, int = 0); Good() : Good(T()) {} };
template <class T> struct Never { Never(int); Never() : Never(1, 2) {} };
template <class T> struct Part;
template <class T> struct Part<T*> { Part(int); Part() : Part(1, 2) {} };  // error
template <> struct Part<int> { Part(int); Part() : Part(1, 2) {} };  // error
union U { int a; U(int) {} U() : U(1, 2) {} };  // error
void make() {
    S<int> s;
    Good<int> g;
    Part<int*> p;
}
