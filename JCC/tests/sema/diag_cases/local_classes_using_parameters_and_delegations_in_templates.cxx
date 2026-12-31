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

// The same of a template that is declared before it is defined, and of its partial specialization.
template<class T> struct DeclaredFirst;
template<class T> DeclaredFirst<T> make_first(T*);
template<class T> struct DeclaredFirst {
    T x;
    DeclaredFirst(T a, T b) : x(a + b) {}
    explicit DeclaredFirst(T* from) : DeclaredFirst{make_first(from)} {}
    explicit DeclaredFirst(T** from) : DeclaredFirst(make_first(*from)) {}
    explicit DeclaredFirst(T*** from) : DeclaredFirst(1, 2, 3) {}  // error
};
template<class T> struct DeclaredFirst<T*>;
template<class T> struct DeclaredFirst<T*> {
    static DeclaredFirst make();
    DeclaredFirst(int, T*) {}
    explicit DeclaredFirst(T*) : DeclaredFirst{make()} {}
};
void declared_first(float* one, float** two, float*** three) {
    DeclaredFirst<float> a{one};
    DeclaredFirst<float> b{two};
    DeclaredFirst<float> c{three};
    DeclaredFirst<float*> d{one};
}

// A class that names itself by another name gives its members to the constructor called.
template<class T> struct NamedAgain;
template<class T> struct NamedAgain {
    struct Needs { Needs(int); };
    Needs needs;
    using Me = NamedAgain<T>;
    typedef NamedAgain Self;
    NamedAgain(int) : needs(1) {}
    NamedAgain() : Me(1) {}
    NamedAgain(char*) : Self(2) {}
};
void named_again() {
    NamedAgain<int> a;
    NamedAgain<int> b((char*)0);
}

// A template's own specialization, and a class in one.
template<class T> DeclaredFirst<T> make_whole(T);
template<> struct DeclaredFirst<int> {
    DeclaredFirst(int, int);
    static DeclaredFirst make();
    DeclaredFirst(char*) : DeclaredFirst{make()} {}
    DeclaredFirst(int*) : DeclaredFirst(make_whole(1)) {}
    struct Inner {
        Inner(int, int);
        static Inner make();
        Inner(char*) : Inner{make()} {}
    };
};

// A class made only to see whether a constructor takes the arguments of a deduction is not instantiated.
struct Allocates { using value_type = int; };
template<class A> struct AllocatorTraits { using value_type = typename A::value_type; using size_type = int; };
template<bool B, class T = int> struct EnableIf {};
template<class T> struct EnableIf<true, T> { using type = T; };
template<class T, class A = Allocates> struct Text {
    using size_type = typename AllocatorTraits<A>::size_type;
    template<class B = A, typename EnableIf<(sizeof(B) < 2), int>::type = 0> Text(const size_type, const T, const A&);
    template<class U> Text(const U&, const size_type, const size_type, const A& = A());
};
struct View {};
template<class T> Text(View, T, T) -> Text<T, Allocates>;
void deduced_text() { Text text(View(), 1, 2); }
