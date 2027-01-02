// "static const double k = 1.0;" in a class is an error in C++11 and later (-Wstatic-float-init, on as an error).
struct S {
    static const double a = 1.0; // error
    static const float b = 1.0f; // error
    static constexpr double c = 2.0;
    static inline const double d = 3.0;
    static const int e = 1;
    static const bool f = true;
    static const double g;
};
const double S::g = 1.0;
