// "M m{ {1, 1L}, {2, 2L} };": a list of lists of two types tells no parameter anything, though a guide or a constructor takes a
// std::initializer_list. Lists of one type are left alone.
namespace std {
template<class T> struct initializer_list { const T* first; unsigned long long count; };
}
template<class K, class V> struct P { K k; V v; };
template<class K, class V> struct M {
    M(std::initializer_list<P<const K, V>>);
    M(const M&);
};
template<class K, class V> M(std::initializer_list<P<const K, V>>) -> M<K, V>;
template<class T> struct W { W(std::initializer_list<T>); };
void f() {
    M m{ {1, 1L}, {2, 2L} };      // error
    M<int, long> given{ {1, 1L} };
    W w{1, 2, 3};
}
