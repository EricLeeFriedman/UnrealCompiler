#include <memory>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
#include <string>
#include <stdexcept>
extern "C" int printf(const char*, ...);
struct Del { void operator()(int* p) const { printf("del %d;", *p); delete p; } };
struct N { std::string s; std::shared_ptr<N> next; ~N() { printf("~%s;", s.c_str()); } };
struct H { size_t operator()(const std::pair<int,int>& p) const { return p.first * 31 + p.second; } };
int thrower(int v) { std::vector<std::unique_ptr<N>> keep; keep.push_back(std::make_unique<N>(N{"tmp"})); if (v > 2) throw std::out_of_range("too big"); return v; }
int main() {
  { std::unique_ptr<int, Del> u(new int(5)); auto a = std::make_shared<N>(); a->s = "a"; a->next = std::make_shared<N>(); a->next->s = "b"; std::shared_ptr<std::string> alias(a, &a->next->s); printf("%ld %s;", a.use_count(), alias->c_str()); std::weak_ptr<N> w = a; a.reset(); printf("%d;", (int)w.expired()); }
  printf("\n");
  std::unordered_map<std::pair<int,int>, std::vector<int>, H> m; for (int i = 0; i < 10; ++i) m[{i % 3, i % 2}].push_back(i);
  std::map<int, std::set<std::string>, std::greater<int>> o; for (auto& [k, v] : m) o[(int)v.size()].insert(std::to_string(k.first) + "/" + std::to_string(k.second));
  for (const auto& [n, s] : o) { printf("%d:", n); for (auto& x : s) printf("%s ", x.c_str()); }
  printf("\n");
  for (int v : {1, 3}) { try { printf("%d ", thrower(v)); } catch (const std::exception& e) { printf("%s ", e.what()); } }
  printf("\n");
  return 0;
}
