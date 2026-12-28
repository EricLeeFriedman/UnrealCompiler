// The machine's C library says long for intmax_t, which it takes to have 8 bytes; the target's has 4. (std::ratio, and so
// std::chrono, counts in intmax_t: with 4 bytes no minutes are nanoseconds.)
#define __intmax_t __machine_intmax_t
#define __uintmax_t __machine_uintmax_t
#include_next <bits/types.h>
#undef __intmax_t
#undef __uintmax_t
#ifndef CONFORMANCE_INTMAX_T
#define CONFORMANCE_INTMAX_T
typedef long long __intmax_t;
typedef unsigned long long __uintmax_t;
#endif
