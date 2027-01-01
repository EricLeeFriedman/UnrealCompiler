// predefines: #define __STDC_VERSION__ 202311L
void f(void) {
  const int c = 3;
  typeof_unqual(c) d = c;
  typeof_unqual(const char) e = 'a';
  d += 10;
  e++;
  typeof(c) g = 1;
  g = 2;  // error
}
