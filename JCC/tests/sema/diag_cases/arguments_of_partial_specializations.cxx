// The arguments of a partial specialization of a variable template are read with what is deduced for it: a call in them that nothing takes
// as it is written there is no error, only one in no template at all.
template <class T> T&& val() noexcept;
struct A {
    virtual ~A();
};
void k(A&);
template <class... T> using void_t = void;
template <class T, class = void> constexpr bool q = false;
template <class T> constexpr bool q<T, decltype(void(k({val<T>()})))> = true;
template <class T, class = void> constexpr bool r = false;
template <class T> constexpr bool r<T, void_t<decltype(k({val<T>()}))>> = true;
bool x = q<int> || r<A> || r<A&>;
decltype(k(1)) y();  // error
