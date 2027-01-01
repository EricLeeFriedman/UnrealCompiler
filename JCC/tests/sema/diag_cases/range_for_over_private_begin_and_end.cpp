struct V {
private:
    int* begin();
    int* end();
};
struct W {
    int* begin();

private:
    int* end();
};
void f(V v, W w) {
    for (int i : v) {} // error
    for (int i : w) {} // error
}
class X {
    int* begin();
    int* end();
    void g() { for (int i : *this) {} }
    friend void h(X);
};
void h(X x) { for (int i : x) {} }
