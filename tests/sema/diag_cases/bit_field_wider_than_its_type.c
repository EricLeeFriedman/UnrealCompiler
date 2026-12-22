// In C a bit-field wider than its type is an error: a bool is one bit, a _BitInt is its own width. (C++ only warns.)
struct A {
  int ok : 32;
  unsigned short s : 16;
  int too_wide : 40;  // error
  char c : 9;         // error
  _Bool b : 1;
  _Bool b2 : 2;        // error
  unsigned _BitInt(28) oh_no : 72;  // error
  _BitInt(7) fits : 7;
};
