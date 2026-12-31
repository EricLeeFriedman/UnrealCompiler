typedef int (*F)(int *, char *);
int bar(char *a, int *b) { return 0; }
struct S { F f; int n; };
struct S a = { bar, 1 };                                             // error
struct R { int *p; int *q; } c = { 1.0, 0 };                         // error
struct R d = { 0, 1.0 };                                             // error
void g(void) {
  struct S s = { bar, 1 };                                           // error
  int *p[] = { 0, bar };
  s = (struct S){ bar };                                             // error
  struct S t[] = { 0, 1, bar, 2 };                                   // error
  char *names[] = { "a", "b", 0 };
  struct { char name[4]; int n; } e[] = { "ab", 1, { "cd", 2 } };
  struct { struct { int x, y; } in; int *p; } o = { 1, 2, 0 };
  union U { int i; int *p; } u = { 3 };
  int *ip[2] = { (void *)0, (int *)1 };
  unsigned char *uc[] = { (unsigned char *)"x", "x" };
  void *vp[] = { bar, ip, 0 };
  double n[] = { 1, 'a', 2.0f };
  char plain[] = { "ab" };
  float *fp; struct { const void *q; long long v; } w = { fp, 3 };
}
