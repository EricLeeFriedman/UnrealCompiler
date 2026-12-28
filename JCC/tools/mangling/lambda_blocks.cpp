// Which scope number a lambda gets in each kind of statement: one function per pattern, `call` shows it.
template <class F> __declspec(noinline) int call(F f) { return f(); }
#define L call([] { return __LINE__; })
int p01(bool b) { { L; } return 0; }
int p02(bool b) { if (b) L; return 0; }
int p03(bool b) { if (b) { L; } return 0; }
int p04(bool b) { int r = 1; { L; } return r; }
int p05(bool b) { for (;;) { L; break; } return 0; }
int p06(bool b) { for (int i = 0; i < 1; ++i) { L; } return 0; }
int p07(bool b) { while (b) { L; break; } return 0; }
int p08(bool b) { switch (int(b)) { case 1: L; break; } return 0; }
int p09(bool b) { try { L; } catch (...) { L; } return 0; }
int p10(bool b) { if (int q = 1) { L; } else { L; } return 0; }
int p11(bool b) { L; L; return 0; }
int p12(bool b) { { L; } { L; } return 0; }
int p13(bool b) { { { L; } } return 0; }
int p14(bool b) { int a = 1; int c = 2; { L; } return a + c; }
int p15(bool b) { if (b) { L; } else { L; } return 0; }
int p16(bool b) { if (b) { L; } if (b) { L; } return 0; }
int p17(bool b) { do { L; } while (0); return 0; }
int p18(bool b) { int arr[2] = {1, 2}; for (int x : arr) { L; } return 0; }
int p19(bool b) { { int z = 0; L; } return 0; }
int p20(bool b) { if (b) L; else L; return 0; }
int p21(bool b) { { L; } L; return 0; }
int p22(bool b) { L; { L; } return 0; }
