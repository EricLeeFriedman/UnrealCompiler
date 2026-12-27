// Whether a class is made from or assigned one of its own kind, where it declares templates or odd copies beside those it is given.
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
static_assert(!__is_assignable(DeletedMove&, DeletedMove) && __is_assignable(DeletedMove&, const DeletedMove));

// The copy of a class that declares a move is deleted, also where it would take "T&".
struct MovedAlone {
    MovedAlone& operator=(MovedAlone&&) = default;
    FromNonConst f;
};
struct HoldsMovedAlone {
    MovedAlone m;
};
static_assert(!__is_constructible(MovedAlone, MovedAlone&) && !__is_constructible(HoldsMovedAlone, HoldsMovedAlone&));

// An operator= that is odd says nothing about what the constructors throw.
struct OddAssign : Loud {
    OddAssign& operator=(OddAssign&);
};
static_assert(!__is_nothrow_constructible(OddAssign, OddAssign) && __is_constructible(OddAssign, OddAssign));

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
static_assert(!__is_trivially_assignable(Taken&, Taken) && !__is_nothrow_assignable(Taken&, Taken) &&
              __is_trivially_assignable(Taken&, const Taken&));
static_assert(!__is_trivially_assignable(TakenQuietly&, TakenQuietly) && __is_nothrow_assignable(TakenQuietly&, TakenQuietly));
static_assert(__is_trivially_assignable(NotTaken&, NotTaken) && __is_nothrow_assignable(NotTaken&, NotTaken));
static_assert(!__is_trivially_assignable(ByConst&, ByConst) && !__is_nothrow_assignable(ByConst&, ByConst) && __is_assignable(ByConst&, ByConst));

// (Nor where the class declares neither, and is given both; and one that has a copy alone is copied as its base is.)
union GivenBoth {
    template <class U>
    GivenBoth& operator=(const U&);
    int f;
};
struct CopiedAlone : Taken {
    ~CopiedAlone();
};
static_assert(__is_trivially_assignable(GivenBoth&, GivenBoth) && __is_trivially_assignable(CopiedAlone&, CopiedAlone));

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
static_assert(__is_constructible(MadeByTemplate, MadeByTemplate) && !__is_trivially_constructible(MadeByTemplate, MadeByTemplate));
