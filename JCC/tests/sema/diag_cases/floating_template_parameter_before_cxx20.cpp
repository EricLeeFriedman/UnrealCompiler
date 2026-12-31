// predefines: #define _MSVC_LANG 201703L
template <float F> struct A; // error
template <const double D> struct B; // error
template <int N, float* P, float& R> struct C;
template <class T, T V> struct D;
