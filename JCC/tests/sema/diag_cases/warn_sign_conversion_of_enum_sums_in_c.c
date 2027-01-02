// flags: -Wsign-conversion
typedef enum { a, b } E;
typedef unsigned U32;
void f(E h, U32 s) {
  U32 x = h + (2 << 2) + (s << 4); // error
  unsigned long long m = 10 - h; // error
  U32 y = h + (2 << 2); // error
  U32 z = (h & 3) + 1;
  U32 w = h * 2; // error
  U32 v = b + 1;
}
