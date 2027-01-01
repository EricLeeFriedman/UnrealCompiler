// Lambdas in a template, and lambdas in lambdas, using what they do not capture.
template<class T>
struct A {
    int m;
    void g() {
        auto l = [] { m = 1; };  // error
        auto k = [this] { m = 2; };
    }
};
template<class T>
void take(T x) {
    auto l = [] { return x; };  // error
    auto k = [x] { return x; };
}
struct B {
    int m;
    void g(int x) {
        auto l = [] { auto k = [this] {}; };  // error
        auto n = [] { auto k = [x] {}; };  // error
        auto o = [this, x] { auto k = [this, x] {}; };
        auto p = [=] { auto k = [this, x] {}; };
        auto q = [] { int y = 0; auto k = [y] {}; };
    }
};
