// flags: -Wvexing-parse
struct S { S(); S(int); };
struct T {};
template<class U> void in_template() { U u(); }  // error
template<class U> void also_in_template() { void helper(); }
S outside();
struct M { S member(); void body() { S inside(); } };  // error
void free_function(int n) {
  int a();  // error
  S b();  // error
  S c(S());  // error
  int d(int(n));  // error
  T t(T());  // error
  int *p();  // error
  int &r();
  void v();
  extern int declared();
  S k{};
  S made(1);
  S h() noexcept;
  S (*pointer)();
  auto trailing() -> int;
  S of_a_type(T);
  if (false) { S dead(); }  // error
  (void)sizeof([] { S in(); });  // error
}
#define DECLARE(x) S x()
void of_a_macro() { DECLARE(y); }  // error
