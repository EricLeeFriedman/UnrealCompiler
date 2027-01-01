// "T::value" of a T that is no class, in a function template's instance, but not in a branch that is discarded.
template <class T> int reads() { return T::value; } // error
template <class T> int skips() { if constexpr (sizeof(T) == 99) return T::value; else return 0; }
struct Has { static const int value = 1; };
int use() { return reads<int>() + reads<Has>() + skips<int>(); }
