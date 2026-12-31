// A constructor of a class template is checked with the arguments it is made for.
struct L { L(int*); };
struct Any { template<class T> Any(T); };
struct Plain { int a; };
template<class T> struct F { T t; F(int) : t(1) {} };    // error
void use() {
    F<L> bad(0);
    F<Any> fine(0);
    F<int> number(0);
    F<Plain> parts(0);
}
struct Needs { Needs(int); };
template<class T> struct Empty { T t; Empty() : t() {} };    // error
void empty() {
    Empty<Needs> bad;
    Empty<int> number;
    Empty<Plain> parts;
}
