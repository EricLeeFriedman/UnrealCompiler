// flags: -Wno-static-float-init
struct S {
    static const double a = 1.0;
    static const float b = 1.0f;
};
