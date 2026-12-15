#pragma once
typedef unsigned long long size_t;
typedef long long ptrdiff_t;
#ifndef __cplusplus
typedef unsigned short wchar_t;
#endif
typedef double max_align_t;
#ifdef __cplusplus
#define NULL 0
#else
#define NULL ((void*)0)
#endif
#define offsetof(t, m) __builtin_offsetof(t, m)
