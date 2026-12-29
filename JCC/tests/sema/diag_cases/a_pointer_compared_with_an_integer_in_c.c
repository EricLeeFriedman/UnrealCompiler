// flags: -Wpointer-integer-compare
enum E { zero, one };
int f(int i, int* p, char c, long long n, int (*fn)(void)) {
    int a[4];
    int x = i == p; // error
    x += p != i; // error
    x += p == 0;
    x += p == zero;
    x += p == 1; // error
    x += p == one; // error
    x += p == c; // error
    x += n == p; // error
    x += a == 1; // error
    x += p == (void*)0;
    x += p == (1 - 1);
    x += p == a;
    x += i == c;
    return x;
}
