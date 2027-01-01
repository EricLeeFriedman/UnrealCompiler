// "decltype(v)::value_type" written without typename is a type for a template's type parameter, also where that type is an empty class.
template <class A, class B> constexpr bool same = __is_same(A, B);
template <class T> struct Box { T* at; };
template <class T> int size_of();
struct Tag {}; struct Full { int n; };
template <class T> struct V { using value_type = T; struct Inner {}; V(int, const T&); };
void f(Tag t) {
    V vec(1, Tag{});
    V<Full> full(1, Full{2});
    static_assert(same<decltype(vec)::value_type, Tag>);
    static_assert(same<Tag, decltype(vec)::value_type>);
    static_assert(same<decltype(full)::value_type, Full>);
    static_assert(!same<decltype(vec)::Inner, Tag>);
    Box<decltype(vec)::value_type> b = {&t};
    size_of<decltype(vec)::value_type>();
    static_assert(same<decltype(b), Box<Tag>>);
}
void wrong() {
    V<Tag> vec(1, Tag{});
    static_assert(same<decltype(vec)::value_type, Full>);  // error
}
