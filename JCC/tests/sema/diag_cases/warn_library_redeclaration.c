// flags: -Werror -Wincompatible-library-redeclaration
static void* malloc(int);
void* calloc(int, int, int);  // error
char memset(void);  // error
int fabsf(int);  // error
int abs(int);
void* memcpy(void*, const void*, unsigned long long);
unsigned long long strlen(const char* s);
int printf(const char*, ...);
void free(void*);
void exit(int) __attribute__((noreturn));
char* strcpy();
#pragma clang diagnostic ignored "-Wincompatible-library-redeclaration"
int sqrt(int);
