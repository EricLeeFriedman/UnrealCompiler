void f(int i, float x, int* p, int* q, double d) {
    int a = i % 3;
    a = i << 2;
    a = i & i;
    float y = x * 2;
    int* r = p + i;
    a = p - q;
    r = p - i;
    a = x % 3;  // error
    a = i << x;  // error
    a = p & i;  // error
    a = p * i;  // error
    r = p + q;  // error
    a = i - p;  // error
    a = p - d;  // error
    i %= 2;
    x %= 2;  // error
    i -= p;  // error
    p += p;  // error
    p -= i;
}
