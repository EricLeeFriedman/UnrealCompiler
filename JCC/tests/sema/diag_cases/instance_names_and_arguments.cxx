// In a use of a template, a type with no members before "::", a base that is no class, and a value
// written for a class template that its parameter does not take.
template<class T> struct Nested { using X = typename T::X; };  // error
Nested<int> nested_int;
template<class T> struct Used { void f() { typename T::X y = 0; (void)y; } };  // error
void use(Used<float> u) { u.f(); }
struct HasX { using X = int; };
Nested<HasX> nested_ok;
template<class T> struct Derived : T {};  // error
Derived<int> derived_int;
struct Plain {};
Derived<Plain> derived_ok;
template<class... T> struct Many : T... {};
Many<Plain> many_ok;
typedef int Number;
struct FromNumber : Number {};  // error
using Alias = Plain;
struct FromAlias : Alias {};

template<unsigned N> struct Unsigned {};
template<char N> struct Character {};
template<bool B> struct Flag {};
template<class T, T V> struct Typed {};
template<int N> struct Signed {};
enum Colour { red };
template<Colour C> struct Painted {};
constexpr int below = -5;
Unsigned<-1> a;          // error
Unsigned<below> b;       // error
Character<1000> c;       // error
Flag<2> d;               // error
Typed<unsigned, -1> e;   // error
Signed<sizeof(int) - 8> f;  // error
Painted<1> g;            // error
Unsigned<0> h;
Character<'x'> i;
Flag<1> j;
Flag<0> k;
Typed<int, -1> l;
Signed<-1> m;
Signed<3000000000LL - 3000000000LL> n;
Painted<red> o;
Unsigned<sizeof(int)> p;

// In a function's body a value of such a type is named no more than a type of it, but where "if constexpr" leaves it out.
template<class T> int value_of() { return T::value; }  // error
int value_of_int = value_of<int>();
template<class T> int left_out() { if constexpr (sizeof(T) > 64) return T::value; else return 0; }
int left_out_int = left_out<int>();
