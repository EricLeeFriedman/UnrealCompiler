// (The C functions libc++ overloads itself, under other names.)
#pragma once
#define memchr __sysroot_memchr
#define strchr __sysroot_strchr
#define strrchr __sysroot_strrchr
#define strstr __sysroot_strstr
#include_next <string.h>
#undef memchr
#undef strchr
#undef strrchr
#undef strstr
