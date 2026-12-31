// A variable declared again with another vector or _Complex type, and "sizeof" of an array of no known bound a pointer gives.
typedef __attribute__((ext_vector_type(2))) float Vf2;
typedef __attribute__((ext_vector_type(2))) int Vi2;
typedef __attribute__((ext_vector_type(2))) float Again;
Vf2 g0;
Vi2 g0;  // error
Vf2 g1;
Again g1;
_Complex int g2;
_Complex float g2;  // error
_Complex double g3;
_Complex double g3;
int f(int (*x)[], int (*y)[4]) {
  (void)sizeof(*x);  // error
  return sizeof(*y);
}
