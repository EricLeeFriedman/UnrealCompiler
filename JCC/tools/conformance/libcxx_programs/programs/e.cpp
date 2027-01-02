#include <charconv>
#include <string_view>
#include <chrono>
#include <array>
#include <bitset>
#include <span>
#include <optional>
#include <expected>
#include <numeric>
#include <algorithm>
extern "C" int printf(const char*, ...);
enum class Err { empty, bad };
std::expected<int, Err> parse(std::string_view s) {
  if (s.empty()) return std::unexpected(Err::empty);
  int v = 0; auto [p, ec] = std::from_chars(s.data(), s.data() + s.size(), v, 10);
  if (ec != std::errc{} || p != s.data() + s.size()) return std::unexpected(Err::bad);
  return v;
}
int sum(std::span<const int> s) { return std::reduce(s.begin(), s.end()); }
int main() {
  for (std::string_view t : {"12", "", "9x", "-7"}) { auto r = parse(t).transform([](int v) { return v * 2; }); if (r) printf("%d ", *r); else printf("e%d ", (int)r.error()); }
  using namespace std::chrono_literals;
  auto d = 2h + 15min + 30s; printf("\n%lld %lld\n", (long long)std::chrono::duration_cast<std::chrono::seconds>(d).count(), (long long)std::chrono::floor<std::chrono::hours>(d).count());
  std::chrono::year_month_day ymd{std::chrono::year{2026} / 3 / 14}; std::chrono::sys_days sd = ymd; sd += std::chrono::days{40}; std::chrono::year_month_day n{sd};
  printf("%d %u %u %u\n", (int)n.year(), (unsigned)n.month(), (unsigned)n.day(), std::chrono::weekday{sd}.c_encoding());
  std::bitset<12> b(0xabc); b.flip(0); printf("%zu %lu %d\n", b.count(), b.to_ulong(), (int)b.test(3));
  std::array<int, 7> a{4, 1, 6, 2, 7, 3, 5}; std::ranges::nth_element(a, a.begin() + 3); printf("%d ", a[3]); std::ranges::sort(a); auto [lo, hi] = std::ranges::minmax(a); printf("%d %d %d\n", lo, hi, sum(a));
  std::array<int, 7> c{}; std::partial_sum(a.begin(), a.end(), c.begin()); std::ranges::rotate(c, c.begin() + 2); for (int v : c) printf("%d,", v); printf("%d\n", sum(std::span(c).subspan(1, 3)));
  return 0;
}
