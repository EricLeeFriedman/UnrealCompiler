template <class T> int v = 0;
template <> int v<char> = 1;
template <> int v<char> = 2; // error
template <> int v<int> = 2;
template <> extern int v<short>;
template <> int v<short> = 1;
template <int N> int w = 0;
template <> int w<1> = 1;
template <> int w<2> = 2;
template <> int w<1> = 3; // error
namespace A { template <class T> int n = 0; template <> int n<char> = 1; }
namespace B { template <class T> int n = 0; template <> int n<char> = 1; }

template <class T> struct X { void f(); void f(int); void f(char); void g(); void g() const; };
template <> void X<int>::f() {}
template <> void X<int>::f() {} // error
template <> void X<char>::f() {}
template <> void X<int>::f(int) {}
template <> void X<int>::f(char) {}
template <> void X<int>::g() {}
template <> void X<int>::g() const {}

template <class T> concept C = true;
template <class T> concept D = true;
template <class T> requires true struct R;
template <class T> requires (!0) struct R {}; // error
template <class T> requires C<T> struct S;
template <class U> requires C<U> struct S {};
template <C T> struct P;
template <D T> struct P {}; // error
template <C T> struct Q;
template <class T> struct Q {}; // error
template <C auto V> struct K;
template <C auto W> struct K {};
template <int N> requires (N > 0) struct M;
template <int J> requires (J > 0) struct M {};

template <class T> struct G { G(); G(int); };
G() -> G<int>;
G(int) -> G<int>;
G() -> G<int>; // error

template <class T> struct Out { template <class U> struct B; template <class U = int> struct E; template <class U> void h(); };
template <class T> template <class U = int> struct Out<T>::B {}; // error
template <class T> template <class U> struct Out<T>::E {};
template <class T> template <class U = int> void Out<T>::h() {} // error
template <> template <class U = int> void Out<char>::h() {}
template <class T> requires requires(T t) { t + 1; } struct Req;
template <class U> requires requires(U u) { u + 1; } struct Req {};

template <class T> struct St { static int m; };
template <class T> int St<T>::m = 0;
template int St<int>::m = 1; // error
template <class T> T pi = T();
template float pi<float> = 1.0; // error

template <class T> using Alias = T;
void takes(Alias a); // error
void takes(Alias<int> a);

template <class U> requires true extern int later;
template <class U> requires (!bool(U())) int later = 0; // error
