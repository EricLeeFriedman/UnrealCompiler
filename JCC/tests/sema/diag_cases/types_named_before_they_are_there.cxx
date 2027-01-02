// An enumeration named in its own base, a sequence of negative length, an element past a pack's end, and a template parameter of a
// class that has no constants.
template <class T> struct Same { using type = T; };
enum Own : Same<Own>::type {}; // error
enum class OwnScoped : Same<OwnScoped>::type {}; // error
enum Early : int;
enum Early : Same<decltype(0)>::type { early };
struct Holder { using Kind = int; };
enum Kind : Holder::Kind { kind };
template <class T, T... I> struct Sequence {};
template <class T, T N> using Make = __make_integer_seq<Sequence, T, N>;
Make<int, 3> s1;
Make<int, 0> s2;
Make<int, -3> s3; // error
__make_integer_seq<Sequence, int, -1> s4; // error
template <class T> struct Lazy { __make_integer_seq<Sequence, int, T::n> s; };
__type_pack_element<1, int, char> e1;
__type_pack_element<5, int, char> e2; // error
struct Runtime { Runtime() {} int a; };
struct Literal { constexpr Literal() : a(0) {} int a; };
struct Plain { int a; };
template <Runtime R> struct Takes1 {}; // error
template <Literal L> struct Takes2 {};
template <Plain P> struct Takes3 {};
// (Of an enumeration only declared, what follows its type may have its name.)
typedef long Index;
typedef enum Compared : Index Compared;
enum Compared : Index { less, more };
Compared compared = more;
