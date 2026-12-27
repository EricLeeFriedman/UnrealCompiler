// flags: -Wunsequenced -Wint-to-pointer-cast -Wpointer-to-int-cast -Wabsolute-value -Wnull-dereference -Wmemset-transposed-args -Wshift-count-negative -Wxor-used-as-pow
extern "C" int abs(int);
extern "C" void* memset(void*, int, unsigned long long);
template <class T> void a(T i) { int x = i++ + i; } // error
template <class T> void b(T i) { int* p = (int*)i; } // error
template <class T> void c(T i) { int x = abs(i); } // error
template <class T> void d(T) { *(int*)0 = 1; } // error
template <class T> struct S { void f(T i) { int x = i++ + i; } }; // error
template <class T> void h(T i) { if constexpr (sizeof(T) > 100) { int* p = (int*)i; } }
void use(S<int> s) { a(1); b(1); c(1u); d(1); s.f(1); h(1); }
#define INC(i) (i++ + i)
#define NUL *(int*)0
#define MSET(p, v, n) memset(p, v, n)
#define SIZE0 0
void m(int i, char* p) {
  INC(i); // error
  NUL = 1; // error
  MSET(p, 1, 0); // error
  memset(p, 1, SIZE0);
}
int gi;
int u1 = gi++ + gi; // error
int u2 = 1 << -1; // error
int u3[] = { 2 ^ 8 }; // error
int u4 = *(int*)0; // error
struct B { int x; int g() { return x++ + x; } // error
    int h() { return this->x++ + this->x; } // error
    int c = 2 ^ 8; }; // error
