// A call in a template's instance where no function of that name can take the arguments is an error, when no argument is
// of a class type (argument-dependent lookup could find more for one).
template <class Head, class... Tail>
void recurse_until_fail(const Head&, const Tail&... tail) {
    recurse_until_fail(tail...);  // error
}
void use() { recurse_until_fail(1.0, "a"); }

struct S {};
void adl_found(S) {}
template <class T> void with_class(T t) { adl_found(t); }
void use2() { with_class(S()); }
