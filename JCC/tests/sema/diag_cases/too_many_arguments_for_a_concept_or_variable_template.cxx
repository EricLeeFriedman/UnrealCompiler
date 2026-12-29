// A concept or a variable template given more arguments than it has parameters.
template <class T> concept Any = true;
template <class T> constexpr int value = 1;
template <class T, class U> concept Both = true;
static_assert(Any<int, int>);  // error
template <class U> void f() requires Any<U, int> {}  // error
template <class U> int g() { return value<U, int>; }  // error
template <Any T> void h() {}
template <Both<int> T> void i() {}
static_assert(Any<int> && Both<int, int> && value<int> == 1);
