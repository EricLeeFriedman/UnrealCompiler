// A variable template used in code is instantiated, and what is wrong in its initializer is said.
template <class T> struct Size; // a primary template never defined
template <class T> constexpr int size_of = Size<T>::value; // error
template <class T> struct Plain {};
template <class T> constexpr int plain_of = Plain<T>::value; // error
template <class T> struct Asserts { static_assert(sizeof(T) == 0, "no"); static const int value = 1; }; // error
template <class T> constexpr int asserted = Asserts<T>::value;
template <class T> struct Has { static const int value = 4; };
template <class T> constexpr int has_of = Has<T>::value;
template <class T> constexpr int power = 2 * power<T*>;
template <class T> constexpr int power<T**> = 1;
template <class T> int count_of() { return Size<T>::value; } // error
int use()
{
    return size_of<int> + plain_of<char> + asserted<int> + has_of<int> + power<int> + count_of<long>();
}
