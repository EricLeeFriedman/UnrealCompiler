// A list that makes one class by two constructors alike is no worse than one that makes a std::initializer_list of objects.
namespace std {
template <class T> class initializer_list { const T* b; decltype(sizeof 0) n; };
}
struct V { V(int); };
struct Two { Two(bool); Two(long); };
struct One { One(int); };
struct Exact { Exact(bool); Exact(int); };
struct TI { operator int() const; };
void f(Two); void f(std::initializer_list<V>);
void g(One); void g(std::initializer_list<V>);
void h(Exact); void h(std::initializer_list<V>);
void k(Two); void k(std::initializer_list<long>);
void l(Two); void l(std::initializer_list<Two>);
void m(Two&&); void m(const std::initializer_list<int>&);
void n(Two); void n(...);
struct Y { void f(Two); void f(std::initializer_list<V>); };
template <class T> concept Takes = requires(T t) { t.f({1}); };
void t(TI ti) {
    f({1});  // error
    m({ti});  // error
    g({1});
    h({1});
    k({1});
    l({1});  // error
    m({1});
    f({1, 2});
}
static_assert(!Takes<Y>);
