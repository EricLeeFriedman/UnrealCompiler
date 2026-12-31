// A specialization that is only declared has no definition, though its template has one.
template<class T> struct A {};
template<> struct A<float>;
template<> struct A<char>;
template<> struct A<char> {};
A<int> number;
A<char> character;
A<float>* pointer;
A<float> real;    // error
struct Derived : A<float> {};    // error
