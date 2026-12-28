// An array whose bound is a pack's, in a template that no one instantiates; strings that make the elements of an array in a class; and
// a base with a member of an enclosing class of its name.
template <class T, unsigned long long N> constexpr T* first_of(T (&a)[N]) { return a; }
template <class R> auto begin_of(R&& r) -> decltype(first_of(static_cast<R&&>(r))) { return first_of(static_cast<R&&>(r)); }
template <class R> int sum(R&& range) {
    auto at = begin_of(range);
    return at[0];
}
int size(int a);
template <class First, class... Rest> int sizes_of(First&& f, Rest&&... rest) {
    if constexpr (sizeof...(rest) != 0) {
        int sizes[] = {size(f), size(rest)...};
        return sum(sizes);
    }
    return 0;
}

struct Text {
    const char* s;
    Text(const char* text) : s(text) {}
};
template <class T, unsigned long long N> struct Values {
    T elements[N];
};
Values<Text, 3> three = {"a", "b", "c"};
Values<char, 3> chars = {"ab", 1};  // error
struct Pair {
    char name[4];
    int n;
};
Pair named = {"abc", 1};
Pair more = {"abc", 1, 2};  // error

struct Outer {
    struct Data {
        int k;
        Data(int n) : k(n) {}
    };
    struct Data* Data;
    struct More : public Data {
        More(int n) : Data(n) {}
        More() : Other(1) {}  // error
    };
};
