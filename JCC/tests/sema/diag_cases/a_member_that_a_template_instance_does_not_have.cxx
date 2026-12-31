// "S<int>::v" of a class that has no v, in code that is no template and in a template with arguments that depend on nothing.
template <class T> struct S {};
template <class T, class U> struct Same { static const bool v = false; };
template <class T> struct Same<T, T> {};
static_assert(Same<int, int>::v);  // error
int a = S<int>::v;  // error
void f() { S<int>::g(); }  // error
S<int>::type t;  // error
template <class U> void g() { int x = S<int>::v; }  // error
template <class T> struct W { static int v; using type = T; };
int b = W<int>::v;
W<int>::type c = 0;
template <class T> struct Inh : T {};
struct Base { static int v; };
int d = Inh<Base>::v;
template <class T> int h() { return S<T>::v; }
struct A {};
template <class T> struct B { template <class U> struct Inner {}; };
template <> template <class U> struct __declspec(dllexport) B<A>::Inner { static void foo() {} };
void k() { B<A>::Inner<int>::foo(); }
static_assert(sizeof(B<A>::Inner<int>) == 1);
int asked() {
    __if_exists(S<int>::v) { return 1; }
    __if_not_exists(S<int>::v) { return 2; }
}
