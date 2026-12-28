struct NC { NC(); NC(const NC&) = delete; };
struct DN : NC {};
NC sliced_back() { return DN(); }                       // error
signed char bytes[] = u8"x";                            // error
template <class T> struct V { typedef T vt; int m; };
int member_type(V<int> d) { return d.vt; }              // error
int member_type_through(V<int>* d) { return d->m; }
auto itself() { return itself(); }                      // error
auto down(int n) { if (n) return 1; return down(n - 1); }
auto looped(int n) { for (;;) { if (n) return n; n = looped(n - 1); } }
auto typed(int n) -> int { return typed(n - 1); }
struct B {};
struct S : B { S() : B(), B() {} };                     // error
void v();
void from_void() { auto x = v(); }                      // error
void pointer_from_void() { auto* x = v(); }             // error
auto& bound_to_void = v();                              // error
int i();
void from_int() { auto x = i(); const auto& y = i(); (void)x; (void)y; }
struct T {};
typedef int T;                                          // error
struct U {};
typedef U U;
typedef struct W W;
struct W {};
struct Bits { static int b : 3; int c : 3; };           // error
enum { E0 };
void enumerator_address() { (void)&E0; }                // error
void empty_list() { auto x = {}; }                      // error
void empty_braces() { auto y{}; }                       // error
struct Never;
void throws_pointer(Never* p) { throw p; }              // error
void throws_object(Never& p) { throw p; }               // error
struct Known {};
void throws_fine(Known* k, void* a) { if (k) throw k; throw a; }
namespace literals { struct Text { const char* p; }; Text operator""_t(const char* p, unsigned long long); }
template <class T> struct Two { T a, b; };
template <class T> Two(T, T) -> Two<T>;
template <class T> T same(T);
void literals_of_a_block() {
    {
        using namespace literals;
        Two a{"x"_t, "y"_t};
        auto b = same(a);
        auto c = same("z"_t);
        (void)b;
        (void)c;
    }
}
