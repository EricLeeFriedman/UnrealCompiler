// Small slips of typing that must be said on their own line: a second type, a name left out, "." for ";".
using int32 = int;
struct V { int m; void Add(int); void Emplace(int); };
void two_types(V int x);  // error
struct Members { V int m; };  // error
unsigned long int allowed_long;
long double allowed_double;
typedef unsigned __int64 size_type;
size_type allowed_size;
V const volatile allowed_value = {};
void locals() {
    V int v;  // error
    int32 float f = 0;  // error
    V = V();  // error
}
void unnamed() {
    int = 5;  // error
}
template <class = int> struct Defaults {};
void defaults(int = 5, V = V());
enum class Colon int;  // error
enum class Fine : int;
enum class AlsoFine { A };
struct P { int a; int b; };
P good = {.a = 1, .b{2}};
P bad = {.a 1, .b = 2};  // error
void statements(V& v) {
    v.Add(1); v.Emplace(2);
    v.Add(1). v.Emplace(2);  // error
    V kept = V();
    kept = v;
}
template <int N> struct Holder { void use(); Holder(); ~Holder(); operator int(); };
template <int N> Holder<N>::Holder() {}
template <int N> Holder<N>::~Holder() {}
template <int N> Holder<N>::operator int() { return N; }
template <int N> Holder<N>::use() {}  // error
