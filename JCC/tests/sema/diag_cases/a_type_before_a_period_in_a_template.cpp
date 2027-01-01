struct S {
    static int f();
    int x;
};
template <class T>
int g(T t) {
    int a = T.value; // error
    T->f(); // error
    return S.f(); // error
}
template <class T>
struct V {
    static int f();
    int h() { return V<T>.f(); } // error
    int k() { return V::f() + T().x + S().x + S{}.x; }
};
void n(int* p) {
    S S;
    S.x = 1;
}
