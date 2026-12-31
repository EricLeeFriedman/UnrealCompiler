// flags: -Werror -Wfloat-conversion -Wimplicit-float-conversion
struct F { F(float v); F(double a, int b); float v; };
struct Op { void operator()(float); Op& operator<<(float); Op& operator+=(float); Op& operator-=(double); };
struct G { G(double v); };
void use(F);
void by_ref(const float&);
void calls(double d, float f, Op op, void (*fp)(float), Op& (*wide)(double)) {
    auto lambda = [](float x) { return x; };
    lambda(d);  // error
    lambda(f);
    op(d);  // error
    op << d;  // error
    op << f;
    op += d;  // error
    op -= d;
    fp(d);  // error
    wide(d);
    by_ref(d);  // error
    F a = d;  // error
    F b(d);  // error
    F c = f;
    F e(d, 1);
    use(d);  // error
    F g = F(d);  // error
    G h = d;
    new F(d);  // error
    int i = d;  // error
    float n = d;  // error
    float one = 0.5;
    i += d;  // error
    f += d;  // error
}
void truths(float f, double d, bool b) {
    if (f) {}  // error
    while (!f) break;  // error
    int i = f ? 1 : 0;  // error
    bool both = b && d;  // error
    for (; f;) break;  // error
    do {} while (f);  // error
    if (f != 0.0f) {}
    if (f > 1) {}
}
struct S {
    F x = 1.5 * 3.1;  // error
    F y;
    float z{0.5};
    S(double d) : y(d) {}  // error
};
float narrowed(double d) { return d; }  // error
double widened(float f) { return f; }
void captured(double d, float f) {
    auto into = [&f](int k, float h) { f = h + k; };  // error
    into(1, d);  // error
    auto same = [f](double h) { return h + f; };
    same(d);
}
