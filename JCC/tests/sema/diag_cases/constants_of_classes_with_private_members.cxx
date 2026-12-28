// Constants made in aggregates that hold, or derive from, a class with private members and no constructor; and objects cast to void.
template <class T>
struct Base {
    constexpr int get() const { return v + w; }

   private:
    int v = 3;
    int w = 0;
};
struct Derived : Base<int> {};
struct Holder {
    Base<int> b;
    int z;
};
struct Two : Base<int>, Base<char> {
    int q;
};
constexpr int derived() {
    Derived f{};
    return f.get();
}
constexpr int array() {
    Holder g[2]{};
    return g[1].b.get();
}
constexpr Holder holder{};
constexpr Two two{{}, {}, 4};
static_assert(derived() == 3 && array() == 3);
static_assert(holder.b.get() == 3 && holder.z == 0);
static_assert(two.Base<char>::get() == 3 && two.q == 4);
static_assert(derived() == 4);  // error

struct S {
    int a;
    constexpr S(int x) : a(x) {}
};
constexpr S make(int a) { return S(a); }
constexpr int set_aside() {
    S (*p[2])(int) = {make, make};
    (void)make(1);
    (void)p[1](1);
    static_cast<void>(p[1](1));
    void(p[0](2));
    S q(1);
    (void)q;
    return q.a;
}
static_assert(set_aside() == 1);
static_assert(set_aside() == 2);  // error
