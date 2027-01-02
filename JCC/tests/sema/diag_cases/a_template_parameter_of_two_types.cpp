// Specifiers of a template's parameter that do not go together.
template<int int N> struct A;  // error
template<char int> struct B;  // error
template<int long long N, unsigned int M, auto V, const char* P, class T> struct C;
