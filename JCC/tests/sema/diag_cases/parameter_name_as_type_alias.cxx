int f(int n) { typedef int n; return 0; } // error
int g(int m) { using m = int; return 0; } // error
int h(int k) { { typedef int k; } return k; }
void i(int a) { if (a) { using a = int; } }
void j(int b) { for (;;) { typedef int b; } }
