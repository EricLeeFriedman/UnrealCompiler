// flags: -Wno-c++11-narrowing
// Narrowing allowed still instantiates what a value names.
template<class T> struct Bad { static_assert(sizeof(T) == 0, "x"); }; // error
template<class T> struct Empty {};
template<class T> constexpr int bad = sizeof(Bad<T>);
template<class T> constexpr T ill = Bad<T>{};
int a{ill<int>};
char c{300};
