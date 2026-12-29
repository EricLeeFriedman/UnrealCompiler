// flags: -Wenum-conversion -Wenum-compare
extern "C" void* memcpy(void*, const void*, unsigned long long);
enum E { e0 }; enum F { f0 }; enum { u0 };
__attribute__((nonnull)) void nn(int*);
static void unused_f() {}
void t(E e, F f, bool c, double d, unsigned char uc, const char* p) {
  char d4[4];
  (void)(e==f); // error
  (void)(e+f); // error
  (void)(e|u0);
  (void)(c?e:f); // error
  (void)(e*d); // error
  (void)(uc==300);
  memcpy(d4,p,8);
  nn(0);
}
