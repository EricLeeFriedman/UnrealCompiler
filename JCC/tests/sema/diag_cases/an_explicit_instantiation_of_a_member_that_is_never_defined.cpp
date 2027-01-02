// "template void S::m(double);" of a member template with no body, and a static data member with no definition.
struct S {
    template <class T> void m(T);
    template <class T> void n(T) {}
};
template void S::m(double); // error
template void S::n(double);
template <class T> struct V {
    static int x;
    static int y;
    static constexpr int c = 1;
    static inline int i;
};
template <class T> int V<T>::y;
template int V<int>::x; // error
template int V<int>::y;
template const int V<int>::c;
template int V<int>::i;
extern template int V<char>::x;
