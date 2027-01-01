// "V v(source, alloc);" where the first declaration of V is a friend's in another class template: a level deeper than its definition.
template <class I> class Walks { template <class T, class A> friend struct V; };
template <class T> struct Same { using type = T; };
template <class T> struct Alloc { Alloc(); template <class U> Alloc(const Alloc<U>&); };
template <class T, class A = Alloc<T>> struct V {
    using allocator_type = A;
    V();
    V(const V&);
    V(const V&, const typename Same<allocator_type>::type&);
    V(V&&, const typename Same<allocator_type>::type&, int);
    template <class I> V(I, I);
};
V<short> source;
V copy(source, Alloc<short>());
V converted(source, Alloc<int>());
V moved(static_cast<V<short>&&>(source), Alloc<short>(), 1);
static_assert(__is_same(decltype(copy), V<short>) && __is_same(decltype(converted), V<short>) && __is_same(decltype(moved), V<short>));
V neither(source, 1);  // error: no viable constructor or deduction guide for deduction of template arguments
