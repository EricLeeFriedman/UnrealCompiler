// Valid code that no error is given for.
namespace std { template <class T> struct tuple_size; template <unsigned long long I, class T> struct tuple_element; enum class align_val_t : unsigned long long {}; }
// A member "get" that is no template of an index leaves a structured binding to the free function.
struct J { int a = 7; template <class T> T get() { return T(a); } int get(int) { return 3; } struct In {}; };
template <unsigned long long I> int get(const J& j) { return j.a * 10 + (int)I; }
template <> struct std::tuple_size<J> { static constexpr unsigned long long value = 2; };
template <unsigned long long I> struct std::tuple_element<I, J> { using type = int; };
int f1() { auto [a, b] = J{}; return a + b; }
// An object aligned more than the allocator aligns is made by the operator new that is told the alignment.
struct Arg {} arg;
struct alignas(64) Wide { void* operator new(unsigned long long, Arg) = delete; void* operator new(unsigned long long, std::align_val_t, Arg); };
Wide* f2() { return new (arg) Wide; }
struct Narrow { void* operator new(unsigned long long, Arg) = delete; };
Narrow* f3() { return new (arg) Narrow; }  // error
typedef char char16 __attribute__((__vector_size__(16)));
typedef long long longlong16 __attribute__((__vector_size__(16)));
struct C { operator char16(); }; struct L { operator longlong16(); };
void f(bool b, C c, L l, char16 v, longlong16 w) {
 (void)(b ? c : l);
 (void)(b ? c : w);
 (void)(b ? c : v);
}
