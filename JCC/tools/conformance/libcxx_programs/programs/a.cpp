#include <vector>
#include <algorithm>
#include <string>
#include <map>
extern "C" int printf(const char*, ...);
int main() { std::vector<std::string> v{"bb", "a", "ccc"}; std::ranges::sort(v, {}, &std::string::size); std::map<std::string, int> m; for (auto& s : v) m[s] += (int)s.size(); for (auto& [k, n] : m) printf("%s %d ", k.c_str(), n); printf("\n"); return 0; }
