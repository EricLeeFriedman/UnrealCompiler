#include <vector>
#include <map>
#include <unordered_set>
#include <memory>
#include <string>
#include <any>
#include <tuple>
#include <concepts>
#include <coroutine>
#include <exception>
#include <stdexcept>
#include <format>
extern "C" int printf(const char*, ...);
extern "C" void* malloc(decltype(sizeof 0)); extern "C" void free(void*);
static int live = 0;
template <class T> struct Arena { using value_type = T; Arena() = default; template <class U> Arena(const Arena<U>&) {} T* allocate(std::size_t n) { ++live; return static_cast<T*>(malloc(n * sizeof(T))); } void deallocate(T* p, std::size_t) { --live; free(p); } bool operator==(const Arena&) const = default; };
struct Noisy { std::string s; Noisy(std::string s) : s(std::move(s)) {} Noisy(const Noisy& o) : s(o.s + "'") {} Noisy(Noisy&& o) noexcept : s(std::move(o.s)) {} ~Noisy() { if (!s.empty()) printf("~%s ", s.c_str()); } };
template <std::integral T> constexpr T twice(T v) { return v + v; }
struct Gen { struct promise_type { int v; Gen get_return_object() { return Gen{std::coroutine_handle<promise_type>::from_promise(*this)}; } std::suspend_always initial_suspend() { return {}; } std::suspend_always final_suspend() noexcept { return {}; } std::suspend_always yield_value(int x) { v = x; return {}; } void return_void() {} void unhandled_exception() { std::rethrow_exception(std::current_exception()); } };
  std::coroutine_handle<promise_type> h; ~Gen() { h.destroy(); } bool next() { h.resume(); return !h.done(); } };
Gen fib(int n) { int a = 0, b = 1; while (n--) { co_yield a; std::tie(a, b) = std::tuple(b, a + b); } }
struct Boom : std::runtime_error { int code; Boom(int c) : std::runtime_error("boom " + std::to_string(c)), code(c) {} };
int main() {
  { std::vector<int, Arena<int>> v; for (int i = 0; i < 10; ++i) v.push_back(twice(i)); std::map<int, int, std::less<int>, Arena<std::pair<const int, int>>> m; m[v[3]] = v[4]; printf("%d %d %zu ", v.back(), m[6], v.size()); }
  printf("live %d\n", live);
  std::unordered_set<std::string> seen{"a", "b", "a", "c"}; printf("%zu %d\n", seen.size(), (int)seen.contains("b"));
  std::any x = 5; x = std::string("str"); if (auto* p = std::any_cast<std::string>(&x)) printf("%s ", p->c_str()); printf("%d\n", (int)x.has_value());
  try { std::vector<Noisy> ns; ns.reserve(1); ns.emplace_back("one"); ns.push_back(ns[0]); throw Boom(ns.size()); } catch (const Boom& b) { printf("| %s %d\n", b.what(), b.code); }
  auto t = std::tuple_cat(std::tuple(1, 2L), std::tuple<char>('x')); std::apply([](auto... a) { ((printf("%d;", (int)a)), ...); }, t);
  for (Gen g = fib(10); g.next();) printf("%d ", g.h.promise().v);
  printf("\n");
  return 0;
}
