#include <vector>
#include <deque>
#include <list>
#include <queue>
#include <stack>
#include <map>
#include <string>
#include <algorithm>
#include <ranges>
#include <memory>
extern "C" int printf(const char*, ...);
struct Shape { virtual ~Shape() = default; virtual int area() const = 0; virtual std::string name() const { return "shape"; } };
struct Rect : Shape { int w, h; Rect(int w, int h) : w(w), h(h) {} int area() const override { return w * h; } std::string name() const override { return "rect"; } };
struct Sq : Rect { Sq(int s) : Rect(s, s) {} std::string name() const override { return "sq:" + Rect::name(); } };
struct Job { int pri; std::string what; friend auto operator<=>(const Job&, const Job&) = default; };
int main() {
  std::vector<std::unique_ptr<Shape>> v; v.emplace_back(new Rect(2, 3)); v.push_back(std::make_unique<Sq>(4)); v.emplace_back(new Sq(1));
  std::ranges::sort(v, [](auto& a, auto& b) { return a->area() < b->area(); });
  for (auto& s : v) printf("%s=%d ", s->name().c_str(), s->area());
  printf("\n");
  std::priority_queue<Job> q; q.push({3, "c"}); q.emplace(5, "a"); q.push({3, "d"}); q.emplace(1, "z");
  while (!q.empty()) { printf("%d%s ", q.top().pri, q.top().what.c_str()); q.pop(); }
  std::deque<int> d; for (int i = 0; i < 20; ++i) i % 2 ? d.push_front(i) : d.push_back(i); std::erase_if(d, [](int x) { return x % 3 == 0; });
  std::list<int> l(d.begin(), d.end()); l.sort(); l.unique(); l.reverse(); std::stack<int> st; for (int x : l | std::views::take(5)) st.push(x);
  printf("\n%zu %zu %d %d\n", d.size(), l.size(), st.top(), d.front());
  std::map<std::string, std::vector<int>> m; for (int i = 0; i < 9; ++i) m[std::string(1, 'a' + i % 3)].push_back(i * i);
  if (auto it = m.find("b"); it != m.end()) { for (int x : it->second) printf("%d ", x); }
  auto node = m.extract("a"); node.key() = "z"; m.insert(std::move(node)); for (auto& [k, x] : m) printf("%s%zu", k.c_str(), x.size()); printf("\n");
  return 0;
}
