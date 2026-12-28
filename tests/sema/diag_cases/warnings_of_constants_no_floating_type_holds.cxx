// flags: -Wimplicit-const-int-float-conversion
// A constant integer that a floating type cannot hold exactly.
constexpr int kMax = 2147483647;
void take(float);
float g(float v, double d, int i) {
    float a = kMax;                              // error
    float b = 16777217;                          // error
    float c = 16777216;
    double e = kMax;
    double f = 9223372036854775807LL;            // error
    a = kMax;                                    // error
    take(kMax);                                  // error
    bool x = v > kMax;                           // error
    bool y = d > kMax;
    a = v > kMax ? kMax : v;                     // error
    a = v + 16777217;                            // error
    a = i;
    a = i + 1;
    b = (float)kMax;
    c = static_cast<float>(16777217);
    if (v == 2147483647u) {}                     // error
    return kMax;                                 // error
}
float minus_one(float x) { return x < -3 ? -1 : x + -2; }
#define NO_FLOAT_HOLDS 0x7fffffff
float above(float x) { return x > NO_FLOAT_HOLDS ? NO_FLOAT_HOLDS : x; } // error
void compound(float f) { f += 16777217; } // error
void compound_fits(float f) { f *= 16777216; }
struct Held {
    float m = 16777217; // error
    float n;
    Held() : n(2147483647) {} // error
};
template <class T> struct Templ {
    float m = 16777217; // error
    float n;
    Templ() : n(2147483647) {} // error
    float g() { return 16777217; } // error
};
template <class T> void in_template(float a) {
    float c = 16777217; // error
    a = 16777217; // error
    a += 16777217; // error
}
void use_templates() { Templ<int> t; t.g(); in_template<int>(1); in_template<char>(1); }
