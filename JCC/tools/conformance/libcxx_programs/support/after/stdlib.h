// (What libc++'s <stdlib.h> asks of the C library and the sysroot's few headers do not declare.)
#pragma once
#include_next <stdlib.h>
typedef struct { long quot; long rem; } ldiv_t;
typedef struct { long long quot; long long rem; } lldiv_t;
#ifdef __cplusplus
extern "C" {
#endif
ldiv_t ldiv(long, long);
lldiv_t lldiv(long long, long long);
#ifdef __cplusplus
}
#endif
