// flags: -Wconversion -Wsign-conversion
struct Point { int X, Y; };
struct Size { double X, Y; };
struct Buffer { void SetNum(int); };
void take(float, float);
template<class F> void call(F f) { f(1); }
void f(Point e, Size v, Buffer b, unsigned long long n, float* out, int i) {
    auto l = [&](auto* p) {
        out[0] = e.X * 0.5f * v.X; // error
        take(e.X * 0.5f, v.Y); // error
        int x = n; // error
        unsigned u = i; // error
        int fine = i;
        b.SetNum(sizeof(*p) * n); // error
        (void)x; (void)u; (void)fine;
    };
    l(static_cast<int*>(nullptr));
    call([&](auto d) { out[1] = d * 0.5f; int y = n + d; (void)y; }); // error
}
