// Two templates or partial specializations alike but for requires-clauses, neither of which includes the other.
template <class T> struct A { };
template <class T> requires (sizeof(T) > 4) struct A<T> { };
template <class T> requires (sizeof(T) > 8) struct A<T> { };
A<char> none;
A<char[5]> first;
A<char[16]> both;                     // error

template <class T> concept Big = sizeof(T) > 4;
template <class T> struct B { };
template <class T> requires Big<T> struct B<T> { };
template <class T> requires (Big<T> && sizeof(T) > 8) struct B<T> { };
B<char[16]> more_constrained;

template <class T> void f() requires (sizeof(T) < 4) { }
template <class T> void f() requires (sizeof(T) > 4) { }
template <class T> void f() requires (sizeof(T) > 8) { }
template <class T> void g(T) requires Big<T>;
template <class T> void g(T) requires (Big<T> && sizeof(T) == 8);
template <class T> void h(T) requires (sizeof(T) > 1);
template <class T> void h(T) requires (sizeof(T) > 1) { }

// Template arguments written: what the call takes is still two alike.
template <class T, class U> int* two(U, T* p = 0);
template <class U> float* two(U, U* p = 0);
template <class T> int* one(int);
template <class T, class U> float* one(U);
template <class T> int other(T);
template <class T> int other(T, int = 1);
template <class T> void r() requires requires(T& t) { requires sizeof(t) > 4; } { }
template <class T> void r() requires requires(T& t) { requires sizeof(t) > 8; } { }
// A parameter left to its default that cannot be formed leaves its template out.
struct Pair { int x, y; };
template <class T, class U> int* made(decltype(T{1, 2}) = {});
template <class T, class U> float* made(decltype(U{1, 2}) = {});

void test() {
    f<char>();
    f<char[5]>();
    f<char[16]>();                    // error
    g(1.0);
    h(1);
    r<char[5]>();
    r<char[16]>();                    // error
    made<Pair, int>();
    A<char[17]>();                    // error
    two<int>(42);                     // error
    two<int>(42, (int*)0);
    one<int>(1);
    other<int>(1);                    // error
}
