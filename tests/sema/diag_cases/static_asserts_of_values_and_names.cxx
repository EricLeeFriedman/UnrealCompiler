struct X { int a, b; };
static_assert(&X::a);
static_assert(!&X::a);  // error
static_assert(0.5);
static_assert(alignof(__unaligned int) == 1);
typedef int T1; typedef int T1 __attribute__((aligned(64))); typedef int T1;
static_assert(alignof(T1) == 64);
constexpr bool known(int x) { return __builtin_constant_p(x); }
static_assert(known(0));
// A specialization of a template a using-declaration names.
namespace lib { namespace impl { template<class> inline constexpr bool test = false; } using impl::test; }
template<> inline constexpr bool lib::test<X> = true;
static_assert(lib::test<X> && lib::impl::test<X> && !lib::test<int>);
static_assert(lib::test<int>);  // error
// Casts down and across in constant expressions.
struct B { virtual void f() {} int b = 1; };
struct C { virtual void g() {} int c = 2; };
struct D : B, C { int d = 3; };
constexpr int up() { D d; B* b = dynamic_cast<B*>(&d); return b->b; }
constexpr int down() { B b; B* b1 = &b; if (dynamic_cast<D*>(b1)) return 1; D d; C* c = &d; if (D* p = dynamic_cast<D*>(c)) return p->d; return 0; }
constexpr int across() { D d; B* b = &d; if (C* p = dynamic_cast<C*>(b)) return p->c; return 0; }
static_assert(up() == 1 && down() == 3 && across() == 2);
static_assert(up() == 2);  // error
// Bit-fields without a name are padding, and so are bits a _BitInt does not have.
struct U { int i : 24; int : 8; };
struct V { int i; int : 0; int j; };
struct P { _BitInt(2) x : 8; };
static_assert(!__has_unique_object_representations(U) && __has_unique_object_representations(V));
static_assert(__has_unique_object_representations(_BitInt(32)) && !__has_unique_object_representations(_BitInt(7)));
static_assert(__has_unique_object_representations(U));  // error
