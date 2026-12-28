// "if constexpr" in functions that constant evaluation runs again and again.
template <class T>
concept Small = sizeof(T) == 1;

template <class T>
constexpr int size_class(T) {
    if constexpr (Small<T>) return 1;
    else if constexpr (requires(T t) { t.x; }) return 2;
    else return 3;
}

struct WithX { int x[4]; };

// A generic lambda in an instance: the branch goes by the call's types, not by the instance's.
template <class T>
constexpr int by_call() {
    auto f = [](auto v) {
        if constexpr (sizeof(v) == sizeof(T)) return 1;
        else if constexpr (Small<decltype(v)>) return 2;
        else return 3;
    };
    int all = 0;
    for (int i = 0; i < 3; ++i) all = all * 1000 + f('a') * 100 + f(1) * 10 + f(2.0);
    return all;
}

// A template called from one, and a class in one.
template <class T>
constexpr int through() {
    auto f = [](auto v) {
        struct Local {
            static constexpr int get() {
                if constexpr (sizeof(decltype(v)) == 1) return 1;
                else return 2;
            }
        };
        return Local::get() * 10 + size_class(v);
    };
    return f('a') * 10000 + f(1) * 100 + f(T{});
}

constexpr int loop() {
    int sum = 0;
    for (int i = 0; i < 10; ++i) sum += size_class('a') + size_class(1) * 10 + size_class(WithX{}) * 100;
    return sum;
}

static_assert(loop() == 2310);
static_assert(by_call<int>() == 213213213);
static_assert(by_call<char>() == 133133133);
static_assert(by_call<double>() == 231231231);
static_assert(through<WithX>() == 112322);
static_assert(through<char>() == 112311);
static_assert(loop() == 12310);  // error
static_assert(by_call<int>() == 1213213213);  // error
static_assert(by_call<char>() == 1133133133);  // error
static_assert(by_call<double>() == 1231231231);  // error
static_assert(through<WithX>() == 1112322);  // error
static_assert(through<char>() == 1112311);  // error
