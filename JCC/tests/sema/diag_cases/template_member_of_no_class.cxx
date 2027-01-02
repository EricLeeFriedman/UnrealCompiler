// "T::x" of a type that has no such member, in what an instance's class is made with.
struct Held {
    struct base {};
    static const int n = 2;
    typedef int X;
};
template <class T> struct Base1 : T::base {  // error
};
Base1<int> b1;
template <class T> struct Base2 : T::base {};
Base2<Held> b2;
Base2<int>* b3;
template <class T> struct Bound {
    int a[T::n];  // error
};
Bound<int> c1;
template <class T> struct Bound2 { int a[T::n]; };
Bound2<Held> c2;
Bound2<int>* c3;
template <class T> struct Value { static constexpr int v = T::n; };  // error
int x1 = Value<int>::v;
template <class T> struct Value2 { static constexpr int v = T::n; };
Value2<int> unused_value;
int x2 = Value2<Held>::v;
template <class T> struct Made {
    typename T::X x;  // error
};
template struct Made<int>;
template <class T> struct Made2 { typename T::X x; };
template struct Made2<Held>;

class Hidden {
    template <class T> struct Inner {};
};
template <class T> struct UsesHidden {
    typename T::template Inner<int> x;  // error
};
UsesHidden<Hidden> h1;
struct Shown {
    template <class T> struct Inner {};
};
template <class T> struct UsesShown { typename T::template Inner<int> x; };
UsesShown<Shown> h2;
