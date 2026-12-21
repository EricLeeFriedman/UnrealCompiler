// Back-references to a class template instance that came earlier in the same name (the digit that stands
// for `V?$F@UX@@@`): in a function template's arguments, in a member of a class template, nested.
template <class T> struct F { void m(); bool n() const; };
struct X {};

// 1. A member-function pointer of F<X> and then a pointer to F<X>.
template <class P, class Q> __declspec(noinline) void apply1(P, Q) {}
// 2. The same, by reference.
template <class P, class Q> __declspec(noinline) void apply2(const P&, Q&) {}
// 3. A member function template of a class template, as the engine's TTupleBase::ApplyAfter has it.
template <class T> struct Tup {
  template <class P, class Q> __declspec(noinline) void go(P&&, Q&&) {}
};
// 4. Explicit template arguments: the instance as an argument, then in another.
template <class A, class B> __declspec(noinline) void two() {}
template <class A, class B, class C> __declspec(noinline) void three(A*, B&, C) {}
// 5. A class template instance holding the one below it several times.
template <class A, class B, class C> struct G {};
using G0 = G<int, int, int>;
using G1 = G<G0, G0, G0>;
using G2 = G<G1, G1, G1>;
__declspec(noinline) void deep(G2) {}

void use() {
  F<X> f; F<X>* pf = &f;
  apply1(&F<X>::m, pf);
  apply2(&F<X>::m, pf);
  apply2(&F<X>::n, pf);
  Tup<int> t; t.go(&F<X>::m, pf);
  Tup<F<X>> u; u.go(&F<X>::m, pf);
  two<F<X>, F<X>*>();
  two<F<X>*, F<X>&>();
  three<F<X>, F<X>, F<X>>(pf, f, f);
  deep(G2{});
}
