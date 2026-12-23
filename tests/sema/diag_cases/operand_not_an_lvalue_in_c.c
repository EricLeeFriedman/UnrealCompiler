/* In C an assignment, "++x", "a, b" and "c ? a : b" are values. */
typedef float Float4 __attribute__((ext_vector_type(4)));
struct S { int a[2]; int b; };
struct S make(void);
enum { e };
void accepted(Float4 v, struct S* p, int n) {
  v.x = 1;
  v[0] = 2;
  ((struct S){0}).b = 1;
  ((int[]){1, 2})[0] = 1;
  int* one = &(int){1};
  (int){2} = *one;
  p->a[0] = 1;
  p->b++;
  (n) = 1;
}
void rejected(const Float4 c, const struct S* p, int x, int y) {
  c.x = 1;  // error
  make().b = 1;  // error
  (x, y) = 1;  // error
  (x ? x : y) = 1;  // error
  ++(x += 1);  // error
  (x = 1) = 2;  // error
  (++x)--;  // error
  p->b = 1;  // error
  e = 1;  // error
  &e;  // error
}
