// flags: -Wdeprecated-enum-compare -Wdeprecated-anon-enum-enum-conversion -Wdeprecated-enum-enum-conversion -Wdeprecated-enum-compare-conditional -Wdeprecated-enum-float-conversion -Wtautological-constant-out-of-range-compare -Wfortify-source -Wnonnull -Wunused-function -Wno-deprecated-enum-enum-conversion
extern "C" void* memcpy(void*, const void*, unsigned long long);
enum E { e0 }; enum F { f0 }; enum { u0 };
__attribute__((nonnull)) void nn(int*);
static void unused_f() {} // error
void t(E e, F f, bool c, double d, unsigned char uc, const char* p) {
  char d4[4];
  (void)(e==f); // error
  (void)(e+f);
  (void)(e|u0); // error
  (void)(c?e:f); // error
  (void)(e*d); // error
  (void)(uc==300); // error
  memcpy(d4,p,8); // error
  nn(0); // error
}
