// A _Static_assert of C is judged, at file scope, in a struct and in a function.
#define __STDC_VERSION__ 201710L  // (C89, which has none, is not judged)
enum E { A = 3, B = A << 2 };
struct S { char a; int b; _Static_assert(sizeof(int) == 4, ""); };
union U { int i; double d; };
_Static_assert(sizeof(struct S) == 8 && sizeof(union U) == 8, "");
_Static_assert(B == 12 && sizeof("abc") == 4 && -1 > 0u, "");
_Static_assert(_Generic('x', int: 1, default: 0) && (unsigned char)257 == 1, "");
_Static_assert(__builtin_types_compatible_p(int, signed int), "");
int f(int n) {
    struct T { int q; } t;
    _Static_assert(sizeof n == 4 && sizeof t == 4, "");
    _Static_assert(sizeof(int) == 2, ""); // error
    return n + t.q;
}
struct R { int x; _Static_assert(sizeof(int) == 3, ""); }; // error
_Static_assert(1 == 2, ""); // error
_Static_assert(A == 4); // error
_Static_assert(__builtin_types_compatible_p(const int[4], int[4]) && __builtin_types_compatible_p(const int[5][4], int[][4]), "");
_Static_assert(!__builtin_types_compatible_p(const int (*)[], int (*)[]), "");
_Static_assert(__atomic_always_lock_free(4, (void*)4) && __atomic_always_lock_free(4, (void*)-4), "");
_Static_assert(__atomic_always_lock_free(4, (void*)2), ""); // error
