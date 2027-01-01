// Two vectors of different sizes take no operator; the same size does.
typedef __attribute__((ext_vector_type(4))) int v4;
typedef __attribute__((ext_vector_type(2))) int v2;
typedef __attribute__((vector_size(16))) int g4;
typedef __attribute__((vector_size(8))) int g2;
void f(v4 a, v2 b, g4 c, g2 d, v4 e, g4 g) {
  a + e;
  a << e;
  c + g;
  a += e;
  a + b;  // error
  a << b;  // error
  a == b;  // error
  a & b;  // error
  c + d;  // error
  c << d;  // error
  a <<= b;  // error
  c >> d;  // error
}
