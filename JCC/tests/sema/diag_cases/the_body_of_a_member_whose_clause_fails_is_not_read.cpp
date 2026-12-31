// What a constrained member returns, "auto", is asked of its body only where its requires-clause holds: the body may be wrong elsewhere.
struct Sized { int size() const { return 1; } };
struct None {};
template <class T> constexpr auto count_of(T&& t) -> decltype(t.size()) { return t.size(); }

template <class V> struct Drop {
    V base;
    static constexpr auto left(auto& self) { const auto s = count_of(self.base); return s; }
    constexpr auto size() requires (sizeof(V) == sizeof(int)) { return left(*this); }
    constexpr auto size() const requires requires(const V& v) { count_of(v); } { return left(*this); }
};
template <class T> concept HasSize = requires(Drop<T> d, const Drop<T> c) { d.size(); c.size(); };
template <class T> concept ConstSize = requires(const Drop<T> c) { c.size(); };
static_assert(!HasSize<None>);
static_assert(!ConstSize<None>);
static_assert(ConstSize<Sized>);
int f(Drop<Sized>& d) { const Drop<Sized>& c = d; return c.size(); }
int g(Drop<None>& d) { return d.size(); }  // error
