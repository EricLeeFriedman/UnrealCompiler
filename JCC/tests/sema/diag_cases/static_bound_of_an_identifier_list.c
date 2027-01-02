int f(a, n) int a[static 3]; int n; { return a[n]; }
int g(a) int a[2][static 3]; { return a[0][1]; } // error
