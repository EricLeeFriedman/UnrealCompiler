// A constant worked out from the next instance's.
template <class T> constexpr int n = n<T*> + 1; // error
static_assert(n<char>);
