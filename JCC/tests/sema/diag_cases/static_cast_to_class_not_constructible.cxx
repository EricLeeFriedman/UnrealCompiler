// "static_cast<C>(e)" in a requires-expression is ill-formed where C cannot be made of "e".
template <class T> T&& val();
struct A { virtual void f() = 0; };
struct C { template <class V> C(V); C(const C&); };
struct B { operator C() const; };
struct Der : C {};
template <class T, class U> concept rref = requires { static_cast<T&&>(val<U>()); };
template <class U> concept value = requires { static_cast<C>(val<U>()); };
template <class U> concept cref = requires { static_cast<const C&>(val<U>()); };
static_assert(!rref<C, A&> && !value<A&> && !cref<A&>);
static_assert(value<int> && value<B> && value<C&> && cref<B&> && cref<Der&> && rref<C, int>);
static_assert(value<A&>); // error
// (A null pointer constant and the class's own prvalue are more than their types say.)
struct Null { Null(int*); };
struct Fixed { Fixed() = default; Fixed(Fixed&&) = delete; };
Fixed fixed();
template <class T> concept null = requires { static_cast<T>(0); };
template <class T> concept own = requires { static_cast<T>(fixed()); };
static_assert(null<Null> && own<Fixed>);
