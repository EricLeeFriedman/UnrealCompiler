// An array whose bound an instance makes negative.
template<int N> void take() {
    int a[N - 2];    // error
    (void)a;
}
template<int N> void fine() {
    int a[N - 2];
    (void)a;
}
void use() {
    take<1>();
    fine<3>();
}
