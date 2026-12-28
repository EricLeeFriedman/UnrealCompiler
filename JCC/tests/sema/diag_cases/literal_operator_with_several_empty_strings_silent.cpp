// A literal operator may be written with more than one empty string, CWG 1473: they are joined
// (g++.dg/cpp0x/pr60209.C).
void operator"" "" _x(unsigned long long);
void operator"" "" "" _y(unsigned long long);
void operator"" ""_w(unsigned long long);
void operator"" ""_v ""(unsigned long long);
int main() {}
