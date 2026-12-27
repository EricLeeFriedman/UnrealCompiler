// A friend named as a template, partial specialization arguments, and using-declarations in class templates.
template <class T> struct Holder {};
struct Friends1 {
    friend class Holder;  // error
};
struct Friends2 {
    template <class T> friend struct Holder;
    friend struct Holder<int>;
};

template <class T, T V> struct Constant {};
template <class A, class B> struct Pair2 {};
template <class T, T V> struct Pair2<Constant<T, V>, Constant<T, V>{}> {};  // error
template <class T, T V> struct Both {};
template <class T> struct Both<T, T(0)> {};  // error
template <int V> struct Both<int, V> {};
template <class T> struct Both<T*, nullptr> {};  // error
template <class T, T V> struct Ordered {};
template <class T, T V> struct Ordered<T*, V> {};
template <class T, T... V> struct Packs {};
template <class T, T... V> struct Packs<T*, V...> {};

struct Base { int foo(); };
struct Unrelated { int foo(); };
namespace InnerNS { int foo(); }
struct Subclass : Base {};
template <class T> struct Derived : Base {
    using Base::foo;
    using InnerNS::foo;    // error
    using Base::bar;       // error
    using Unrelated::foo;  // error
    using Derived::foo;    // error
    using Subclass::foo;   // error
};
template <class T> struct Dependent : T {
    using Unrelated::foo;
    using T::bar;
};

template <class T, int N> struct Same {};
template <class T, int N> struct Same<T, N> {};  // error
template <class T, int N> struct Same<T*, N> {};
template <class T> concept Small = sizeof(T) < 4;
template <class T> struct Constrained {};
template <Small T> struct Constrained<T> {};
template <class T> requires Small<T> struct Constrained<T*> {};
struct Repeated : Base {
    using Base::foo;
    using Base::foo;  // error
};
struct ExplicitPointer {
    explicit operator int*() const;
};
struct ImplicitPointer : ExplicitPointer {
    operator char*() const;
};
void delete_through(ExplicitPointer a, ImplicitPointer b) {
    delete b;
    delete a;  // error
}
