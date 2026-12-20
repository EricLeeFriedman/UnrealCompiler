// A non-type template parameter of type std::nullptr_t, given nullptr.
namespace std { typedef decltype(nullptr) nullptr_t; }

template <class R, class CB> struct Bar {};
template <class R> struct Bar<R, std::nullptr_t> {
    template <std::nullptr_t> struct Bind {
        static constexpr int cb = 0;
    };
};

template <decltype(nullptr)> struct Plain {
    static int f() { return 1; }
};

int use() { return Bar<int, decltype(nullptr)>::Bind<nullptr>::cb + Plain<nullptr>::f(); }
