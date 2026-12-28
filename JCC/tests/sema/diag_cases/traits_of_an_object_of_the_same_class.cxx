// Whether a class is made from or assigned one of its own kind, where it declares templates or odd copies beside those it is given.
// (Asked in a function template: a plain static_assert about such classes is let pass where it is false.)
template <bool yes>
int is() {
    static_assert(yes);
    return 0;
}
struct Quiet {
    Quiet(const Quiet&) noexcept;
    Quiet(Quiet&&) = delete;
};
struct Loud {
    Loud();
    Loud(const Loud&);
    Loud& operator=(const Loud&);
    ~Loud();
};
struct FromNonConst {
    FromNonConst(FromNonConst&);
};

// A const rvalue is no object for "T&&", deleted or not.
struct DeletedMove {
    DeletedMove& operator=(DeletedMove&&) = delete;
    DeletedMove& operator=(const DeletedMove&) = default;
};
int a1_0 = is<!__is_assignable(DeletedMove&, DeletedMove)>();
int a1_1 = is<__is_assignable(DeletedMove&, const DeletedMove)>();

// The copy of a class that declares a move is deleted, also where it would take "T&".
struct MovedAlone {
    MovedAlone& operator=(MovedAlone&&) = default;
    FromNonConst f;
};
struct HoldsMovedAlone {
    MovedAlone m;
};
int a2_0 = is<!__is_constructible(MovedAlone, MovedAlone&)>();
int a2_1 = is<!__is_constructible(HoldsMovedAlone, HoldsMovedAlone&)>();

// An operator= that is odd says nothing about what the constructors throw.
struct OddAssign : Loud {
    OddAssign& operator=(OddAssign&);
};
int a3_0 = is<!__is_nothrow_constructible(OddAssign, OddAssign)>();
int a3_1 = is<__is_constructible(OddAssign, OddAssign)>();

// "template <class U> T& operator=(U&&)" takes an rvalue where no "T&&" is declared, but not where one is.
struct Taken {
    Taken& operator=(const Taken&) = default;
    template <class U>
    Taken& operator=(U&&);
    int f;
};
struct TakenQuietly {
    TakenQuietly& operator=(const TakenQuietly&) = default;
    template <class U>
    TakenQuietly& operator=(U&&) noexcept;
    int f;
};
struct NotTaken {
    NotTaken& operator=(const NotTaken&);
    template <class U>
    NotTaken& operator=(U&&);
    NotTaken& operator=(NotTaken&&) = default;
    int f;
};
struct ByConst : Loud {
    template <class U>
    ByConst& operator=(const U&);
};
int a4_0 = is<!__is_trivially_assignable(Taken&, Taken)>();
int a4_1 = is<!__is_nothrow_assignable(Taken&, Taken)>();
int a4_2 = is<__is_trivially_assignable(Taken&, const Taken&)>();
int a5_0 = is<!__is_trivially_assignable(TakenQuietly&, TakenQuietly)>();
int a5_1 = is<__is_nothrow_assignable(TakenQuietly&, TakenQuietly)>();
int a6_0 = is<__is_trivially_assignable(NotTaken&, NotTaken)>();
int a6_1 = is<__is_nothrow_assignable(NotTaken&, NotTaken)>();
int a7_0 = is<!__is_trivially_assignable(ByConst&, ByConst)>();
int a7_1 = is<!__is_nothrow_assignable(ByConst&, ByConst)>();
int a7_2 = is<__is_assignable(ByConst&, ByConst)>();

// (Nor where the class declares neither, and is given both; and one that has a copy alone is copied as its base is.)
union GivenBoth {
    template <class U>
    GivenBoth& operator=(const U&);
    int f;
};
struct CopiedAlone : Taken {
    ~CopiedAlone();
};
int a8_0 = is<__is_trivially_assignable(GivenBoth&, GivenBoth)>();
int a8_1 = is<__is_trivially_assignable(CopiedAlone&, CopiedAlone)>();

// A constructor template takes the rvalue that a deleted "= default" move leaves.
struct NoMove {
    NoMove(const NoMove&);
    NoMove(NoMove&&) = delete;
};
struct MadeByTemplate {
    template <class U>
    MadeByTemplate(U&&);
    MadeByTemplate(MadeByTemplate&&) = default;
    NoMove n;
};
int a9_0 = is<__is_constructible(MadeByTemplate, MadeByTemplate)>();
int a9_1 = is<!__is_trivially_constructible(MadeByTemplate, MadeByTemplate)>();

// A copy assignment whose requires-clause does not hold takes nothing, and leaves the class none it is given.
template <int N> struct Refuses {
    Refuses& operator=(const Refuses&) requires(N != 3);
    Refuses& operator=(Refuses&&) requires(N == 4) = delete;
};
template <int N> struct RefusesOnlyInt {
    RefusesOnlyInt& operator=(int) requires(N != 3);
};
template <class T> concept assigns = requires(T& a, const T& b) { a = b; };
template <class T> void refused_assignments() {
    static_assert(__is_assignable(Refuses<sizeof(T)>&, Refuses<sizeof(T)>));
    static_assert(assigns<Refuses<sizeof(T)>>);
    static_assert(!__is_assignable(Refuses<sizeof(T) + 2>&, Refuses<sizeof(T) + 2>));
    static_assert(!__is_assignable(Refuses<sizeof(T) + 2>&, const Refuses<sizeof(T) + 2>&));
    static_assert(!__is_trivially_assignable(Refuses<sizeof(T) + 2>&, Refuses<sizeof(T) + 2>));
    static_assert(!assigns<Refuses<sizeof(T) + 2>>);
    static_assert(!__is_assignable(Refuses<sizeof(T) + 3>&, Refuses<sizeof(T) + 3>));
    static_assert(assigns<Refuses<sizeof(T) + 3>>);
    static_assert(assigns<RefusesOnlyInt<sizeof(T) + 2>>);
    static_assert(__is_trivially_assignable(RefusesOnlyInt<sizeof(T) + 2>&, RefusesOnlyInt<sizeof(T) + 2>));
}
template void refused_assignments<char>();

// "base::base" names the constructors, whatever "base" is another name of.
template <class T> void inherits_by_a_typedef() {
    struct Base { Base(int); };
    class Local : public Refuses<sizeof(T)> {
        using base = Refuses<sizeof(T)>;

    public:
        using base::base;
        using base::operator=;
    };
    class Other : public Base {
        using base = Base;

    public:
        using base::base;
    };
    Other other(1);
}
template void inherits_by_a_typedef<char>();
