// Constants that must still be worked out: after an object with a destructor ended, and a union's member made again
// through a pointer to it.
using size_t = decltype(sizeof 0);
void* operator new(size_t, void*) noexcept;
namespace std {
template <class T, class... A> constexpr T* construct_at(T* p, A&&... a) { return ::new (static_cast<void*>(p)) T(static_cast<A&&>(a)...); }
}
struct Ends { int x; constexpr Ends() : x(1) {} constexpr ~Ends() {} };
struct P { int a; int b; };
union U { char none; int i; P p; };
constexpr int after_an_end() {
    { Ends e; }
    U u{.i = 3};
    U* up = &u;
    up->i = 7;
    return u.i;
}
constexpr int made_again(int how) {
    U u{.i = 1};
    u.p = P{2, 3};
    if (how == 0) std::construct_at(&u.i, 6);
    else { U& r = u; std::construct_at(&r.i, 6); }
    return u.i;
}
constexpr int kept() {
    U u{.i = 1};
    u.p = P{2, 3};
    std::construct_at(&u.p.a, 6);
    return u.p.a * 10 + u.p.b;
}
static_assert(after_an_end() == 7);
static_assert(after_an_end() != 7); // error
static_assert(made_again(0) == 6);
static_assert(made_again(0) != 6); // error
static_assert(made_again(1) != 6); // error
static_assert(kept() == 63);
