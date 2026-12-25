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
