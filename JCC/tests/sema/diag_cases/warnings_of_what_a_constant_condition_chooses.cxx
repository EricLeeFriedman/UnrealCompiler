// flags: -Wunsequenced -Warray-bounds
int f1(int x) { if (sizeof(int) == 4) return x + x++; return 0; }  // error
int f2(int x) { if (sizeof(int) == 8) return x + x++; return 0; }
int f3(int x) { if (sizeof(int) == 8) return 0; else return x + x++; }  // error
int f4(int x) { if (sizeof(int) == 4) return 0; else return x + x++; }
template<class T> int g1(int x) { if (sizeof(T) == 4) return x + x++; return 0; }  // error
template<class T> int g4(int x) { if (sizeof(T) == 4) return 0; else return x + x++; }
int use(int x) { return g1<int>(x) + g4<int>(x); }
int h1(int x) { return sizeof(int) == 4 ? x + x++ : 0; }  // error
int h2(int x) { return sizeof(int) == 8 ? x + x++ : 0; }
int h3(int x) { return sizeof(int) == 4 && (x + x++); }  // error
int h4(int x) { return sizeof(int) == 4 || (x + x++); }
int h5(int x) { while (sizeof(int) == 4) x = x + x++; return x; }  // error
void h6() { int a[2] = {}; if (1) a[3] = 0; }  // error
void h7() { int a[2] = {}; if (0) a[3] = 0; }
