// A cast past the values of an enumeration with no type written is folded, and refused where a constant expression is
// required; a static_assert, a bound, a width and an alignment take it, as clang does.
enum E { A = 1, B = 4 };
enum N { Low = -1 };
enum M { Wide = 0xffffffff, One = 1 };
static_assert((E)100 == 100);
int a[(E)100];
struct S { int b : (E)100 - 90; };
alignas((E)16) int k;
enum F { Z = (E)100 };
E g1 = (E)100;
constexpr E c1 = (E)7;
constexpr E c2 = (E)2.5;
constexpr N n1 = (N)-1;
constexpr M m1 = (M)-1;
constexpr E c3 = (E)8; // error
constexpr N n2 = (N)1; // error
constexpr M m2 = (M)0x80000000; // error
constexpr int f(int n) { return (E)n; }
constexpr int z = f(7);
constexpr int y = f(8); // error
template <E> struct W {};
W<E(5)> w1;
W<(E)100> w2; // error
int sw(E x) { switch (x) { case (E)100: return 1; default: return 0; } } // error
E operator~(E e); void h() noexcept((E)8); // error
E q = (E)50;
E local() { static E s = (E)51; return s; }
E last = (E)-1;
E again = c1;
E more = c2;
N n3 = n1;
M m3 = m1;
int end = z;
E past = (E)9;
