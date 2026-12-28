// Operands that are no expression of a type fail a template's substitution: the other overload is called.
template <class T> T&& create();
template <class T, class U, class = decltype(create<T>() = create<U>())> char assign_test(int);
template <class, class> double assign_test(...);
struct A { void f(); void h(int); void h(); typedef int g; static void s(); };
template <class T> decltype(T::f) member_test();
template <class T> void member_test();
template <class T> decltype(T::g) type_test();
template <class T> void type_test();
template <class T> decltype(T::h) overloaded_test();
template <class T> void overloaded_test();
template <int N> struct Count { typedef int type; };
template <class... T> auto size_test(T... args) -> typename Count<sizeof...(args)>::type { return 0; }
void use() {
    assign_test<int, int>(0);
    assign_test<int[2], int[2]>(0);
    member_test<A>();
    type_test<A>();
    overloaded_test<A>();
    size_test(1, 2);
}
