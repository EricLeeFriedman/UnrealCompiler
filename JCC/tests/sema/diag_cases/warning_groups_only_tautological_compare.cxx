// flags: -Wtautological-compare -Wformat
extern "C" void* memcpy(void*, const void*, unsigned long long);
enum E { e0 }; enum F { f0 }; enum { u0 };
__attribute__((nonnull)) void nn(int*);
static void unused_f() {}
void t(E e, F f, bool c, double d, unsigned char uc, const char* p) {
  char d4[4];
  (void)(e==f);
  (void)(e+f);
  (void)(e|u0);
  (void)(c?e:f);
  (void)(e*d);
  (void)(uc==300); // error
  memcpy(d4,p,8);
  nn(0); // error
}
