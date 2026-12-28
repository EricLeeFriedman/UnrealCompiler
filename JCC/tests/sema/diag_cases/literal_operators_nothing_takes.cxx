using size_t = decltype(sizeof(0));
int operator""_ll(unsigned long long);
int operator""_ld(long double);
int operator""_raw(const char*);
template <char... C> int operator""_tm() { return 1; }
int operator""_st(const char*, size_t);
int operator""_ws(const wchar_t*, size_t);
int operator""_ch(char);
int operator""_wc(wchar_t);
int a1 = 1_ll, a2 = 1.0_ld, a3 = 1_raw, a4 = 1.5_raw, a5 = 1_tm, a6 = "a"_st, a7 = L"a"_ws, a8 = 'c'_ch, a9 = L'c'_wc;
int b1 = 1.0_ll;  // error
int b2 = 1_ld;  // error
int b3 = "a"_ws;  // error
int b4 = "a"_ll;  // error
int b5 = 1_st;  // error
int b6 = 'c'_wc;  // error
int b7 = 'c'_ll;  // error
int b8 = "a"_raw;  // error
int b9 = 1_none;  // error
int c1 = "a"_none;  // error
int c2 = 'a'_none;  // error
void f() {
  int d1 = 1.0_ll;  // error
  1_ll;
  int d2 = "x"_ws;  // error
  int d3 = 'x'_wc;  // error
  int d4 = 1_none + 2;  // error
}
namespace n { int operator""_in(unsigned long long); inline namespace m { int operator""_im(const char*, size_t); } }
int e1 = 1_in;  // error
void g() { using namespace n; int x = 1_in; int y = "s"_im; }
void h() { using n::operator""_in; int x = 1_in; }
template <class T> int t() { return 1_ll + 1_raw; }
int e2 = t<int>();
int operator""_two(const char*);
template <char...> int operator""_two();
int e3 = 1_two;  // error
struct S { int m = 1_ll; int k = 1_none; };  // error
