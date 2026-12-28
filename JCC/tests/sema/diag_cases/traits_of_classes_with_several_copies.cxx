// The traits of classes that take an object of their own in more than one way: a constructor template or an operator= template beside the
// copy, a copy or an assignment for an object that is not const, a const member. As clang answers them; no line here is an error.
template <class T>
struct Holds {
    T m;
};
template <class T>
struct Derived : T {};
template <class T>
struct HoldsConst {
    const T m;
};

// Made from T&, const T&, T&& and const T&&, a digit each; then without throwing, trivially; assigned so, likewise; then made from nothing and
// trivially copyable.
template <class T>
constexpr int kMade =
    __is_constructible(T, T&) * 1000 + __is_constructible(T, const T&) * 100 + __is_constructible(T, T&&) * 10 + __is_constructible(T, const T&&);
template <class T>
constexpr int kQuiet = __is_nothrow_constructible(T, T&) * 1000 + __is_nothrow_constructible(T, const T&) * 100 +
                       __is_nothrow_constructible(T, T&&) * 10 + __is_nothrow_constructible(T, const T&&);
template <class T>
constexpr int kTrivial = __is_trivially_constructible(T, T&) * 1000 + __is_trivially_constructible(T, const T&) * 100 +
                         __is_trivially_constructible(T, T&&) * 10 + __is_trivially_constructible(T, const T&&);
template <class T>
constexpr int kAssigned =
    __is_assignable(T&, T&) * 1000 + __is_assignable(T&, const T&) * 100 + __is_assignable(T&, T&&) * 10 + __is_assignable(T&, const T&&);
template <class T>
constexpr int kAssignedQuiet = __is_nothrow_assignable(T&, T&) * 1000 + __is_nothrow_assignable(T&, const T&) * 100 +
                               __is_nothrow_assignable(T&, T&&) * 10 + __is_nothrow_assignable(T&, const T&&);
template <class T>
constexpr int kAssignedTrivially = __is_trivially_assignable(T&, T&) * 1000 + __is_trivially_assignable(T&, const T&) * 100 +
                                   __is_trivially_assignable(T&, T&&) * 10 + __is_trivially_assignable(T&, const T&&);
template <class T>
constexpr bool is(int made, int quiet, int trivial, int assigned, int assigned_quiet, int assigned_trivially, bool from_nothing, bool copyable) {
    return kMade<T> == made && kQuiet<T> == quiet && kTrivial<T> == trivial && kAssigned<T> == assigned && kAssignedQuiet<T> == assigned_quiet &&
           kAssignedTrivially<T> == assigned_trivially && __is_constructible(T) == from_nothing && __is_trivially_copyable(T) == copyable;
}

struct MO {
    MO() {}
    MO(MO&&) {}
    MO& operator=(MO&&) { return *this; }
};
struct NC {
    NC() {}
    NC(const NC&) = delete;
    NC& operator=(const NC&) = delete;
};
struct H4 {
    H4& operator=(H4&);
    H4& operator=(const H4&) = default;
    NC f;
    H4();
};
struct A1 {
    A1(const A1&) = default;
    A1(A1&&) = default;
    A1& operator=(A1&&) = default;
    template <class U>
    A1(U&&) {}
    A1() {}
};
struct A2 {
    A2(const A2&) = default;
    template <class U>
    A2(U&&) {}
    A2() {}
};
struct A3 {
    template <class U>
    A3(U&&) {}
    A3() {}
};
struct A5 {
    A5(const A5&) = default;
    template <class U>
    A5(U&&) noexcept {}
    A5() {}
};
struct A6 {
    A6(const A6&) = default;
    A6& operator=(const A6&) = delete;
    A6& operator=(A6&&) = default;
    template <class U>
    A6(U&&) {}
    template <class U>
    A6& operator=(U&&) {
        return *this;
    }
    A6() {}
};
struct B1 {
    B1(B1&&) = default;
    B1(B1&) {}
    B1() {}
};
struct B3 {
    B3(B3&&) = default;
    B3(B3&) = default;
    B3() {}
};
struct C1 {
    C1(const C1&) = delete;
    C1& operator=(const C1&) = default;
    C1& operator=(C1&&) = default;
    C1& operator=(C1&) { return *this; }
    C1() {}
};
struct C3 {
    C3& operator=(const C3&) = default;
    C3& operator=(C3&) { return *this; }
    C3() {}
};
struct C4 {
    C4& operator=(const C4&) = default;
    C4& operator=(C4&) { return *this; }
    C4& operator=(C4&&) { return *this; }
    C4() {}
};
struct E1 {
    E1& operator=(const E1&) = default;
    E1& operator=(E1&&) = default;
    template <class U>
    E1(U&&) {}
    E1() {}
};
struct E6 {
    template <class U>
    E6& operator=(U&&) {
        return *this;
    }
    E6& operator=(const E6&) = default;
    E6() {}
};
struct P2 {
    P2(P2&) {}
    template <class U>
    P2(U&&) {}
    P2() {}
};
struct F2 {
    P2 m;
    F2(const F2&) = default;
    F2() {}
};
struct F3 {
    P2 m[2];
    F3(const F3&) = default;
    F3() {}
};
struct F5 : P2 {
    F5(const F5&) = default;
    F5() {}
};
struct F7 {
    P2 m;
    F7& operator=(const F7&) = default;
    F7() {}
};
union G1 {
    G1& operator=(G1&&) = default;
    G1() = default;
    G1& operator=(const G1&) noexcept;
    int a;
};
struct H1 {
    template <class U>
    H1& operator=(const U&);
    H1(H1&&) = default;
    H1& operator=(H1&&) noexcept;
    H1();
};
struct H2 {
    H2& operator=(const H2&) = default;
    template <class U>
    H2& operator=(Holds<U>);
    H2& operator=(H2&&) = delete;
    NC a;
    H2() {}
};
struct H3 {
    template <class U>
    H3& operator=(const U&);
    H3(const H3&) = default;
    H3& operator=(const H3&) = default;
    MO m;
    H3();
};
struct H5 {
    template <class U>
    H5& operator=(U&&);
    H5();
    H4 f;
};
struct H6 {
    template <class U>
    H6(const U&);
    H6(H6&&) = default;
    H6();
};

static_assert(is<A1>(1111, 110, 110, 10, 10, 10, true, true));
static_assert(is<Derived<A1>>(1111, 1111, 1111, 10, 10, 10, true, true));
static_assert(is<Holds<A1>>(1111, 1111, 1111, 10, 10, 10, true, true));
static_assert(is<HoldsConst<A1>>(1111, 1101, 1101, 0, 0, 0, true, false));
static_assert(is<A2>(1111, 100, 100, 1111, 1111, 1111, true, true));
static_assert(is<Derived<A2>>(1111, 1101, 1101, 1111, 1111, 1111, true, false));
static_assert(is<Holds<A2>>(1111, 1101, 1101, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<A2>>(1111, 1101, 1101, 0, 0, 0, true, false));
static_assert(is<A3>(1111, 110, 110, 1111, 1111, 1111, true, true));
static_assert(is<Derived<A3>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<Holds<A3>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<HoldsConst<A3>>(1111, 1101, 1101, 0, 0, 0, true, false));
static_assert(is<A5>(1111, 1111, 100, 1111, 1111, 1111, true, true));
static_assert(is<Derived<A5>>(1111, 1111, 1101, 1111, 1111, 1111, true, false));
static_assert(is<Holds<A5>>(1111, 1111, 1101, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<A5>>(1111, 1111, 1101, 0, 0, 0, true, false));
static_assert(is<A6>(1111, 100, 100, 1011, 10, 10, true, true));
static_assert(is<Derived<A6>>(1111, 1101, 1101, 10, 10, 10, true, false));
static_assert(is<Holds<A6>>(1111, 1101, 1101, 10, 10, 10, true, false));
static_assert(is<HoldsConst<A6>>(1111, 1101, 1101, 0, 0, 0, true, false));
static_assert(is<B1>(1010, 10, 10, 0, 0, 0, true, false));
static_assert(is<Derived<B1>>(1010, 10, 10, 0, 0, 0, true, false));
static_assert(is<Holds<B1>>(1010, 10, 10, 0, 0, 0, true, false));
static_assert(is<HoldsConst<B1>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<B3>(1010, 1010, 1010, 0, 0, 0, true, true));
static_assert(is<Derived<B3>>(1010, 1010, 1010, 0, 0, 0, true, true));
static_assert(is<Holds<B3>>(1010, 1010, 1010, 0, 0, 0, true, true));
static_assert(is<HoldsConst<B3>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<C1>(0, 0, 0, 1111, 111, 111, true, false));
static_assert(is<Derived<C1>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Holds<C1>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<C3>(1111, 1111, 1111, 1111, 111, 111, true, false));
static_assert(is<Derived<C3>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<Holds<C3>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<C4>(0, 0, 0, 1111, 101, 101, true, false));
static_assert(is<Derived<C4>>(0, 0, 0, 1111, 1101, 1101, true, false));
static_assert(is<Holds<C4>>(0, 0, 0, 1111, 1101, 1101, true, false));
static_assert(is<HoldsConst<C4>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<E1>(1011, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Derived<E1>>(10, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Holds<E1>>(10, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<E1>>(10, 0, 0, 0, 0, 0, true, false));
static_assert(is<E6>(1111, 1111, 1111, 1111, 100, 100, true, true));
static_assert(is<Derived<E6>>(1111, 1111, 1111, 1111, 1101, 1101, true, false));
static_assert(is<Holds<E6>>(1111, 1111, 1111, 1111, 1101, 1101, true, false));
static_assert(is<HoldsConst<E6>>(1111, 1111, 1111, 0, 0, 0, true, false));
static_assert(is<F2>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Derived<F2>>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Holds<F2>>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<F2>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<F3>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Derived<F3>>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Holds<F3>>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<F3>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<F5>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Derived<F5>>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Holds<F5>>(0, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<F5>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<F7>(1000, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Derived<F7>>(1000, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Holds<F7>>(1000, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<HoldsConst<F7>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<G1>(0, 0, 0, 1111, 1111, 10, true, false));
static_assert(is<Holds<G1>>(0, 0, 0, 1111, 1111, 10, true, false));
static_assert(is<HoldsConst<G1>>(0, 0, 0, 0, 0, 0, false, false));
static_assert(is<H1>(10, 10, 10, 10, 10, 0, true, false));
static_assert(is<Derived<H1>>(10, 10, 10, 10, 10, 0, true, false));
static_assert(is<Holds<H1>>(10, 10, 10, 10, 10, 0, true, false));
static_assert(is<HoldsConst<H1>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<H2>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Derived<H2>>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Holds<H2>>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<H3>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Derived<H3>>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Holds<H3>>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Derived<H5>>(0, 0, 0, 10, 0, 0, true, false));
static_assert(is<Holds<H5>>(0, 0, 0, 10, 0, 0, true, false));
static_assert(is<HoldsConst<H5>>(0, 0, 0, 0, 0, 0, true, false));
static_assert(is<H6>(10, 10, 10, 0, 0, 0, true, true));
static_assert(is<Derived<H6>>(10, 10, 10, 0, 0, 0, true, true));
static_assert(is<Holds<H6>>(10, 10, 10, 0, 0, 0, true, true));

// A private copy that nobody may use, and one for a volatile object that is deleted.
struct J1 {
private:
    J1(const J1&) = default;

public:
    J1(J1&) {}
    J1() {}
};
struct J5 {
    J5(const J5&) = default;
    J5(J5&) {}
    J5() {}
};
struct K4 {
    template <class U>
    K4(U&&) {}
    K4(const K4&) = default;
    K4(K4&) = default;
    K4(K4&&) = default;
    K4() {}
};
struct K9 {
    K9(const volatile K9&) = delete;
    K9(const K9&) = default;
    K9() {}
};
static_assert(is<J1>(1000, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Derived<J1>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Holds<J1>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<J5>(1111, 111, 111, 1111, 1111, 1111, true, false));
static_assert(is<Derived<J5>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<Holds<J5>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<K4>(1111, 1110, 1110, 0, 0, 0, true, true));
static_assert(is<Derived<K4>>(1111, 1111, 1111, 0, 0, 0, true, true));
static_assert(is<Holds<K4>>(1111, 1111, 1111, 0, 0, 0, true, true));
static_assert(is<K9>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<Derived<K9>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<Holds<K9>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));

// Copies and moves that are defaulted, and not public.
struct P1 {
    P1() {}

private:
    P1(const P1&) = default;
};
struct P3 {
    P3() {}
    P3(P3&&) = default;

private:
    P3(const P3&) = default;
};
struct P4 {
    P4() {}

private:
    P4& operator=(const P4&) = default;
};
struct P6 {
    P6() {}
    P6(P6&) {}

private:
    P6(const P6&) = default;
};
struct P7 {
    P7() {}

protected:
    P7(const P7&) = default;
};
struct P8 {
    P8() {}
    P8(P8&&) = default;
    P8& operator=(P8&&) = default;

private:
    P8& operator=(const P8&) = default;
};
struct P9 {
    P9() {}

private:
    P9(P9&&) = default;
};
static_assert(is<P1>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Derived<P1>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Holds<P1>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<P3>(10, 10, 10, 0, 0, 0, true, true));
static_assert(is<Derived<P3>>(10, 10, 10, 0, 0, 0, true, true));
static_assert(is<Holds<P3>>(10, 10, 10, 0, 0, 0, true, true));
static_assert(is<P4>(1111, 1111, 1111, 0, 0, 0, true, true));
static_assert(is<Derived<P4>>(1111, 1111, 1111, 0, 0, 0, true, true));
static_assert(is<Holds<P4>>(1111, 1111, 1111, 0, 0, 0, true, true));
static_assert(is<P6>(1000, 0, 0, 1111, 1111, 1111, true, false));
static_assert(is<Derived<P6>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Holds<P6>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<P7>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<Derived<P7>>(1111, 1111, 1111, 1111, 1111, 1111, true, true));
static_assert(is<Holds<P7>>(0, 0, 0, 1111, 1111, 1111, true, true));
static_assert(is<P8>(10, 10, 10, 10, 10, 10, true, true));
static_assert(is<Derived<P8>>(10, 10, 10, 10, 10, 10, true, true));
static_assert(is<Holds<P8>>(10, 10, 10, 10, 10, 10, true, true));
static_assert(is<P9>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Derived<P9>>(0, 0, 0, 0, 0, 0, true, true));
static_assert(is<Holds<P9>>(0, 0, 0, 0, 0, 0, true, true));

// (The lines above are judged: this one is too.)
static_assert(is<A2>(1111, 1100, 100, 1111, 1111, 1111, true, true));  // error
