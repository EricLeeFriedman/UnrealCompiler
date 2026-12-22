template<class T>
using lambda = decltype([]() {});
template<class R, class F = lambda<R>>
void test() { }
void use_test() { test<int>(); test<char>(); }
