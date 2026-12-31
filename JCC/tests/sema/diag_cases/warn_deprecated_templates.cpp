// flags: -Werror -Wdeprecated-declarations
template <class T> class [[deprecated]] Whole {};
template <> class Whole<int> {};
Whole<char> w1;  // error
Whole<int> w2;
template <class T> class Some {};
template <> class [[deprecated]] Some<int> {};
Some<char> s1;
Some<int> s2;  // error
template <class T> class [[deprecated]] Some<T*> {};
Some<char*> s3;
template <class T> class Whole<T*> {};
Whole<char*> w4;  // error
template <class T> struct Later;
Later<int>* before;
template <class T> struct [[deprecated]] Later;
Later<int>* after;  // error
template <class T> struct Plain {};
template <class T> using Gnu __attribute__((deprecated)) = Plain<T>;
template <class T> using Cxx [[deprecated]] = Plain<T>;
using Old __attribute__((deprecated)) = Plain<int>;
typedef Gnu<int> t1;  // error
Cxx<int> c1;  // error
Old o1;  // error
Plain<int> fine;
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
Whole<char> w3;
Gnu<int> g3;
Later<int>* quiet;
#pragma clang diagnostic pop
