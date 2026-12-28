// Calls of a lambda or an object that takes no such arguments, and calls in decltype that no function takes.
struct Text { Text(const char*); };
struct Takes { void operator()(int); void operator()(const char*, int) const; };
struct ToFunction { operator auto() const { return +[](int) {}; } void operator()(Text); };
struct Unrelated {};
void lambdas(int n, Unrelated u) {
  auto one = [](int a) { return a; };
  one(1);
  one('c');
  one();  // error
  one(1, 2);  // error
  one("x");  // error
  one(u);  // error
  auto defaults = [](int a, int b = 2) { return a + b; };
  defaults(1);
  defaults();  // error
  auto text = [](Text) {};
  text("x");
  text(1);  // error
  const auto constant = [n] { return n; };
  constant();
  const auto changing = [n]() mutable { return ++n; };
  changing();  // error
  auto may_change = changing;
  may_change();
  volatile auto loose = one;
  loose(1);  // error
  auto rest = [](int, auto...) {};
  rest(1);
  rest(1, "x");
  rest();  // error
  auto variadic = [](int, ...) {};
  variadic(1, 2, "x");
  const auto pure = []() mutable { return 1; };
  int x = pure();
  const auto generic = [](auto) mutable { return 1; };
  generic(1);  // error
  volatile auto loud = [] { return 1; };
  loud();  // error
  struct { const decltype(pure) kept; } const holder = {pure};
  x = holder.kept();
  const auto captured = [x]() mutable { return ++x; };
  captured();  // error
  [](int& r) { r = 1; }(n);
  [](int& r) { r = 1; }(1);  // error
}
void objects(Takes t, const Takes c, Unrelated u) {
  t(1);
  t("x", 1);
  t(u);  // error
  c(1);  // error
  t(1, 2);  // error
}
int f(int);
template <class T> requires(sizeof(T) == 4) T g(T);
using Fine = decltype(f(1));
using Wrong = decltype(f("x"));  // error
using Constrained = decltype(g('c'));  // error
decltype(g(1.0f)) floating;
decltype(f(1, 2)) two;  // error
template <class T> using In = decltype(f(T()));
template <class T> concept Calls = requires(T v) { typename In<T>; };
static_assert(!Calls<Unrelated>);
struct Numbered { Numbered(int); };
extern "C++" __declspec(dllimport) Numbered imported;
extern "C" Numbered declared;
extern Numbered elsewhere;
extern "C++" { Numbered defined; }  // error
namespace inside { extern "C++" Numbered declared_too; }
