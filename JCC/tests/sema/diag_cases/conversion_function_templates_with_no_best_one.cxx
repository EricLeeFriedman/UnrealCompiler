// Of two conversion function templates the one that gives the more specialized type is chosen; where neither does, the conversion is ambiguous.
struct Alike {
    template <class S, class U = int>
    operator S() const;
    template <class S>
    operator S() const;
};
struct OrReference {
    template <class S>
    operator S() const;
    template <class S>
    operator S&&() const;
};
struct Base0 {
    template <class S>
    operator S() const;
};
struct Base1 {
    template <class S>
    operator S() const;
};
struct Both : Base0, Base1 {};
struct Pointers {
    template <class S>
    operator S() const;
    template <class S>
    operator S*() const;
};
struct Constrained {
    template <class S>
        requires(sizeof(S) > 1)
    operator S() const;
    template <class S>
    operator S() const;
};
struct Hides : Base0 {
    template <class S>
    operator S() const;
};
void take(long);
template <class T>
concept Taken = requires(T t) { take(t); };
static_assert(!Taken<Alike> && !Taken<OrReference> && !Taken<Both>);
static_assert(Taken<Pointers> && Taken<Constrained> && Taken<Hides>);

void calls() {
    long a = Alike();        // error
    take(Alike());           // error
    int* p = Alike();        // error
    long b = OrReference();  // error
    take(OrReference());     // error
    long c = Both();         // error
    take(Both());            // error
    long d = Pointers();
    int* q = Pointers();
    take(Constrained());
    long e = Constrained();
    take(Hides());
    long f = Hides();
}
