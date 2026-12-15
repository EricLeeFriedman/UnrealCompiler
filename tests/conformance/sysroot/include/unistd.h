#pragma once
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
unsigned sleep(unsigned);
int usleep(unsigned);
int getpid(void);
int isatty(int);
#ifdef __cplusplus
}
#endif
