// folly's delegation of a member to a static one: "this" named in a decltype inside the trailing return type's own decltype, read while a partial
// specialization is matched; and a new-expression given a prvalue of the class it makes calls no constructor. No error.
template <class T> struct rm { using type = T; }; template <class T> struct rm<T&> { using type = T; };
struct M {
    template <class A> auto g(A a) & -> decltype(rm<decltype(*this)>::type::nothing) { return 0; }
};
template <class T> T&& dv();
template <class...> using void_t = void;
template <class S, class V = void> struct X { static constexpr bool value = false; };
template <class S> struct X<S, void_t<decltype(dv<S>().g(1))>> { static constexpr bool value = true; };
static_assert(!X<M&>::value);
inline void* operator new(unsigned long long, void* p) noexcept { return p; }
struct Im { constexpr Im() noexcept {} Im(Im&&) = delete; };
Im make_one() noexcept;
static_assert(noexcept(::new (static_cast<void*>(nullptr)) Im(make_one())));
