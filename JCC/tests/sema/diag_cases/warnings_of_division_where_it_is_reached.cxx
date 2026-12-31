// flags: -Wdivision-by-zero -Wshift-count-overflow
int f1(int a) { if (true) a = 1 / 0; return a; }  // error
int f2(int a) { a = false ? 5 : 6 / 0; return a; }  // error
int f3(int a) { if (false) return 1; return a / 0; }  // error
int f4(int a) { while (true) { a /= 0; if (a) break; } return a; }  // error
int f5(int a) { for (;;) { if (a) break; } return a / 0; }  // error
int f6(int a) { do { a /= 0; } while (0); return a; }  // error
template<class T> int g1(int a) { if constexpr (sizeof(T) == 4) a /= 0; return a; }  // error
template<class T> int g2(int a) { if (sizeof(T) == 4) a = 1 << 40; return a; }  // error
template<class T> int g3(int a) { return a / 0; }  // error
template<class T> int g4(int a) { if constexpr (sizeof(T) == 8) a /= 0; else a %= 1; return a; }
template<class T> int g5(int a) { if (sizeof(T) == 8) a /= 0; return a; }
int s1(int a) { if (true) return 1; else a = 2; return a / 0; }
int s2(int a) { if (false) a /= 0; return a; }
int s3(int a) { while (false) { a /= 0; } return a; }
int s4(int a) { return true ? a : a / 0; }
int s5(int a) { return a; a /= 0; }
int s6(int a) { switch (1) { case 2: a /= 0; } return a; }
int s7(int a) { for (;;) { } return a / 0; }
int s8(int a) { return 0 && a / 0; }
int s9(int a) { return 1 || a / 0; }
int s10(int a) { if (a) a = 1 / 0; return a; }  // error
int s11(int a) { switch (a) { case 1: return 1; case 2: a /= 0; } return a; }  // error
int s12(int a) { switch (a) { case 1: a = 1; break; case 2: a /= 0; break; } return a / 0; }  // error
int w1(int a) { while (true) { if (a) break; } return a / 0; }  // error
int w2(int a) { while (1) { if (a) return 1; } return a / 0; }
int w3(int a) { for (;;) { switch (a) { case 1: break; } } return a / 0; }
int w4(int a) { for (;;) { while (a) break; } return a / 0; }
int w5(int a) { for (;;) { while (a) { } if (a) { a++; break; } } return a / 0; }  // error
int use(int a) { return g1<int>(a) + g2<int>(a) + g3<int>(a) + g4<int>(a) + g5<int>(a); }
