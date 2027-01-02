#include <format>
#include <string>
#include <vector>
#include <chrono>
#include <ranges>
#include <functional>
#include <memory>
#include <algorithm>
#include <optional>
extern "C" int printf(const char*, ...);
struct Pt { int x, y; };
template <> struct std::formatter<Pt> : std::formatter<std::string_view> { auto format(const Pt& p, auto& ctx) const { return std::format_to(ctx.out(), "({},{})", p.x, p.y); } };
struct Tree { int v; std::unique_ptr<Tree> l, r; };
void insert(std::unique_ptr<Tree>& t, int v) { if (!t) { t = std::make_unique<Tree>(Tree{v, nullptr, nullptr}); return; } insert(v < t->v ? t->l : t->r, v); }
void walk(const Tree* t, const std::function<void(int)>& f) { if (!t) return; walk(t->l.get(), f); f(t->v); walk(t->r.get(), f); }
struct Obs : std::enable_shared_from_this<Obs> { int id = 7; std::shared_ptr<Obs> self() { return shared_from_this(); } };
int main() {
  std::vector<int> v{5, 2, 8, 1, 9, 3};
  std::unique_ptr<Tree> root; for (int x : v) insert(root, x); std::string out; walk(root.get(), [&](int x) { out += std::format("{:02}", x); }); printf("%s\n", out.c_str());
  printf("%s\n", std::format("{} {:>5}| {:x} {} {} {}", Pt{1, 2}, "ab", 255u, true, 'c', std::string("s")).c_str());
  printf("%s\n", std::format("{:+d} {:#o} {:08b} {:^7}|{}", 42, 8, 5, -3, 1234567890123LL).c_str());
  auto o = std::make_shared<Obs>(); auto o2 = o->self(); printf("%ld %d\n", o.use_count(), o2->id);
  std::ranges::stable_partition(v, [](int x) { return x % 2; }); for (int x : v) printf("%d", x);
  auto it = std::ranges::adjacent_find(v, std::greater{}); printf(" %d ", it != v.end() ? *it : -1);
  auto [mn, mx] = std::ranges::minmax_element(v); printf("%d %d\n", *mn, *mx);
  std::optional<std::vector<std::string>> words = std::vector<std::string>{"x", "yy"}; printf("%zu %zu\n", words->size(), words.transform([](auto& w) { return w.back(); }).value_or("none").size());
  return 0;
}
