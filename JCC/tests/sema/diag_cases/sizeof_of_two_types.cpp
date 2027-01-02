struct C {};
int a = sizeof(C, C);  // error
int b = sizeof(int, int);  // error
int c = sizeof(C(), 1);
int d = sizeof(a, 1);
