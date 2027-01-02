#include <variant>
#include <optional>
#include <string_view>
#include <array>
#include <tuple>
#include <utility>
extern "C" int printf(const char*, ...);
template <class... F> struct over : F... { using F::operator()...; };
struct Sq { int a; }; struct Ci { double r; }; struct Tx { std::string_view s; };
using Shape = std::variant<Sq, Ci, Tx>;
std::optional<int> half(int v) { if (v % 2) return std::nullopt; return v / 2; }
int main() {
  std::array<Shape, 4> all{Sq{3}, Ci{2.0}, Tx{"hello"}, Sq{5}};
  double sum = 0;
  for (const auto& s : all) sum += std::visit(over{[](const Sq& q) { return q.a * q.a * 1.0; }, [](Ci c) { return 3.0 * c.r * c.r; }, [](auto t) { return double(t.s.size()); }}, s);
  printf("%d\n", (int)sum);
  for (int v : {8, 7, 12}) { auto r = half(v).and_then(half).transform([](int x) { return x * 10; }).value_or(-1); printf("%d ", r); }
  auto t = std::make_tuple(1, 2.5, 'c');
  std::apply([](auto&&... xs) { ((printf("%d,", (int)xs)), ...); }, t);
  auto [a, b] = std::pair{std::tuple_size_v<decltype(t)>, std::get<double>(t)};
  printf("%d %d %zu\n", (int)a, (int)(b * 10), std::string_view("abcdef").substr(2, 3).find('d'));
  printf("%d %d\n", (int)all[2].index(), std::holds_alternative<Sq>(all[3]) ? std::get_if<Sq>(&all[3])->a : 0);
  return 0;
}
