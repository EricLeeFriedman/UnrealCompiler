// (The sysroot's <math.h> does not give the classes of numbers.)
#pragma once
#include_next <math.h>
#ifndef FP_NAN
#define FP_NAN 0
#define FP_INFINITE 1
#define FP_ZERO 2
#define FP_SUBNORMAL 3
#define FP_NORMAL 4
#endif
