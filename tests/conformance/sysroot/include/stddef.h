#pragma once
typedef unsigned long long size_t;
typedef long long ptrdiff_t;
#ifndef __cplusplus
typedef unsigned short wchar_t;
#ifdef _MSC_EXTENSIONS
#define _WCHAR_T_DEFINED  // (as clang's stddef.h has it)
#endif
#endif
typedef double max_align_t;
#ifdef __cplusplus
#define NULL 0
#else
#define NULL ((void*)0)
#endif
#define offsetof(t, m) __builtin_offsetof(t, m)
