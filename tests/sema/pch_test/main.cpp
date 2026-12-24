// The main file of the precompiled-header test (pch_test.py): it completes a class the
// prefix declares, and uses what the prefix defines.
union MainWords {
    int* __uptr;
    int* __sptr;
};
unsigned long long both_words() { return sizeof(PrefixWords) + sizeof(MainWords); }
struct Forward {
    char c;
    long long a;
};
int use(const Exported& e, Box<int> b, Forward f) { return e.get() + b.take() + twice(static_cast<int>(f.a)); }
Closure::Closure(int v) : value(v) {}
extern int inline_then_extern(int x);
struct Later {
    int value;
};
Later later;
template <> int Counter<int>::count = 1;
template <> int Counter<int>::next() { return ++count; }
int Counter<char>::count = 2;
int Counter<char>::next() { return ++count + prefix_static + prefix_constant; }
MAKE_ADDER(add_three, 3)
int use_macros(int x) {
    int sum = add_one(x);
    ADD_TWICE(sum, x);
    sum += add_two(x);
    ADD_TWICE(sum, 4);
    return add_three(sum);
}
Closure::Closure(int v) : value(v) {}
extern int inline_then_extern(int x);
struct Later {
    int value;
};
Later later;
template <> int Counter<int>::count = 1;
template <> int Counter<int>::next() { return ++count; }
int Counter<char>::count = 2;
int Counter<char>::next() { return ++count + prefix_static + prefix_constant; }
