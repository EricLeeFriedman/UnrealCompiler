#pragma once
#include <sys/types.h>
#include <time.h>
#ifdef __cplusplus
extern "C" {
#endif
/* (Not the host's layout: a program that reads the fields is not run against it.) */
struct stat { long long st_dev; long long st_ino; unsigned st_mode; long long st_nlink; unsigned st_uid; unsigned st_gid; long long st_rdev; long long st_size; time_t st_atime; time_t st_mtime; time_t st_ctime; };
#define S_IFMT 0170000
#define S_IFDIR 0040000
#define S_IFREG 0100000
#define S_ISDIR(m) (((m) & S_IFMT) == S_IFDIR)
#define S_ISREG(m) (((m) & S_IFMT) == S_IFREG)
#define S_IRUSR 0400
#define S_IWUSR 0200
#define S_IXUSR 0100
int stat(const char*, struct stat*);
int fstat(int, struct stat*);
int mkdir(const char*, unsigned);
int chmod(const char*, unsigned);
#ifdef __cplusplus
}
#endif
