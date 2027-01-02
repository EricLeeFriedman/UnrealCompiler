int x;
long y;
int a = _Generic(x, int: 1, long: 2);
int b = _Generic(x, long: 1, default: 2);
int c = _Generic(x, long: 1);  // error
int d = _Generic(x, int: 1, int: 2);  // error
int e = _Generic(x, int: 1, const int: 2);
