// flags: -Wmove -Wformat-security -Wchar-subscripts -Wbool-operation -Wdelete-incomplete
namespace std { template<class T> struct remove_ref { using type = T; }; template<class T> struct remove_ref<T&> { using type = T; };
template<class T> typename remove_ref<T>::type&& move(T&& t) { return static_cast<typename remove_ref<T>::type&&>(t); } }
extern "C" int printf(const char*, ...);
struct S { S(); S(const S&); S(S&&); };
struct Hidden;
S moved_local() { S s; return std::move(s); }  // error
S moved_parameter(S s) { return std::move(s); }  // error
S moved_temporary() { return std::move(S()); }  // error
void initialised_by_a_moved_temporary() { S s = std::move(S()); }  // error
void shown(const char* s) { printf(s); }  // error
void shown_buffer() { char b[4] = {}; printf(b); }  // error
void shown_local() { const char* p = "x"; printf(p); }  // error
int at(int* a, char c) { return a[c]; }  // error
bool not_a_bool(bool b) { return ~b; }  // error
void destroy(Hidden* h) { delete h; }  // error
void take(S);
void take_over(S&&);
void as_arguments() { take(std::move(S())); }  // error
void as_an_rvalue_argument() { take_over(std::move(S())); }  // error
void in_parentheses() { S a(std::move(S())); }  // error
void in_braces() { S b{std::move(S())}; }  // error
struct Holds { S s; Holds() : s(std::move(S())) {} };  // error
struct T { T& operator=(T&&); };
void assigned(T& t) { t = std::move(T()); }  // error
void destroy_void(void* v) { delete v; }  // error
struct Format { const char* m; };
const char* made();
void shown_member(const Format& f) { printf(f.m); }  // error
void shown_result() { printf(made()); }  // error
void negative(int* a) { const char k = -1; a[k] = 0; }  // error
template<class U> void deduced(U&&) {}
template<class U> void by_value(U) {}
struct Takes { Takes(S&&); void operator<<(S&&); };
struct Pair { int a; S s; };
void given_to_a_template() { deduced(std::move(S())); }  // error
void given_by_value_to_a_template() { by_value(std::move(S())); }  // error
void given_to_a_constructor() { Takes t(std::move(S())); }  // error
void given_to_an_operator(Takes& t) { t << std::move(S()); }  // error
void item_of_an_aggregate() { Pair p{1, std::move(S())}; }  // error
void item_of_an_array() { S a[1] = {std::move(S())}; }  // error
void captured() { auto l = [z = std::move(S())] {}; l(); }  // error
void thrown() { throw std::move(S()); }  // error
S global_of_a_moved_temporary = std::move(S());  // error
