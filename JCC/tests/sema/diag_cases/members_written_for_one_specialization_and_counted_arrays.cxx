// Valid: a member that only a partial specialization declares, written for one instance, and arrays whose bound their initializer gives.
template <class T> struct S { S(int) {} };
template <class T> struct S<T*> { S(int); int z = 0; template <class U> struct K { int k(); }; };
template <> S<char*>::S(int) : z(5) {}
template <class T> struct A {};
template <class T> struct A<T*> { template <class U> struct K { int k(); }; };
template <> template <class U> struct A<char*>::K { int k(); };
char empty_items[] = {};
static_assert(sizeof(empty_items) == 0);
int run() {
    auto f = [](auto... a) { int x[] = {0, a...}; return (int)sizeof(x); };
    auto g = [](auto... a) { const char* t[] = {a...}; return (int)sizeof t; };
    return f(1, 2, 3) + g("a", "b");
}
extern int unbounded[];
int bad = sizeof(unbounded);  // error
