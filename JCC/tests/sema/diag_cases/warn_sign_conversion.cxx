// flags: -Werror -Wsign-conversion
// An integer made one of the other signedness, each line as clang 20 has it.
namespace s_ {
typedef unsigned long long u64;
enum E { A, B };
unsigned g(unsigned);
void f(int i, unsigned u, long long ll, u64 ull, long l, unsigned long ul, char c, unsigned char uc, short h, bool b, E e, const char* p, const char* q) {
    unsigned a1 = i;  // error
    int a2 = u;  // error
    u64 a3 = i;  // error
    long long a4 = u;
    long long a5 = ull;  // error
    unsigned a6 = -1;  // error
    unsigned a7 = i & 0xff;
    int a8 = u >> 1;
    unsigned a9 = c;  // error
    unsigned b1 = uc;
    unsigned b2 = b;
    unsigned b3 = e;
    int b4 = b + 1u;
    unsigned b5 = u + i;  // error
    unsigned b6 = u + 1;
    u64 b7 = ull + (p - q);  // error
    unsigned b8 = u * c;  // error
    unsigned b9 = g(i);  // error
    u += i;  // error
    i += u;
    u -= 1;
    u = b ? i : u;  // error
    u = i < 0 ? 0 : i;  // error
    bool x = i < u;
    u = u << i;
    u = i;  // error
    a2 = ll;
    u = h * h;  // error
    u = sizeof(int) * i;  // error
    ull = i * 2;  // error
    u = uc - 1;
    ul = l;  // error
    i = sizeof(int);
    i = sizeof(c) + u;  // error
    u = i % 4;  // error
    u = (unsigned)i + i / 2;  // error
    char c2 = uc;  // error
    unsigned char c3 = c;  // error
    u = ~0;  // error
    i = 0xffffffff;  // error
}
unsigned r(int i) { return i; }  // error
}
namespace s2_ {
typedef unsigned long long u64;
struct S { unsigned m; int n; unsigned bits : 3; int sb : 5; S(unsigned a) : m(a), n(a) {} };  // error
void take(unsigned, int);
template <class T> unsigned t(T v) { return v; }  // error
enum class C { X }; enum F : int { Y = -1 };
void f(int i, unsigned u, short h, unsigned short us, char c, F fv, long long ll, const int* pi) {
    S s = {0};
    s.m = i;  // error
    s.bits = i;  // error
    s.sb = u;  // error
    take(i, u);  // error
    unsigned arr[2] = {1u, 2u};
    unsigned x = arr[i] + pi[0];  // error
    u = fv;  // error
    u = t(i);
    u = static_cast<unsigned>(i) + 1u;
    i = us + 1;
    u = us * us;
    u = h + 1;  // error
    ll = u + i;  // error
    u = i > 0 ? i : 0;  // error
    u = h >> 2;  // error
    i = u & 0x7fffffffu;
    i = u % 10;
    i = u / 2;
    u64 z = ll * 8ull;  // error
    u = i * i;  // error
    u = -i;  // error
    u = ~i;  // error
    u = !i;
    u += 'a';
    u &= ~i;  // error
    for (unsigned k = i; k < 10; k += h) {}  // error
    us = i & 0xffff;
    unsigned w{2};
    w = w + (i ? 1 : 2);
}
}
