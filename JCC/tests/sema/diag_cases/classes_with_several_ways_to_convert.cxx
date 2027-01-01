// A class made from an object with several conversion functions, or with several constructors that take a list: what is ambiguous, what
// narrows, and the neighbours that are neither.
namespace std {
template <class E>
class initializer_list {
    const E* b;
    decltype(sizeof(0)) n;
};
}  // namespace std
struct Two {
    Two(std::initializer_list<int>);
    Two(std::initializer_list<long>);
};
struct One {
    One(std::initializer_list<int>);
    One(const One&) = default;
};
struct Wide {
    operator long long() const { return 1; }
};
struct Small {
    operator char() const { return 1; }
};
struct Flat {
    Flat(int);
};
struct Constant {
    constexpr operator long long() const { return 1; }
};
void lists(Wide w, Small c) {
    Two a{1.5f, 2};  // error
    Two b{1, 2};
    Two d{1L, 2L};
    Flat e{w};  // error
    Flat f{c};
    Flat g(w);
    constexpr Constant k{};
    Flat h{k};
    One i{w};  // error
    One j{c};
}
