// flags: --ir --check-sources
// A constructor's member initializers are read in an instance: "T()", a base or member named with "()", and what is
// wrong in a constructor a member initializer calls.
struct Dis { Dis() = delete; };
struct H : Dis {};
struct Fine {};
template <class A> struct Based : A { int v; Based() : A(), v(0) {} }; // error
template <class A> struct Held { A a; int v; Held() : a(), v(0) {} }; // error
struct Tag {};
template <class A> struct Pair {
    A a;
    template <class U> Pair(Tag, U u) : a() { (void)u; } // error
};
template <class A> struct Holder { Pair<A> p; Holder() : p(Tag{}, 0) {} };
struct Plain : H { template <class U> Plain(U) : H() {} }; // error
void use() {
    Based<Fine> ok1;
    Held<Fine> ok2;
    Holder<Fine> ok3;
    Based<H> bad1;
    Held<H> bad2;
    Holder<H> bad3;
    Plain bad4(1);
}
