// A type named where a value should be.
struct A {};
enum class E { a };
void g(int);
void take(E, int);
void initialized() { int x = A; } // error
void passed() { g(A); } // error
void enumeration() { take(E, 1); } // error
struct Op { int n; void f() { n = Op; } }; // error
struct V { int v; V() {} V(int) {} };
V make(V);
void valid() {
    V a = V();
    V b = V{1};
    make(V(2));
    int s = sizeof(A) + sizeof A{} + alignof(E);
    static_assert(__is_same(A, A));
    float f = 0;
    int bits = __builtin_bit_cast(int, f);
    E e = E::a;
    using B = V;
    B c = B();
}
