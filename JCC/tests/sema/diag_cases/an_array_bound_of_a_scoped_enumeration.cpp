// A scoped enumerator, or a floating number, is no array bound until it is cast.
enum E { e = 3 };
enum class F { f = 2 };
int a[e];
int b[static_cast<int>(F::f)];
int c[F::f]; // error
struct S { int d[F::f]; }; // error
void g() { int h[F::f]; } // error
int n[sizeof(F)];
int t[F::f == F::f];
int u[(int)F::f + 1];
int v[true];
E w[1.5]; // error
E x[F::f]; // error
E y['a'];
E z[static_cast<char>(2)];
E q[(e, 3)];
E r[F::f > F::f ? 1 : 2];
E s[static_cast<F>(3) != F::f];
E m[static_cast<unsigned>(F::f)];
E o[(char)3];
E k[int(F::f)];
E j[E(e) + 1];
E i[__LINE__];
E h[sizeof(int[e])];
E f[alignof(F)];
E d[3u * 2];
E l[e * e];
E aa[sizeof("abc")];
E bb[~0u & 3];
E cc[2 << 1];
E dd[-(-3)];
E ee[3 > 2 ? 1 : 2];
E ff[decltype(e)(3)];
E gg[static_cast<E>(3)];
E hh[0x10];
E ii[010];
E jj[(long long)2];
E kk[2u];
E ll[e + 1];
E mm[static_cast<int>(1.5)];
E oo[sizeof(F::f)];
E pp[(int)1.5];
E qq[3] = {};
int main() { return 0; }
