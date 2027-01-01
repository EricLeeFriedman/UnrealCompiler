template <class T, class U> concept Same = __is_same(T, U);
template <class T, class U = int> concept WithDefault = __is_same(T, U) || true;
template <class T> concept One = true;
template <Same T> void a(T) {} // error
template <Same<int> T> void b(T) {}
template <WithDefault T> void c(T) {}
template <One T> void d(T) {}
struct A {
    int x;
    friend void e(int = 1); // error
    friend void f(int = 1) {}
    friend bool operator==(const A&, const A&);
};
struct B { int x; };
bool operator==(const B&, const B&) = default; // error
bool operator==(const A&, const A&) = default;
struct C {
    static_assert(sizeof(C) > 0); // error
};
struct D {
    static_assert(sizeof(D*) > 0);
    void g() { static_assert(sizeof(D) > 0); }
};
template <class T> struct NeverMade {
    static_assert(sizeof(NeverMade) > 0);
};
struct FriendDeleted { friend void no_call(int = 1) = delete; };
