// A member that the object's class has none of is an error in a template's instance, where the class is known whole.
struct A { int x; int f() { return x; } };
template <class T> int calls_missing(T t) { return t.missing() + 1; }  // error
template <class T> int reads_missing(T t) { int k = t.nothing; return k; }  // error
template <class T> struct Holder {
    T v;
    int get() { return v.absent + 1; }  // error
    int unused() { return v.absent + 1; }
};
template <class T> void calls_qualified() { T::missing(); }  // error
template <class T> struct Qualified { void f() { T::absent(); } };  // error
int use() {
    calls_qualified<A>();
    Qualified<A>().f();
    Holder<A> h = {};
    return calls_missing(A()) + reads_missing(A()) + h.get();
}

// Where nothing is instantiated, or the member is only asked about, it is no error.
template <class T> auto probe(T t) -> decltype(t.missing()) { return t.missing(); }
template <class T> int probe(...) { return 0; }
template <class T> int has(T t) { if constexpr (requires { t.missing(); }) return t.missing(); else return t.x; }
template <class T> int discarded(T t) {
    if constexpr (sizeof(T) > 100) return t.missing() + 1;
    else return t.x;
}
template <class T> int qualified_probe() { if constexpr (requires { T::missing(); }) return 1; else return 0; }
template <class T> auto qualified_sfinae(int) -> decltype(T::missing()) { return T::missing(); }
template <class T> int qualified_sfinae(...) { return 0; }
int use2() { return probe<A>(A()) + has(A()) + discarded(A()) + qualified_probe<A>() + qualified_sfinae<A>(1); }

// A class that is only declared for these arguments has no members to look in: not this error.
template <class T> struct OnlyDeclared;
template <> struct OnlyDeclared<int> { int x; };
template <class T> int on_declared(OnlyDeclared<T>& o) { return o.space; }
int use3(OnlyDeclared<char>& c) { return on_declared<char>(c); }
