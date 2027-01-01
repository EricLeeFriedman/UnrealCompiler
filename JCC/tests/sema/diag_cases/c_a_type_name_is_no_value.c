typedef int T;
int f(void) { return T; } // error
int g(void) {
    int x = (T)1;
    return sizeof(T) + x + (int)((T){2});
}
