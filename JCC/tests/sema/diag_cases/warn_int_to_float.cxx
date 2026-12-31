// flags: -Werror -Wimplicit-float-conversion
// Integers that may lose precision as floating-point numbers, and those that lose nothing.
typedef unsigned long long u64; typedef long long i64; typedef unsigned u32;
struct F { unsigned a : 20; unsigned b : 30; };
enum E { A, B = 300 };
void take(float);
void f(int i, u32 u, i64 ll, u64 n, short s, char c, F& x, E e, bool q) {
    float a = i;  // error
    float b = u;  // error
    double cc = ll;  // error
    double d = n;  // error
    float ee = s;
    float g = c;
    double h = i;
    float j = x.a;
    float k = x.b;  // error
    float l = e;
    float m = q;
    float o = i & 0xffffff;
    float p = i & 0x1ffffff;  // error
    float r = s * s;
    float t = i >> 8;
    float v = u >> 8;
    float w = i % 1000;
    take(i);  // error
    a = i;  // error
    a += i;  // error
    double y = 1.5 + ll;  // error
    float z = i + 1.0f;  // error
    bool cmp = a < i;  // error
    float a2 = ll / 1000;  // error
    float a3 = u / 1000;
    a = q ? i : s;  // error
    float a4 = sizeof(F);
    float a5 = -s;
    float a6 = (unsigned char)i + c;
    float a7 = i * 2;  // error
    double a8 = n >> 20;
    float a9{static_cast<float>(i)};
    int b1 = 3; float b2 = b1;  // error
    const int b3 = 16777217; float b4 = b3;  // error
}
struct V { double v; };
V listed(int i, double x) { return {i * x}; }  // (clang says nothing inside a braced list)
