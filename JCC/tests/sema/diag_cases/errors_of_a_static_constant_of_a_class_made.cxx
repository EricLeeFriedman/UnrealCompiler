// A constant's initializer in a class template is instantiated with the class, and what is wrong in it is said.
template <class T> struct Size; // a primary template never defined
template <class T> struct Uses { static const int value = Size<T>::value; }; // error
template <class T> struct Plain {};
template <class T> struct Misses { static const int value = Plain<T>::value; }; // error
template <class T> struct Has { static const int value = 4; };
template <class T> struct Fine { static const int value = Has<T>::value + Fine<T*>::base; static const int base = 1; };
template <class T> struct Fine<T**> { static const int base = 2; };
template <int N> struct Count { static const int value = N + Count<N - 1>::value; };
template <> struct Count<0> { static const int value = 0; };
int use()
{
    Uses<int> uses;
    Misses<char> misses;
    Fine<int> fine;
    Count<8> count;
    return Fine<int>::value + Count<8>::value;
}
template <class T> struct Scalar { static const int value = T::value; }; // error
int scalar() { Scalar<int> s; return 0; }
