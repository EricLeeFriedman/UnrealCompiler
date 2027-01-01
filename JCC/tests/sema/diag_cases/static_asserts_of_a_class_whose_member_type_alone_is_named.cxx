// "typename A<T>::type" makes the class whole: its static_asserts are checked, though no object of it is made.
template<class T> struct One { static_assert(sizeof(T) == 1, "one byte"); using type = T; };  // error
using Named = One<int>::type;
template<class T> struct Two { static_assert(sizeof(T) == 1, "one byte"); using type = T; };  // error
template<class T> struct InClass { using type = typename Two<T>::type; };
InClass<long> in_class;
template<class T> struct Three { static_assert(sizeof(T) == 1, "one byte"); using type = T; };  // error
template<class T> struct InFunction { void f(typename Three<T>::type); };
InFunction<short> in_function;
template<class T> struct Four { static_assert(sizeof(T) == 1, "one byte"); static constexpr int value = 1; };  // error
template<class T, int = Four<T>::value> struct InArgument {};
InArgument<int> in_argument;
template<int I, class... T> struct Element { static_assert(I < sizeof...(T), "out of bounds"); using type = int; };  // error
Element<2, int, long>::type element;
Element<1, int, long>::type other;
template<class T> struct Fine { static_assert(sizeof(T) == 1, "one byte"); using type = T; };
using FineNamed = Fine<char>::type;
template<class T> struct NeverUsed { using type = typename Fine<T>::type; };
template<class T> using NeverNamed = typename Fine<T>::type;
