#include <ranges>
#include <string>
#include <string_view>
#include <vector>
#include <variant>
#include <functional>
#include <algorithm>
#include <compare>
#include <source_location>
#include <atomic>
#include <map>
#include <optional>
#include <utility>
extern "C" int printf(const char*, ...);
namespace rv = std::views;
struct Acc { int n = 0; int add(this Acc& self, int v) { self.n += v; return self.n; } int get() const { return n; } };
struct V { int major, minor; std::string tag; auto operator<=>(const V&) const = default; };
template <class D> struct Shape { int area() const { return static_cast<const D&>(*this).w() * static_cast<const D&>(*this).h(); } };
struct R : Shape<R> { int w() const { return 3; } int h() const { return 4; } };
template <class... S> struct overload : S... { using S::operator()...; };
int main() {
  std::string text = "alpha,beta,,gamma,delta";
  for (auto part : text | rv::split(',') | rv::filter([](auto&& r) { return !std::ranges::empty(r); }) | rv::transform([](auto&& r) { return std::string_view(r.begin(), r.end()); }) | rv::take(3)) printf("%.*s|", (int)part.size(), part.data());
  std::vector<std::vector<int>> vv{{1, 2}, {}, {3}, {4, 5, 6}};
  auto j = vv | rv::join | rv::transform([](int x) { return x * x; }) | rv::drop_while([](int x) { return x < 5; }) | std::ranges::to<std::vector<int>>();
  for (int x : j) printf("%d ", x);
  printf("\n");
  Acc a; a.add(3); a.add(4); std::function<int()> g = std::bind_front(&Acc::get, &a); auto mf = std::mem_fn(&Acc::get); auto r = std::ref(a); printf("%d %d %d %d\n", g(), mf(a), std::invoke(&Acc::n, a), r.get().n);
  V x{1, 2, "a"}, y{1, 2, "b"}; printf("%d %d %d\n", x < y, x == y, (x <=> y) < 0); std::map<V, int> m{{y, 2}, {x, 1}}; for (auto& [k, v] : m) printf("%s%d ", k.tag.c_str(), v);
  std::vector<int> p{1, 2, 3}, q{1, 2, 4}; printf("%d %d\n", (int)(std::lexicographical_compare_three_way(p.begin(), p.end(), q.begin(), q.end()) < 0), (int)(p < q));
  R rr; printf("%d ", rr.area());
  std::variant<int, std::string> u = "hi", w = 4;
  printf("%s\n", std::visit(overload{[](int i, int j) { return std::to_string(i + j); }, [](int i, const std::string& s) { return s + std::to_string(i); }, [](const std::string& s, int i) { return s + "!" + std::to_string(i); }, [](auto&& s, auto&& t) { return std::string("ss"); }}, u, w).c_str());
  auto loc = std::source_location::current(); printf("%u %s\n", loc.line(), loc.function_name()[0] ? "fn" : "none");
  std::atomic<long> at{5}; at.fetch_add(7); long e = 12; at.compare_exchange_strong(e, 20); printf("%ld %d\n", at.load(), (int)std::cmp_less(-1, 1u));
  for (auto [i, s] : rv::zip(rv::iota(0), rv::all(text) | rv::chunk_by(std::not_equal_to{}) | rv::take(4))) printf("%d%c ", i, *s.begin());
  return 0;
}
