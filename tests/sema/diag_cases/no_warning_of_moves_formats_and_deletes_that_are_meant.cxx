// flags: -Wmove -Wformat-security -Wchar-subscripts -Wbool-operation -Wdelete-incomplete
namespace std { template<class T> struct remove_ref { using type = T; }; template<class T> struct remove_ref<T&> { using type = T; };
template<class T> typename remove_ref<T>::type&& move(T&& t) { return static_cast<typename remove_ref<T>::type&&>(t); } }
extern "C" int printf(const char*, ...);
struct S { S(); S(const S&); S(S&&); };
struct Base { Base(); Base(Base&&); };
struct Derived : Base {};
struct Later;
struct Member { S s; S take() { return std::move(s); } };
S global;
S moved_global() { return std::move(global); }
S moved_reference(S& s) { return std::move(s); }
S moved_rvalue_reference(S&& s) { return std::move(s); }
S& moved_lvalue(S& s) { S& r = s; return r; }
Base sliced(Derived d) { return std::move(d); }
int moved_number(int x) { return std::move(x); }
S taken(S s) { S other = std::move(s); return other; }
void literal() { printf("x"); printf(true ? "a" : "b"); const char* const c = "x"; printf(c); const char a[] = "x"; printf(a); }
void with_arguments(const char* f) { printf(f, 1); }
int at(int* a, signed char s, unsigned char u) { return a[s] + a[u] + a['a']; }
struct Indexed { int operator[](char) const; };
int own(const Indexed& i, char c) { return i[c]; }
int number(int x, bool b) { return ~x + ~(b ? 1 : 0); }
void destroy(Later* l, void* v) { delete l; }
struct Later { int x; };
void constant_index(int* a) { constexpr char kc = 3; const char lk = 2; a[(char)3] = a[kc] + a[lk] + a['a' + 1]; }
void look(const S&);
void looked_at() { look(std::move(S())); const S& r = std::move(S()); }
__attribute__((format_arg(1))) const char* translated(const char*);
void shown_translated() { printf(translated("x")); }
constexpr const char* literal_from() { return "x"; }
void shown_constexpr() { printf(literal_from()); }
template<class U> void seen(const U&) {}
struct Looks { Looks(const S&); void operator<<(const S&); };
void not_built_in_place(Looks& l) { seen(std::move(S())); Looks k(std::move(S())); l << std::move(S()); }
void moved_local_into_places(S s, Looks& l) { auto f = [z = std::move(s)] {}; f(); throw std::move(s); }
