#pragma once
#include <sys/types.h>
#ifdef __cplusplus
extern "C" {
#endif
#define O_RDONLY 0
#define O_WRONLY 1
#define O_RDWR 2
#define O_CREAT 0100
#define O_EXCL 0200
#define O_TRUNC 01000
#define O_APPEND 02000
int open(const char*, int, ...);
int creat(const char*, unsigned);
int fcntl(int, int, ...);
#ifdef __cplusplus
}
#endif
