template <class T> class Base { int hidden; void f(); public: int shown; };
template <class T> struct D : Base<T> {
    using Base<T>::hidden; // error
    using Base<T>::shown;
};
D<int> d;
template <class T> class Mixed { void g(int); void g(); };
template <class T> struct E : Mixed<T> { using Mixed<T>::g; }; // error
template <class T> struct Open { protected: int x; };
template <class T> struct F : Open<T> { using Open<T>::x; };
E<int> e;
F<int> f;
