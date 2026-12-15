#pragma once
#ifdef __cplusplus
extern "C" {
#endif
double fabs(double); float fabsf(float); double sqrt(double); float sqrtf(float);
double sin(double); double cos(double); double tan(double); double atan(double); double atan2(double, double);
double exp(double); double log(double); double log10(double); double pow(double, double);
double floor(double); double ceil(double); double fmod(double, double); double ldexp(double, int); double frexp(double, int*);
double copysign(double, double); double trunc(double); double round(double); double modf(double, double*);
#define HUGE_VAL __builtin_huge_val()
#define INFINITY __builtin_inff()
#define NAN __builtin_nanf("")
#ifdef __cplusplus
}
#endif
