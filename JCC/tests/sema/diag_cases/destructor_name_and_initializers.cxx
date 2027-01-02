struct foo {};
struct bar {};
struct derived : foo {};
typedef foo also;
void ends(foo& f, derived& d, foo* p) {
    f.~foo();
    f.~also();
    f.~bar(); // error
    p->~bar(); // error
    d.~foo(); // error
}
struct later;
void gone(later* p) { p->~later(); } // error

struct held {
    int& i;
    int j;
    void f() {
        int held::* ok = &held::j;
        auto bad = &held::i; // error
    }
};
template<class T> struct base {};
struct made : base<int> {
    made() : typename base<int>() {} // error
};
template<class T>
struct kept {
    mutable T x; // error
};
kept<const int> k; // error
