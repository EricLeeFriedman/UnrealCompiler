// "std::initializer_list x = {...}" deduces the element from the list, which its copy takes (clang 20; a clang 18 refuses it).
namespace std {
template <class E> struct initializer_list {
    const E* first;
    const E* last;
    constexpr initializer_list() noexcept : first(nullptr), last(nullptr) {}
    constexpr const E* begin() const { return first; }
    constexpr const E* end() const { return last; }
};
}
template <class A, class B> constexpr bool same = false;
template <class A> constexpr bool same<A, A> = true;
std::initializer_list one = {1, 2, 3, 4, 5};
static_assert(same<decltype(one), std::initializer_list<int>>);
void f() {
    std::initializer_list two = {"a", "bc"};
    static_assert(same<decltype(two), std::initializer_list<const char*>>);
    const std::initializer_list three{1.5};
    static_assert(same<decltype(three), const std::initializer_list<double>>);
    for (int v : std::initializer_list{7, 8}) (void)v;
    auto lists = std::initializer_list{one, one};
    static_assert(same<decltype(lists), std::initializer_list<std::initializer_list<int>>>);
    std::initializer_list mixed = {1, 2.0}; // error
}
