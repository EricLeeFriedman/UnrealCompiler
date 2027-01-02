#include <vector>
#include <ranges>
#include <algorithm>
#include <numeric>
#include <string>
#include <functional>
extern "C" int printf(const char*, ...);
struct P { std::string name; int age; int score; };
int main() {
  std::vector<P> ps{{"ann", 30, 70}, {"bob", 20, 90}, {"cat", 40, 80}, {"dan", 25, 60}};
  std::ranges::sort(ps, std::greater{}, &P::score);
  for (auto&& n : ps | std::views::filter([](const P& p) { return p.age > 22; }) | std::views::transform(&P::name) | std::views::take(2) | std::views::reverse) printf("%s ", n.c_str());
  auto ages = ps | std::views::transform(&P::age);
  printf("\n%d\n", std::accumulate(ages.begin(), ages.end(), 0));
  for (auto [i, v] : std::views::zip(std::views::iota(1), ps | std::views::transform(&P::name)) | std::views::drop(1)) printf("%d:%s ", i, v.c_str());
  printf("\n%d %d\n", std::ranges::max(ps, {}, &P::age).age, (int)std::ranges::count_if(ps, [](int s) { return s >= 70; }, &P::score));
  std::function<int(int)> f = [](int x) { return x + 1; }; auto g = std::bind_front(std::plus<>{}, 10);
  for (auto c : std::views::iota(0, 10) | std::views::chunk_by([](int a, int b) { return b % 4 != 0; })) { printf("[%d %d]", f(*c.begin()), g((int)std::ranges::distance(c))); }
  printf("\n");
  return 0;
}
