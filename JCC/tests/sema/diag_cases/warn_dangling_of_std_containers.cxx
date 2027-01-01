// flags: -Werror -Wdangling -Wreturn-stack-address
// What points into a string or container of the standard library that is gone before it, as clang infers it.
namespace std {
template <class C> struct basic_string_view { basic_string_view(); basic_string_view(const C*); const C* data() const; };
template <class C> struct basic_string { basic_string(); basic_string(const C*); ~basic_string(); const C* c_str() const; const C* data() const; operator basic_string_view<C>() const; };
using string = basic_string<char>; using string_view = basic_string_view<char>;
template <class T> struct vector { ~vector(); vector(); T* data(); T& front(); T* begin(); };
}
std::string ms(); std::vector<int> mv();
void f() {
    std::string_view a = ms();  // error
    std::string_view b{ms()};
    const char* c = ms().c_str();  // error
    const char* d = ms().data();  // error
    int* e = mv().data();  // error
    int& g = mv().front();  // error
    int* h = mv().begin();  // error
    std::string_view i; i = ms();  // error
    const char* j; j = ms().c_str();  // error
}
std::string_view r1() { std::string s; return s; }  // error
const char* r2() { std::string s; return s.c_str(); }  // error
std::string_view r3() { return ms(); }  // error
int* r4() { std::vector<int> v; return v.data(); }  // error
void g(const std::string& s) { std::string_view k = s; std::string keep = ms(); std::string_view m = keep; const std::string& z = ms(); std::string_view n = z; }
