// An object made by a consteval constructor that fails for what it is given, written as an expression.
void failed();
struct Format {
    const char* text;
    template <unsigned N>
    consteval Format(const char (&s)[N]) : text(s) {
        if (s[0] == '{') failed();
    }
};
template <class... A>
struct Checked {
    const char* text;
    template <class T> requires __is_convertible(const T&, const char*)
    consteval Checked(const T& s) : text(s) {
        check(s);
    }
    static constexpr void check(const char* s) {
        while (*s) {
            if (*s++ == '{') failed();
        }
    }
};
struct Incomplete;
static_assert(!__builtin_is_implicit_lifetime(Incomplete));  // error
static_assert(__builtin_is_implicit_lifetime(Incomplete[3]) && __builtin_is_implicit_lifetime(Incomplete[]));
void f() {
    (void)Format{"abc"};
    (void)Format{"{"};  // error
    (void)Format("abc");
    (void)Format("{}");  // error
    (void)Checked<int>{"abc"};
    (void)Checked<int>{"a{"};  // error
    (void)Checked<int>("a{}");  // error
    Format a = "abc";
    Format b = "{";  // error
}
