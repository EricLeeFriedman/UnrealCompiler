#include <map>
#include <set>
#include <vector>
#include <array>
#include <optional>
#include <tuple>
#include <string>
#include <queue>
#include <functional>
#include <algorithm>
#include <ranges>
#include <numeric>
#include <utility>
#include <iterator>
#include <memory>
#include <stdexcept>
extern "C" int printf(const char*, ...);
struct Employee { std::string name; int dept; double pay; };
struct ByName { using is_transparent = void; bool operator()(const Employee& a, const Employee& b) const { return a.name < b.name; } bool operator()(const Employee& a, std::string_view b) const { return a.name < b; } bool operator()(std::string_view a, const Employee& b) const { return a < b.name; } };
struct Res { Res(int i) : i(i) { printf("+%d ", i); if (i == 2) throw std::runtime_error("no two"); } ~Res() { printf("-%d ", i); } int i; };
struct Holder { Res a{1}; Res b; Holder(int v) : b(v) {} };
int main() {
  std::set<Employee, ByName> es{{"kim", 1, 10.5}, {"lee", 2, 20}, {"al", 1, 30}, {"zed", 2, 5}};
  if (auto it = es.find(std::string_view("lee")); it != es.end()) printf("%d ", (int)it->pay);
  std::map<int, std::vector<const Employee*>> by; for (const auto& e : es) by[e.dept].push_back(&e);
  for (const auto& [d, v] : by) { double t = std::transform_reduce(v.begin(), v.end(), 0.0, std::plus<>{}, [](auto* p) { return p->pay; }); printf("%d:%d:%s ", d, (int)t, (*std::ranges::max_element(v, {}, [](auto* p) { return p->pay; }))->name.c_str()); }
  printf("\n");
  for (auto k : by | std::views::keys) printf("%d", k); auto m2 = std::views::zip(std::vector{3, 1, 2}, std::vector{'c', 'a', 'b'}) | std::ranges::to<std::map<int, char>>(); for (char c : m2 | std::views::values) printf("%c", c); printf("\n");
  auto cmp = [](const std::pair<int, std::string>& a, const std::pair<int, std::string>& b) { return a.first > b.first; };
  std::priority_queue<std::pair<int, std::string>, std::vector<std::pair<int, std::string>>, decltype(cmp)> q(cmp); q.emplace(5, "e"); q.emplace(1, "a"); q.emplace(3, "c"); while (!q.empty()) { printf("%s", q.top().second.c_str()); q.pop(); }
  std::vector w{5, 1, 4, 2, 3, 9, 7}; std::ranges::partial_sort(w, w.begin() + 3); printf(" %d%d%d %d ", w[0], w[1], w[2], (int)std::ranges::distance(w.begin(), std::ranges::lower_bound(w, 4)));
  std::array<int, 3> x{1, 2, 3}, y{4, 5, 6}; std::swap(x, y); int old = std::exchange(x[0], 100); printf("%d %d %d %d\n", x[0], y[0], old, std::accumulate(x.begin(), x.end(), 0, [](int a, int b) { return a * 10 + b; }));
  std::optional o{std::pair{1, std::string("one")}}; std::tuple tt{1, 'a', 2.0}; auto [t1, t2, t3] = tt; printf("%s %d%c%d\n", o->second.c_str(), t1, t2, (int)t3);
  std::function<int(int)> fact = [&fact](int n) { return n <= 1 ? 1 : n * fact(n - 1); }; printf("%d\n", fact(6));
  try { Holder h(2); } catch (std::exception& e) { printf("| %s\n", e.what()); }
  { auto v = std::vector<std::shared_ptr<Res>>{}; v.push_back(std::make_shared<Res>(7)); v.push_back(std::make_shared<Res>(8)); auto copy = v; v.clear(); printf("(%ld) ", copy[0].use_count()); }
  std::vector<int> out; std::ranges::copy(std::views::iota(1, 6) | std::views::filter([](int i) { return i % 2; }), std::back_inserter(out)); printf("\n%zu %d\n", out.size(), out.back());
  return 0;
}
