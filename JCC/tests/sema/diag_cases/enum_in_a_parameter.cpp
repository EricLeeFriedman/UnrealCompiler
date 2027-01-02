template<class T> struct A {
    enum T::foo; // error
    enum T::bar { x }; // error
};
template<class T> struct S { struct In { enum E : int; }; };
template<class T> enum S<T>::In::E : int { a };
