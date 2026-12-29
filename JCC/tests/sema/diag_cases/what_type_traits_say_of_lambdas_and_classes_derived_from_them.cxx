// A lambda's closure is copied, moved and ended as the objects it holds copies of are, and so is a class derived from one or holding one.
struct Loud {
    Loud();
    Loud(const Loud&);
    ~Loud();
};
struct Quiet {
    Quiet();
    Quiet(const Quiet&) noexcept;
    Quiet(Quiet&&) noexcept;
};
struct MovedLoudly {
    MovedLoudly();
    MovedLoudly(MovedLoudly&&);
};
auto nothing = [](int x) { return x; };
auto loud = [held = Loud()] {};
auto quiet = [held = Quiet()] {};
auto moved_loudly = [held = MovedLoudly()] {};
auto nested = [inner = [held = Loud()] {}] {};
auto number = [n = 1] { return n; };

template <class T>
struct Derived : T {
    int more;
};
template <class T>
struct Defaulted : T {
    Defaulted(const Defaulted&) = default;
    Defaulted(Defaulted&&) = default;
};
template <class T>
struct Private : private T {
    Private(int);
};
template <class T>
struct Holder {
    Private<T> held;
};

template <class T, bool Move, bool Copy, bool CopyQuiet, bool Trivial>
struct Expect {
    static_assert(__is_nothrow_constructible(T, T&&) == Move);
    static_assert(__is_constructible(T, const T&) == Copy);
    static_assert(__is_nothrow_constructible(T, const T&) == CopyQuiet);
    static_assert(__is_trivially_copyable(T) == Trivial);
    static constexpr int value = 1;
};
template <class T, bool Move, bool Copy, bool CopyQuiet, bool Trivial>
constexpr int all = Expect<T, Move, Copy, CopyQuiet, Trivial>::value + Expect<Derived<T>, Move, Copy, CopyQuiet, Trivial>::value +
                    Expect<Defaulted<T>, Move, Copy, CopyQuiet, Trivial>::value + Expect<Private<T>, Move, Copy, CopyQuiet, Trivial>::value +
                    Expect<Holder<T>, Move, Copy, CopyQuiet, Trivial>::value;

static_assert(all<decltype(nothing), true, true, true, true> == 5);
static_assert(all<decltype(number), true, true, true, true> == 5);
static_assert(all<decltype(loud), false, true, false, false> == 5);
static_assert(all<decltype(nested), false, true, false, false> == 5);
static_assert(all<decltype(quiet), true, true, true, false> == 5);
static_assert(all<decltype(moved_loudly), false, false, false, false> == 5);

static_assert(__is_constructible(Derived<decltype(nothing)>) && !__is_constructible(Derived<decltype(number)>));
static_assert(__is_assignable(Derived<decltype(nothing)>&, const Derived<decltype(nothing)>&));
static_assert(!__is_assignable(Derived<decltype(number)>&, const Derived<decltype(number)>&));
static_assert(!__is_assignable(Derived<decltype(number)>&, Derived<decltype(number)>&&));
static_assert(__is_empty(Defaulted<decltype(nothing)>) && !__is_empty(Defaulted<decltype(number)>) && !__is_empty(Derived<decltype(nothing)>));
static_assert(__is_aggregate(Derived<decltype(nothing)>) && !__is_aggregate(Private<decltype(nothing)>));
static_assert(__is_trivially_destructible(Derived<decltype(quiet)>) && !__is_trivially_destructible(Derived<decltype(loud)>));
static_assert(!__is_literal_type(decltype(loud)) && !__is_literal_type(Derived<decltype(loud)>) && __is_literal_type(Derived<decltype(number)>));
static_assert(__has_unique_object_representations(Derived<decltype(nothing)>));
static_assert(__is_trivially_copyable(decltype(loud)));  // error
