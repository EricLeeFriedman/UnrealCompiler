// predefines: #define _MSVC_LANG 202002L
struct A1 { void foo(); }; struct B1 { template<typename> friend void A1::foo() = delete; }; // error
struct A2 { void g(); }; struct B2 { friend void A2::g(); };
template<int &r> struct A3 {}; template<auto &&x> struct B3 {}; template<class T, T &&v> struct C3 {};
template<int &&> struct D3 {}; // error
template<char... C> int operator""_a(); int operator""_b(unsigned long long);
template<class... C> int operator""_c(unsigned long long); // error
struct S8 { int a; }; void f8() { S8 arr[2]; for (struct S8 s : arr) {} for (struct S8& s : arr) {} }
void f9() { for (struct S9 { S9(int) {} } s : {1, 2}) ; } // error
auto x10 = 1<=>2; // error
