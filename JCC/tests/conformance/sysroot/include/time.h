#pragma once
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
/* Laid out as the host's C library has them: the programs are linked with it. */
typedef long clock_t;
typedef long long time_t;
struct timespec { long long tv_sec; long long tv_nsec; };
struct tm { int tm_sec, tm_min, tm_hour, tm_mday, tm_mon, tm_year, tm_wday, tm_yday, tm_isdst; long long tm_gmtoff; const char* tm_zone; };
#define CLOCKS_PER_SEC 1000000l
#define CLOCK_REALTIME 0
#define CLOCK_MONOTONIC 1
clock_t clock(void);
time_t time(time_t*);
double difftime(time_t, time_t);
int clock_gettime(int, struct timespec*);
struct tm* localtime(const time_t*);
struct tm* gmtime(const time_t*);
size_t strftime(char*, size_t, const char*, const struct tm*);
#ifdef __cplusplus
}
#endif
