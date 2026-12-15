#pragma once
#include <time.h>
#ifdef __cplusplus
extern "C" {
#endif
/* As the host's C library lays it out. */
struct timeval { long long tv_sec; long long tv_usec; };
int gettimeofday(struct timeval*, void*);
#ifdef __cplusplus
}
#endif
