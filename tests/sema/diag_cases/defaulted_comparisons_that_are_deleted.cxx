// A comparison declared "= default" is deleted where nothing compares a part of the class, and used it is an error, not one that compares
// the rest.
struct Less { int v; bool operator<(const Less&) const; };
struct Hidden { int v; private: bool operator==(const Hidden&) const = default; };
struct NoEqual { Less a; bool operator==(const NoEqual&) const = default; };
struct Friend { Less a; friend bool operator==(const Friend&, const Friend&) = default; };
struct Derived : NoEqual { int b; bool operator==(const Derived&) const = default; };
struct Array { Less a[2]; bool operator==(const Array&) const = default; bool operator!=(const Array&) const = default; };
struct Refers { int& a; bool operator==(const Refers&) const = default; };
struct Union { union { int a; float b; }; bool operator==(const Union&) const = default; };
struct NoOrder { int v; bool operator<(const NoOrder&) const = default; };
struct OfHidden { Hidden a; bool operator==(const OfHidden&) const = default; };
template <class T> struct Holds { T a; bool operator==(const Holds&) const = default; };
struct Good { int a; double b; bool operator==(const Good&) const = default; };
struct Goods { Good a[2]; bool operator==(const Goods&) const = default; bool operator!=(const Goods&) const = default; };

template <class T> constexpr bool equal = requires(const T& a) { a == a; };
template <class T> constexpr bool unequal = requires(const T& a) { a != a; };
template <class T> constexpr bool less = requires(const T& a) { a < a; };
static_assert(!equal<NoEqual> && !equal<Friend> && !equal<Derived> && !equal<Array> && !equal<Refers> && !equal<Union> && !equal<OfHidden>);
static_assert(!unequal<Array> && !unequal<NoEqual> && !less<NoOrder> && !equal<Holds<Less>>);
static_assert(equal<Good> && equal<Goods> && unequal<Goods> && equal<Holds<int>> && equal<Holds<Good>> && less<Less>);

bool f1(const NoEqual& a) { return a == a; }  // error
bool f2(const Friend& a) { return a == a; }  // error
bool f3(const Derived& a) { return a != a; }  // error
bool f4(const Array& a) { return a == a; }  // error
bool f5(const Array& a) { return a != a; }  // error
bool f6(const Refers& a) { return a == a; }  // error
bool f7(const Union& a) { return a == a; }  // error
bool f8(const NoOrder& a) { return a < a; }  // error
bool f9(const OfHidden& a) { return a == a; }  // error
bool f10(const Holds<Less>& a) { return a == a; }  // error
bool g1(const Good& a) { return a == a && a != a; }
bool g2(const Goods& a) { return a == a && a != a; }
bool g3(const Holds<int>& a) { return a == a; }
