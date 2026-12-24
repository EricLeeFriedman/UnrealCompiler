// A name that no declaration of the file declares, wherever it stands.
struct A { int v; };
namespace S { int q; }
using AlsoA = A;

int prototype(Unknown);  // error
typedef A::Nope NoType;  // error
struct Members {
    Unknown function();  // error
    static const int constant = unknown;  // error
    int width : unknown;  // error
    int set;
    Members() : set(unknown) {}  // error
};
int bound[unknown];  // error
int size_of_call[sizeof(unknown())];  // error
void no_except() noexcept(unknown);  // error
int in_class = A::nope;  // error
int in_alias = AlsoA::nope;  // error
int in_global = ::nope;  // error
S::Nope in_namespace;  // error
enum E { one = unknown };  // error
struct Base : A::Nope {};  // error
struct alignas(unknown) Aligned {};  // error
int aligned __attribute__((aligned(unknown)));  // error
struct __declspec(align(unknown)) Declspec {};  // error
auto capture = [unknown] { return 1; };  // error
namespace alias = Unknown;  // error

// In a template that nothing uses.
template <int N = unknown> struct Default {};  // error
template <Unknown V> struct Parameter {};  // error
template <class T> int body(T) { return unknown; }  // error
template <class T> struct Body {
    Unknown member;  // error
    int f() { return S::nope; }  // error
    int g() { return A::nope(); }  // error
    void h() { S::template nope<char>(1); }  // error
    int array[unknown];  // error
};
template <class T> concept Concept = unknown;  // error

void statements() {
    int local[unknown];  // error
    (void)local;
    enum { inside = unknown };  // error
    typedef Unknown Alias;  // error
    try {} catch (Unknown&) {}  // error
    ::nope();  // error
}

// ---- no name to look up, or one that may be found when the template is used ----

// The base may have it (as the compiler of this target takes it).
template <class T> struct Derived : T {
    int f() { return in_base + in_base_too(1); }
    int g();
};
template <class T> int Derived<T>::g() { return in_base; }

// Found by the types of the arguments.
template <class T> void by_argument(T t) {
    found_later(t);
    [&] { found_later(t); }();
}
auto generic = [](auto t) { found_later(t); };
void nested() {
    auto l = [](auto t) { return [=] { found_later(t); }; };
    (void)l;
}
template <class T> auto result(T t) -> decltype(found_later(t));

// After "::" or "." of something that depends on the parameters.
template <class T> struct Depends {
    typename T::Later later;
    int k = T::later_too;
    void f(T t) { t.member(); t.template other<int>(); Depends<T*>::unknown_there(); }
};
template <class T> concept Asks = requires(T t) { t.asked(); typename T::Asked; };

void words(int c) {
    __if_exists(unknown) { unknown_too x; }
    __if_not_exists(A::unknown) { int x = 1; (void)x; }
    void* p = &&label;
    if (c) goto *p;
    if (c > 1) goto other;
label:
    c = 1;
other:
    asm("nop" : [out] "=r"(c) : [in] "r"(c));
}
[[unknown_scope::unknown_attribute(some, words)]] int attributed;
struct Final final { virtual int f(); };
struct Unseen* elaborated;
struct Friends { friend struct NeverDefined; friend void never_defined(); };
int operator""_literal(unsigned long long);
A designated = {.v = 1};
void asm_line() {
    int local = 1;
    __asm mov eax, offset local ; comment
    __asm some_label:
    __asm nop
}
template <class T> concept ByArgument = (bool)found_later<int>(T());
