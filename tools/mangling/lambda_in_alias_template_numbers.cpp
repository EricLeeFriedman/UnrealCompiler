using C0 = decltype([](int) {});
template<class T> using L1 = decltype([]() {});
template<class T> using L2 = decltype([](T) {});
template<class R, class F = L1<R>> void t1() {}
template<class R, class F = L2<R>> void t2() {}
using C3 = decltype([](char) {});
void use() {
  t1<int>();
  t2<int>();
  t1<char>();
  t2<char>();
  t1<int>();
  C0 a; C3 b;
}
template<class F> void sink(F) {}
void use2() { sink(C0{}); sink(C3{}); sink(L1<double>{}); sink(L1<int>{}); }
