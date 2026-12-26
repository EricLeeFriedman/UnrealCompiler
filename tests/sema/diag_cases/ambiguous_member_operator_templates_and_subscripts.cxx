// Operators of a class template's instance that are templates and take the operands alike, and "[]" of what gives nothing for it.
struct A {};
template <class T> struct W {
    template <class U> bool operator==(U) const;
    template <class U> bool operator==(U&&) const;
    template <class U> int operator<=>(U) const;
    template <class U> int operator<=>(U&&) const;
    template <class U> bool operator&&(U) const;
    template <class U> bool operator&&(T) const;
    template <class U> bool operator+(const U*) const;
    template <class U> bool operator+(U) const;
};
bool f(const W<int>& w, A& a) { return w == a; } // error
bool g(const W<int>& w, A& a) { return w != a; } // error
bool h(const W<int>& w, A& a) { return w < a; } // error
bool i(const W<int>& w, A& a) { return w && a; }
bool j(const W<int>& w, const A* a) { return w + a; }

struct Pointer { operator int*() &; };
struct Number { operator int() const; };
struct Array { int operator[](int) const; };
void subscripts(const Pointer& fixed, Pointer& p, Number n, Array a, A& none, int* q) {
    fixed[1]; // error
    none[1]; // error
    none[q]; // error
    p[1];
    n[q];
    q[n];
    a[1];
}
template <class T> auto has(int) -> decltype(T()[0], true);
template <class T> char* has(...);
bool* one = &*new bool(has<Array>(0));
char* none = has<A>(0);
