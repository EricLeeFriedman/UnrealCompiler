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
struct Measured { virtual int size() const; };  // plain-data-ok: a class for the compiler under test to read
// What the main file adds to these changes what the module has of the prefix, which was gone over
// once, when the image was made (ir_look_over_prefix): the constructor of Closure, whose closure
// is then all its DLL exports of itself; an extern declaration of an inline function, which then is defined though unused;
// the definition of a class a variable is of; and a specialization's member.
struct __declspec(dllexport) Closure {
    Closure(int value = 3);
    Closure(const Closure&) = delete;
    Closure& operator=(const Closure&) = delete;
    int value;
};
inline int inline_then_extern(int x) { return x + 11; }
inline int inline_unused(int x) { return x + 12; }
struct Later;
extern Later later;
template <typename T> struct Counter {
    static int count;
    int next();
};
template <> struct Counter<char> {
    static int count;
    int next();
};
inline int prefix_count = twice(21);
static int prefix_static = twice(4);
const int prefix_constant = 5;
template struct __declspec(dllexport) Box<long>;
// "__uptr" and "__sptr" as names, which the parser finds once in the prefix and once after it.
union PrefixWords {
    int* __uptr;
};
typedef int& IntReference;
#pragma pack(pop)
