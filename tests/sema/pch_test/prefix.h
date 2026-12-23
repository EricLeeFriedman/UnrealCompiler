// The forced include of the precompiled-header test (pch_test.py).
#pragma pack(push, 4)
struct __declspec(dllexport) Exported {
    int value;
    int get() const { return value * 2; }
};
template <typename T> struct Box {
    T item;
    T take() const { return item; }
};
inline int twice(int x) { return x * 2; }
// Functions and statements macros make, each on the line of its call, in the image and after it.
#define MAKE_ADDER(name, by) inline int name(int x) { return x + by; }
#define ADD_TWICE(to, x) \
    to += twice(x);      \
    to += twice(x)
MAKE_ADDER(add_one, 1)
MAKE_ADDER(add_two, 2)
// Each instance names the next, without end (as Eigen's Transpose<Transpose<...>> does): the
// prefix's object describes Chain<int>, which a class here names, and only declares
// Chain<Chain<int>>, which only that unmade instance names.
template <typename T> struct Chain {
    T value;
    Chain<Chain<T>> wrap() const;
};
struct HoldsChain {
    Chain<int> chain;
};
struct Forward;
#pragma pack(pop)
