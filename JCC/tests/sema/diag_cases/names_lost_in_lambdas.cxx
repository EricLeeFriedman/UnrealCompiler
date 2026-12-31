// A name that only a sibling lambda's parameter or a local elsewhere has, used in a lambda's body.
void h() {
    int StartFrame = 0;
    static_cast<void>(StartFrame);
}
struct A {
    int m;
    void f() {
        auto l = [this](int StartFramee) {
            return StartFrame + m;  // error
        };
    }
};
void g() {
    struct MassChannel {};
}
void f(int x) {
    constexpr int K = 3;
    auto l = [] { return MassChannel::Fragment; };  // error
    auto k = [](int y) { return K + y; };
    auto n = [&](int y) { auto m = [&](int z) { return x + y + z; }; return m(1); };
}
