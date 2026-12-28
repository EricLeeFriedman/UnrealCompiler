#pragma once
#include <stddef.h>
#include <stdarg.h>
#ifdef __cplusplus
extern "C" {
#endif
typedef struct _UcFile FILE;
extern FILE* stdin;
extern FILE* stdout;
extern FILE* stderr;
#ifndef SEEK_SET
#define SEEK_SET 0
#define SEEK_CUR 1
#define SEEK_END 2
#endif
#define EOF (-1)
#define BUFSIZ 512
int printf(const char*, ...);
int fprintf(FILE*, const char*, ...);
int sprintf(char*, const char*, ...);
int snprintf(char*, size_t, const char*, ...);
int vprintf(const char*, va_list);
int vfprintf(FILE*, const char*, va_list);
int vsprintf(char*, const char*, va_list);
int vsnprintf(char*, size_t, const char*, va_list);
int sscanf(const char*, const char*, ...);
int puts(const char*);
int putchar(int);
int fputs(const char*, FILE*);
int fputc(int, FILE*);
int putc(int, FILE*);
int getchar(void);
int fflush(FILE*);
FILE* fopen(const char*, const char*);
int fclose(FILE*);
size_t fread(void*, size_t, size_t, FILE*);
char* fgets(char*, int, FILE*);
int fgetc(FILE*);
int getc(FILE*);
int ungetc(int, FILE*);
int feof(FILE*);
int ferror(FILE*);
int fseek(FILE*, long, int);
long ftell(FILE*);
void rewind(FILE*);
int scanf(const char*, ...);
int fscanf(FILE*, const char*, ...);
void perror(const char*);
int remove(const char*);
size_t fwrite(const void*, size_t, size_t, FILE*);
#ifdef __cplusplus
}
#endif
