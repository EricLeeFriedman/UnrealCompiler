#pragma once
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
unsigned sleep(unsigned);
int usleep(unsigned);
int getpid(void);
int isatty(int);
extern char* optarg;
extern int optind, opterr, optopt;
int getopt(int, char* const*, const char*);
#ifdef __cplusplus
}
#endif
