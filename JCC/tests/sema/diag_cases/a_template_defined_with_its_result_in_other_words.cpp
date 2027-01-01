// One function template, declared and then defined with its result in other words: a default argument written, a constant by its name or value, an
// alias of an alias, an alias that drops its arguments, a base's member class. Two of results that are certainly others are two.
template <class T, class A = T*> struct V { int k; };
template <class T, int N> struct Sized { int k; };
template <class T, class U> struct Pair { int k; };
template <class T> using First = Pair<T, int>;
template <class T> using Second = First<T>;
template <class...> using Nothing = void;
template <class T> struct A {};
template <class T> struct B {};
constexpr int kFour = 4;
template <class T> V<T> a(T);
template <class T> V<T, T*> a(T) { return {1}; }
template <class T> Sized<T, 4> b(T);
template <class T> Sized<T, kFour> b(T) { return {1}; }
template <class T> Sized<T, 'a'> c(T);
template <class T> Sized<T, 97> c(T) { return {1}; }
template <class T> First<T> d(T);
template <class T> Second<T> d(T) { return {1}; }
template <class T> Nothing<A<T>> e(T);
template <class T> Nothing<B<T>> e(T) {}
struct Base { struct In { int k; }; };
struct Derived : Base {};
template <class T> Base::In f(T);
template <class T> Derived::In f(T) { return {1}; }
template <class T> A<T> g(T) { return {}; }
template <class T> B<T> g(T) { return {}; }
int run() { e(1); return a(1).k + b(1).k + c(1).k + d(1).k + f(1).k; }
void two() { g(1); }  // error
