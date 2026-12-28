// Function templates that name their parameters in another order: two templates, not one declared twice.
struct X {};
template <class T> struct W {};
template <class T, class U> int a(T&, const U&);
template <class T, class U> int a(const U&, T&);
template <class T, class U> int b(T&, U);
template <class U, class T> int b(const T&, U);
template <class T, class U> int f(T, U*);
template <class T, class U> int f(U, T*);
template <class T, class U> int g(T, W<U>);
template <class T, class U> int g(U, W<T>);

// Declared again, with other names.
template <class T, class U> int h(T, W<U>);
template <class A, class B> int h(A x, W<B> y) { return 1; }
template <class T, int N> int k(const T (&)[N], T&&);
template <class U, int M> int k(const U (&x)[M], U&& y) { return M; }

void calls(X x, const X cx, W<int> w) {
    a(x, cx);
    a(x, x);  // error
    a(cx, cx);  // error
    b(x, 1);
    b(cx, 1);  // error
    f(x, &x);  // error
    g(x, w);  // error
    h(x, w);
    const int numbers[2] = {1, 2};
    k(numbers, 3);
}
