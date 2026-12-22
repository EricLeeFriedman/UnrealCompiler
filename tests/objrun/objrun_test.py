#!/usr/bin/env python3
r"""Tests ucc-objrun, the loader that runs Windows x64 objects on Linux x86-64.

    python3 tests/objrun/objrun_test.py <ucc-objrun> [--clang clang] [NAME ...]

Each case is a small program with the output it must give. clang compiles it for
x86_64-pc-windows-msvc, without optimization and with (-O2), against the small C library headers
the conformance suites use, and ucc-objrun runs the objects. The expected text is written out
here, not taken from another run: it is what the program prints on Windows.

Each case is then run twice more with no object at all: clang writes the module as LLVM IR text,
and ucc-objrun runs that with the backend's interpreter (src/backend/interp.cpp).

Prints "SKIPPED: ..." where there is nothing to test with (another host, or no clang).
"""
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
SYSROOT = os.path.join(os.path.dirname(HERE), "conformance", "sysroot", "include")

# name: (sources {file: text}, expected exit status, expected stdout, text stderr must have, objrun arguments)
CASES = {}


def case(name, sources, status=0, stdout="", stderr="", entry=None, arguments=()):
    CASES[name] = (sources if isinstance(sources, dict) else {"main.c": sources}, status, stdout, stderr, entry, arguments)


case("printf_sizes_as_windows_has_them", r"""
#include <stdio.h>
int main(void) {
    long l = -5; unsigned long ul = 4000000000ul; long long ll = -5000000000ll; unsigned long long ull = 18000000000000000000ull;
    int count = 0;
    printf("%d %5d|%-5d|%05d %+d %x %X %o %c %%\n", 42, 42, 42, 42, 42, 255, 255, 8, 'z');
    printf("%ld %lu %lld %llu %I64d %zu%n\n", l, ul, ll, ull, ll, sizeof(long), &count);
    printf("%d %hd %hhd %hu\n", count, (short)-2, (signed char)-3, (unsigned short)65535);
    printf("%s|%10s|%-10s|%.2s|%*d|%-*d|%.*f\n", "abc", "abc", "abc", "abc", 4, 7, 4, 7, 2, 3.14159);
    printf("%f %.3f %e %g %10.4f %Lf\n", 1.5, 2.0 / 3, 12345.678, 0.0001, 3.14159265, (long double)2.5);
    printf("%p %s %ls\n", (void*)0x12AB, (char*)0, L"wide");
    char buffer[8];
    int n = snprintf(buffer, sizeof(buffer), "%s-%d", "truncated", 12345);
    printf("%d %s\n", n, buffer);
    fprintf(stdout, "%s %d\n", "to a file", sprintf(buffer, "%d", 123));
    return 0;
}
""", stdout="""42    42|42   |00042 +42 ff FF 10 z %
-5 4000000000 -5000000000 18000000000000000000 -5000000000 4
60 -2 -3 65535
abc|       abc|abc       |ab|   7|7   |3.14
1.500000 0.667 1.234568e+04 0.0001     3.1416 2.500000
00000000000012AB (null) wide
15 truncat
to a file 3
""")

case("arguments_read_by_va_arg", r"""
#include <stdio.h>
#include <stdarg.h>
struct Big { long long a, b, c; };
static double sum(int count, ...) {
    va_list ap, copy;
    double total = 0;
    va_start(ap, count);
    va_copy(copy, ap);
    for (int i = 0; i < count; i++) total += i % 2 ? va_arg(ap, double) : va_arg(ap, int);
    total += va_arg(ap, struct Big).c;
    total += va_arg(copy, int);
    va_end(copy);
    va_end(ap);
    return total;
}
static void say(const char* f, ...) { va_list ap; va_start(ap, f); vprintf(f, ap); va_end(ap); }
int main(void) {
    struct Big big = {1, 2, 300};
    say("%g %s %lld\n", sum(6, 1, 2.5, 3, 4.5, 5, 6.5, big), "then", 1ll << 40);
    return 0;
}
""", stdout="323.5 then 1099511627776\n")

case("sscanf_and_the_number_parsers", r"""
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    int i = 0, consumed = 0; long l = 0; long long ll = 0; float f = 0; double d = 0; char word[16]; char c = 0; short h = 0;
    long guard[2] = {0, 0x55555555};
    int n = sscanf(" 12 -34 5000000000 1.5 2.25 hello x 7 %", "%d %ld %lld %f %lf %15s %c %hd %%%n", &i, &l, &ll, &f, &d, word, &c, &h, &consumed);
    printf("%d: %d %ld %lld %g %g %s %c %d %d\n", n, i, l, ll, f, d, word, c, h, consumed);
    printf("%d %x\n", sscanf("77 rest", "%ld", &guard[0]), (unsigned)guard[1]);
    printf("%d %d\n", sscanf("abc", "%d", &i), sscanf("", "%d", &i));
    printf("%ld %ld %lu %lld\n", strtol("2147483648", 0, 10), strtol("-99999999999", 0, 10), strtoul("ff", 0, 16), strtoll("-5000000000", 0, 10));
    printf("%d %ld %g %g %ld\n", atoi("12x"), atol("-7"), atof("2.5"), strtod("1e3", 0), labs(-9l));
    srand(1);
    int r0 = rand(), r1 = rand(), r2 = rand();
    printf("%d %d %d\n", r0, r1, r2);
    return 0;
}
""", stdout="""8: 12 -34 5000000000 1.5 2.25 hello x 7 39
1 55555555
0 -1
2147483647 -2147483648 255 -5000000000
12 -7 2.5 1000 9
41 18467 6334
""")

case("callbacks_and_exit", r"""
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int by_value(const void* a, const void* b) { return *(const int*)a - *(const int*)b; }
static int by_name(const void* a, const void* b) { return strcmp(*(const char* const*)a, *(const char* const*)b); }
static void first(void) { printf("first registered, last run\n"); }
static void second(void) { printf("second\n"); }
int main(int argc, char** argv) {
    int numbers[7] = {5, 3, 9, 1, 7, 2, 8};
    const char* names[3] = {"pear", "apple", "fig"};
    qsort(numbers, 7, sizeof(int), by_value);
    qsort(names, 3, sizeof(char*), by_name);
    int key = 7;
    int* found = bsearch(&key, numbers, 7, sizeof(int), by_value);
    key = 4;
    printf("%d %d %s %d %d\n", numbers[0], numbers[6], names[0], (int)(found - numbers), bsearch(&key, numbers, 7, sizeof(int), by_value) == 0);
    for (int i = 1; i < argc; i++) printf("argument %s\n", argv[i]);
    atexit(first);
    atexit(second);
    exit(argc + 40);
}
""", status=43, stdout="1 9 apple 4 1\nargument one\nargument two\nsecond\nfirst registered, last run\n", arguments=("one", "two"))

case("setjmp_thread_locals_and_a_large_frame", r"""
#include <stdio.h>
#include <setjmp.h>
#include <string.h>
static jmp_buf buffer;
static __thread int counter = 5;
static __thread char name[8] = "tls";
static int deep(int n) {
    volatile char frame[100000];
    frame[0] = (char)n; frame[99999] = 1;
    if (n == 0) longjmp(buffer, 7);
    return deep(n - 1) + frame[0];
}
int main(void) {
    volatile int kept = 11;
    double value = 1.5;
    int came_back = setjmp(buffer);
    if (came_back == 0) { kept = 22; counter++; deep(20); }
    printf("%d %d %d %s %g\n", came_back, kept, counter, name, value * 2);
    if (setjmp(buffer) == 0) longjmp(buffer, 0);
    else printf("zero becomes one\n");
    return 0;
}
""", stdout="7 22 6 tls 3\nzero becomes one\n")

case("wide_integers_and_complex_numbers", r"""
#include <stdio.h>
volatile long long big = 1000000007ll;
int main(void) {
    __int128 a = (__int128)big * big * big, b = big;
    unsigned __int128 u = (unsigned __int128)1 << 100;
    volatile double d = 1e30; volatile float f = 3e20f;
    printf("%lld %lld %lld\n", (long long)(a / b / b), (long long)(a % (b + 1)), (long long)(-a / b / b));
    printf("%llu %llu\n", (unsigned long long)(u / 1000000000000000ull), (unsigned long long)(u % 1000000007));
    printf("%g %g %g\n", (double)a, (double)u, (double)(float)a);
    printf("%lld %llu\n", (long long)((__int128)d >> 40), (unsigned long long)((unsigned __int128)f >> 20));
    volatile float _Complex x = 1.0f + 2.0f * 1.0fi, y = 3.0f - 1.0f * 1.0fi;
    volatile double _Complex p = 1.0 + 2.0 * 1.0i, q = 3.0 - 1.0 * 1.0i;
    float _Complex xy = x * y, xoy = x / y; double _Complex pq = p * q, poq = p / q;
    printf("%g %g %g %g\n", __real__ xy, __imag__ xy, __real__ xoy, __imag__ xoy);
    printf("%g %g %g %g\n", __real__ pq, __imag__ pq, __real__ poq, __imag__ poq);
    return 0;
}
""", stdout="""1000000007 1000000007 -1000000007
1267650600228229 976371285
1e+27 1.26765e+30 1e+27
909494701772928256 286102300655616
5 5 0.1 0.7
5 5 0.1 0.7
""")

case("initializers_before_main_and_guarded_statics", {"main.cpp": r"""
#include <stdio.h>
#include <stdlib.h>
struct Logged { int id; Logged(int i) : id(i) { printf("made %d\n", id); } ~Logged() { printf("gone %d\n", id); } };
struct Shape { virtual int sides() const = 0; virtual ~Shape() {} };
struct Square : Shape { int sides() const override { return 4; } };
Logged first(1);
Logged second(2);
static int computed = printf("computed\n");
thread_local int per_thread = computed * 2;
Logged& lazy() { static Logged it(3); return it; }
int main() {
    printf("main %d %d\n", computed, per_thread);
    lazy(); lazy();
    Shape* shape = new Square;
    int* many = new int[100];
    many[99] = shape->sides();
    printf("%d\n", many[99]);
    delete[] many;
    delete shape;
    return 0;
}
"""}, stdout="made 1\nmade 2\ncomputed\nmain 9 18\nmade 3\n4\ngone 3\ngone 2\ngone 1\n")

case("several_objects_linked_as_one", {
    "shared.h": r"""
#include <stdio.h>
inline int counted() { static int calls; return ++calls; }
template <class T> struct Table { static int entries[4]; };
template <class T> int Table<T>::entries[4] = {1, 2, 3, 4};
extern const char* const greeting;
int other();
__declspec(dllimport) int imported(int);
extern __declspec(dllimport) int imported_value;
""",
    "main.cpp": r"""
#include "shared.h"
int tentative;
int main() {
    counted();
    int from_other = other();
    Table<int>::entries[0] = 10;
    printf("%d %d %s %d %d %d\n", counted(), from_other, greeting, Table<int>::entries[0] + Table<int>::entries[3], imported(4), imported_value);
    return 0;
}
""",
    "other.cpp": r"""
#include "shared.h"
const char* const greeting = "one definition";
int imported(int v) { return v * v; }
int imported_value = 77;
int other() { Table<int>::entries[3] = 40; return counted() * 100; }
"""}, stdout="3 200 one definition 50 16 77\n")

case("clocks_that_count_readings", r"""
#include <stdio.h>
#include <time.h>
#include <sys/time.h>
int main(void) {
    clock_t a = clock(), b = clock();
    struct timeval tv; struct timespec ts;
    gettimeofday(&tv, 0);
    clock_gettime(CLOCK_MONOTONIC, &ts);
    printf("%ld %lld %lld %lld %lld\n", (long)(b - a), (long long)time(0), tv.tv_usec, ts.tv_nsec, (long long)tv.tv_sec);
    return 0;
}
""", stdout="1000 1700000000 3000 4000000 1700000000\n")

case("an_entry_other_than_main", {"main.cpp": "int helper(int v) { return v * 3; }\nint run() { return helper(14); }\n"}, stdout="42\n", entry="?run@@YAHXZ")

case("a_fault_names_its_function", r"""
#include <stdio.h>
static int __attribute__((noinline)) read_through(volatile int* p) { return *p; }
int main(void) { printf("before\n"); return read_through(0); }
""", status=-11, stdout="before\n", stderr="ucc-objrun: SIGSEGV in read_through+0x")

case("recursion_ten_thousand_deep", r"""
#include <stdio.h>
int depth(int n, volatile int* sink) { *sink = n; return n == 0 ? 0 : 1 + depth(n - 1, sink); }
int main(void) { volatile int sink = 0; printf("%d\n", depth(10000, &sink)); return 0; }
""", stdout="10000\n")

case("integers_wider_than_128_bits", r"""
#include <stdio.h>
typedef unsigned _BitInt(200) U;
typedef _BitInt(200) S;
static void show(const char* what, U v) {
    printf("%s %02x%016llx%016llx%016llx\n", what, (unsigned)(v >> 192), (unsigned long long)(v >> 128), (unsigned long long)(v >> 64), (unsigned long long)v);
}
__attribute__((noinline)) U u_add(U x, U y) { return x + y; }
__attribute__((noinline)) U u_sub(U x, U y) { return x - y; }
__attribute__((noinline)) U u_mul(U x, U y) { return x * y; }
__attribute__((noinline)) U u_div(U x, U y) { return x / y; }
__attribute__((noinline)) U u_rem(U x, U y) { return x % y; }
__attribute__((noinline)) S s_div(S x, S y) { return x / y; }
__attribute__((noinline)) S s_rem(S x, S y) { return x % y; }
__attribute__((noinline)) U u_shl(U x, int by) { return x << by; }
__attribute__((noinline)) U u_shr(U x, int by) { return x >> by; }
__attribute__((noinline)) S s_shr(S x, int by) { return x >> by; }
__attribute__((noinline)) U u_bits(U x, U y) { return (x & y) | (x ^ ~y); }
__attribute__((noinline)) int compare(S x, S y) { return (x < y) + 2 * ((U)x < (U)y) + 4 * (x == y) + 8 * (x >= y); }
__attribute__((noinline)) int mul_overflows(unsigned __int128 x, __int128 y, __int128* r) { return __builtin_mul_overflow(x, y, r); }
__attribute__((noinline)) int add_overflows(S x, S y, S* r) { return __builtin_add_overflow(x, y, r); }
__attribute__((noinline)) U rotate_left(U x, int by) { return (x << by) | (x >> (200 - by)); }
__attribute__((noinline)) U rotate_right(U x, int by) { return (x >> by) | (x << (200 - by)); }
__attribute__((noinline)) S largest(S x, S y) { return x > y ? x : y; }
__attribute__((noinline)) U smallest(U x, U y) { return x < y ? x : y; }
__attribute__((noinline)) S magnitude(S x) { return x < 0 ? -x : x; }
__attribute__((noinline)) int ones(U x) { int n = 0; for (; x; x &= x - 1) n++; return n; }
int main(void) {
    volatile unsigned long long seed = 0x9E3779B97F4A7C15ull;
    U a = seed, b = 3;
    for (int i = 0; i < 5; i++) {
        a = a * 0xD1B54A32D192ED03ull + (a >> 7) + i;
        b = b * 0x2545F4914F6CDD1Dull + 1;
    }
    show("a", a);
    show("b", b);
    show("add", u_add(a, b));
    show("sub", u_sub(b, a));
    show("mul", u_mul(a, b));
    show("div", u_div(a, b >> 90));
    show("rem", u_rem(a, b >> 90));
    show("sdiv", (U)s_div(-(S)(a >> 3), (S)(b >> 100)));
    show("srem", (U)s_rem(-(S)(a >> 3), (S)(b >> 100)));
    show("shl", u_shl(a, 77));
    show("shr", u_shr(a, 131));
    show("sar", (U)s_shr(-(S)(a >> 1), 67));
    show("bits", u_bits(a, b));
    show("rol", rotate_left(a, 71));
    show("ror", rotate_right(a, 133));
    show("max", (U)largest(-(S)(a >> 1), (S)(b >> 1)));
    show("min", smallest(a, b));
    show("abs", (U)magnitude(-(S)(a >> 2)));
    printf("ones %d\n", ones(a));
    printf("compare %d %d %d\n", compare((S)a, (S)b), compare(-(S)(a >> 1), (S)(b >> 1)), compare((S)a, (S)a));
    __int128 r = 0;
    S sum = 0;
    printf("overflow %d", mul_overflows((unsigned __int128)1 << 100, -16, &r));
    printf(" %d", mul_overflows((unsigned __int128)1 << 127, -1, &r));
    printf(" %d", mul_overflows((unsigned __int128)1 << 127, -2, &r));
    printf(" %d", add_overflows((S)((U)1 << 198), (S)((U)1 << 198), &sum));
    printf(" %d\n", add_overflows((S)((U)1 << 197), (S)((U)1 << 197), &sum));
    return 0;
}
""", stdout="""a 6319d317a6b67cbb811fc2ef21ace33bba753476299dd4fcec
b d98039d2be9f5aac39d9becf718309938f2079b1fae645bf84
add 3c9a0cea6555d767baf981be932feccf4995ae2824841abc70
sub 766666bb17e8ddf0b8b9fbe04fd62657d4ab453bd14870c298
mul cbd6d9cf862d3d69b9b4624aea351ed2c540a50a537e227db0
div 0000000000000000000000000001d291d0e6c036cb99942cb6
rem 0000000000000000000000205b22d2ea9b3fc4bff28295d0ac
sdiv ffffffffffffffffffffffffff16b7178c9fe49a3335e9a4b4
srem fffffffffffffffffffffffffda6d975eb3bf38889470586b7
shl f85de4359c67774ea68ec533ba9f9d80000000000000000000
shr 000000000000000000000000000000000c633a62f4d6cf9770
sar fffffffffffffffff9ce62ce8594983447ee03d10de531cc44
bits 4566153ae7d6d9e8473983dfafd01557caaab2382c846ebc97
rol 8fe17790d6719ddd3a9a3b14ceea7e76318ce98bd35b3e5dc0
ror 08fe17790d6719ddd3a9a3b14ceea7e76318ce98bd35b3e5dc
max 6cc01ce95f4fad561cecdf67b8c184c9c7903cd8fd7322dfc2
min 6319d317a6b67cbb811fc2ef21ace33bba753476299dd4fcec
abs 18c674c5e9ad9f2ee047f0bbc86b38ceee9d4d1d8a67753f3b
ones 110
compare 10 1 12
overflow 0 0 1 1 0
""")

case("intrinsics_on_integers_of_192_bits", {"main.c": r"""
#include <stdio.h>
typedef struct { unsigned long long w[3]; } W;
void w_ctpop(W* r, const W* x, const W* y, const W* z);
void w_ctlz(W* r, const W* x, const W* y, const W* z);
void w_cttz(W* r, const W* x, const W* y, const W* z);
void w_bswap(W* r, const W* x, const W* y, const W* z);
void w_bitreverse(W* r, const W* x, const W* y, const W* z);
void w_fshl(W* r, const W* x, const W* y, const W* z);
void w_fshr(W* r, const W* x, const W* y, const W* z);
void w_uadd_sat(W* r, const W* x, const W* y, const W* z);
void w_usub_sat(W* r, const W* x, const W* y, const W* z);
void w_sadd_sat(W* r, const W* x, const W* y, const W* z);
void w_ssub_sat(W* r, const W* x, const W* y, const W* z);
void w_smin(W* r, const W* x, const W* y, const W* z);
void w_umax(W* r, const W* x, const W* y, const W* z);
static const struct { const char* name; void (*f)(W*, const W*, const W*, const W*); } OPS[] = { {"ctpop", w_ctpop}, {"ctlz", w_ctlz}, {"cttz", w_cttz}, {"bswap", w_bswap}, {"bitreverse", w_bitreverse}, {"fshl", w_fshl}, {"fshr", w_fshr}, {"uadd.sat", w_uadd_sat}, {"usub.sat", w_usub_sat}, {"sadd.sat", w_sadd_sat}, {"ssub.sat", w_ssub_sat}, {"smin", w_smin}, {"umax", w_umax} };
int main(void) {
    static const W values[] = {
        {{0x0123456789ABCDEFull, 0xFEDCBA9876543210ull, 0x0F1E2D3C4B5A6978ull}},
        {{0x8000000000000001ull, 0, 0x8000000000000000ull}},
        {{~0ull, ~0ull, 0x7FFFFFFFFFFFFFFFull}},
        {{0, 0x10000, 0}},
        {{0, 0, 0}},
    };
    static const W shifts[] = {{{0, 0, 0}}, {{1, 0, 0}}, {{67, 0, 0}}, {{191, 0, 0}}, {{192 + 130, 0, 0}}};
    for (unsigned op = 0; op < sizeof(OPS) / sizeof(OPS[0]); op++) {
        unsigned long long h = 1469598103934665603ull;
        for (int i = 0; i < 5; i++) {
            for (int j = 0; j < 5; j++) {
                for (int k = 0; k < 5; k++) {
                    W r = {{0, 0, 0}};
                    OPS[op].f(&r, &values[i], &values[j], &shifts[k]);
                    for (int w = 0; w < 3; w++) h = (h ^ r.w[w]) * 1099511628211ull;
                }
            }
        }
        W r = {{0, 0, 0}};
        OPS[op].f(&r, &values[0], &values[1], &shifts[2]);
        printf("%s %016llx%016llx%016llx %016llx\n", OPS[op].name, r.w[2], r.w[1], r.w[0], h);
    }
    return 0;
}
""", "ops.ll": r"""target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define void @w_ctpop(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %v = call i192 @llvm.ctpop.i192(i192 %a)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.ctpop.i192(i192)

define void @w_ctlz(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %v = call i192 @llvm.ctlz.i192(i192 %a, i1 false)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.ctlz.i192(i192, i1)

define void @w_cttz(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %v = call i192 @llvm.cttz.i192(i192 %a, i1 false)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.cttz.i192(i192, i1)

define void @w_bswap(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %v = call i192 @llvm.bswap.i192(i192 %a)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.bswap.i192(i192)

define void @w_bitreverse(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %v = call i192 @llvm.bitreverse.i192(i192 %a)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.bitreverse.i192(i192)

define void @w_fshl(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.fshl.i192(i192 %a, i192 %b, i192 259)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.fshl.i192(i192, i192, i192)

define void @w_fshr(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.fshr.i192(i192 %a, i192 %b, i192 259)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.fshr.i192(i192, i192, i192)

define void @w_uadd_sat(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.uadd.sat.i192(i192 %a, i192 %b)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.uadd.sat.i192(i192, i192)

define void @w_usub_sat(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.usub.sat.i192(i192 %a, i192 %b)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.usub.sat.i192(i192, i192)

define void @w_sadd_sat(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.sadd.sat.i192(i192 %a, i192 %b)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.sadd.sat.i192(i192, i192)

define void @w_ssub_sat(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.ssub.sat.i192(i192 %a, i192 %b)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.ssub.sat.i192(i192, i192)

define void @w_smin(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.smin.i192(i192 %a, i192 %b)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.smin.i192(i192, i192)

define void @w_umax(ptr %r, ptr %x, ptr %y, ptr %z) {
  %a = load i192, ptr %x
  %b = load i192, ptr %y
  %v = call i192 @llvm.umax.i192(i192 %a, i192 %b)
  store i192 %v, ptr %r
  ret void
}
declare i192 @llvm.umax.i192(i192, i192)

"""}, stdout="""ctpop 000000000000000000000000000000000000000000000060 9b81f87149cc0eba
ctlz 000000000000000000000000000000000000000000000004 2a0326fa9eb6345d
cttz 000000000000000000000000000000000000000000000000 9068437f9e128941
bswap efcdab89674523011032547698badcfe78695a4b3c2d1e0f 53d0ce664dd5cf5e
bitreverse f7b3d591e6a2c480084c2a6e195d3b7f1e965ad23cb478f0 9628c36ed0688d1a
fshl f6e5d4c3b2a19080091a2b3c4d5e6f7c0000000000000000 18d2e2b9453e6acf
fshr 002468acf13579bdf0000000000000000000000000000000 4877928695188670
uadd.sat 8f1e2d3c4b5a6978fedcba98765432108123456789abcdf0 88987abc1ba1972f
usub.sat 000000000000000000000000000000000000000000000000 06e943c9a80b67fb
sadd.sat 8f1e2d3c4b5a6978fedcba98765432108123456789abcdf0 a8cd08cf3408cfbb
ssub.sat 7fffffffffffffffffffffffffffffffffffffffffffffff 2b7242a351fa350f
smin 800000000000000000000000000000008000000000000001 7e1935cd35853940
umax 800000000000000000000000000000008000000000000001 ce068d77c5b5a9f8
""")

case("what_only_builtin_constant_p_asks_about_is_not_read", r"""
#include <stdio.h>
__attribute__((noinline)) int far_away(const char* text) { return __builtin_constant_p(text[123456789]); }
__attribute__((noinline)) int through_null(int* p, int i) { return __builtin_constant_p(p[i] * 3 + 1) ? 7 : i; }
int (*volatile first)(const char*) = far_away;
int (*volatile second)(int*, int) = through_null;
int main(void) { printf("%d %d\n", first("hi"), second(0, 5)); return 0; }
""", stdout="0 5\n")

case("stack_slots_are_given_out_downward", r"""
#include <stdio.h>
#include <stdlib.h>
__attribute__((noinline)) long apart(int n) {
    char* first = (char*)__builtin_alloca(0);
    char* second = (char*)__builtin_alloca(n);
    second[0] = 1;
    return first - second;
}
__attribute__((noinline)) int deeper(volatile char* outer) { volatile char inner = 0; return &inner < outer; }
int (*volatile call_deeper)(volatile char*) = deeper;
__attribute__((noinline)) int sum_of_a_variable_array(int n) {
    int total = 0;
    for (int round = 0; round < 3000; round++) {
        int values[n];
        for (int i = 0; i < n; i++) values[i] = i + round;
        total += values[n - 1];
    }
    return total;
}
int main(void) {
    volatile char here = 0;
    printf("%d %d %d\n", apart(27) >= 27, call_deeper(&here), sum_of_a_variable_array(500) != 0);
    return 0;
}
""", stdout="1 1 1\n")

case("memory_from_malloc_is_zero", r"""
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    int dirty = 0;
    for (int round = 0; round < 200; round++) {
        unsigned size = 16 + round * 37;
        unsigned char* p = (unsigned char*)malloc(size);
        for (unsigned i = 0; i < size; i++) dirty += p[i];
        for (unsigned i = 0; i < size; i++) p[i] = 0xAB;
        p = (unsigned char*)realloc(p, size * 3);
        for (unsigned i = size; i < size * 3; i++) dirty += p[i];
        for (unsigned i = 0; i < size * 3; i++) p[i] = 0xCD;
        free(p);
    }
    printf("%d\n", dirty);
    return 0;
}
""", stdout="0\n")

case("loops_the_optimizer_folds_a_vector_at_a_time", r"""
#include <stdio.h>
#define N 1003
int values[N];
unsigned char bytes[N];
__attribute__((noinline)) void fold(long long* out) {
    int sum = 0, product = 1, highest = -2147483647 - 1, lowest = 2147483647;
    unsigned all = ~0u, any = 0, parity = 0, most = 0, least = ~0u;
    for (int i = 0; i < N; i++) {
        int v = values[i];
        sum += v; product *= v | 1; all &= (unsigned)v | 0xFF00; any |= (unsigned)v & 0xFF0; parity ^= (unsigned)v;
        if (v > highest) highest = v;
        if (v < lowest) lowest = v;
        if (bytes[i] > most) most = bytes[i];
        if (bytes[i] < least) least = bytes[i];
    }
    out[0] = sum; out[1] = product; out[2] = all; out[3] = any; out[4] = parity; out[5] = highest; out[6] = lowest; out[7] = most; out[8] = least;
}
int main(void) {
    unsigned state = 12345;
    for (int i = 0; i < N; i++) {
        state = state * 1103515245u + 12345u;
        values[i] = (int)(state >> 4) - 100000000;
        bytes[i] = (unsigned char)(3 + (state >> 20) % 200);
    }
    long long out[9];
    fold(out);
    for (int i = 0; i < 9; i++) printf("%lld%c", out[i], i == 8 ? '\n' : ' ');
    return 0;
}
""", stdout="-975183588 727958901 65280 4080 4238213468 168354043 -99920952 202 3\n")

case("a_number_minus_an_address_as_a_constant", {"main.c": r"""
#include <stdio.h>
extern char buffer[64];
long long negated_low_half(void);
long long ten_minus(void);
int main(void) {
    printf("%d %d\n", negated_low_half() == (long long)-(int)(long long)buffer, ten_minus() + (long long)buffer == 10);
    return 0;
}
""", "constants.ll": r"""target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@buffer = dso_local global [64 x i8] zeroinitializer, align 16

define dso_local i64 @negated_low_half() {
  %wide = sext i32 sub (i32 0, i32 ptrtoint (ptr @buffer to i32)) to i64
  ret i64 %wide
}

define dso_local i64 @ten_minus() {
  ret i64 sub (i64 10, i64 ptrtoint (ptr @buffer to i64))
}
"""}, stdout="1 1\n")

case("abort_ends_by_its_signal", "#include <stdlib.h>\n#include <stdio.h>\nint main(void) { printf(\"flushed\\n\"); abort(); }\n", status=-6, stdout="flushed\n")

case("an_undefined_symbol_is_refused", "int missing_function(int);\nint main(void) { return missing_function(1); }\n", status=120, stderr="ucc-objrun: undefined symbol: missing_function")

case("a_symbol_defined_twice_is_refused", {"main.c": "int twice = 1;\nint main(void) { return 0; }\n", "other.c": "int twice = 2;\n"}, status=120,
     stderr="ucc-objrun: defined twice: twice")

# ---- exceptions ----

case("a_throw_unwinds_to_its_catch", {"main.cpp": r"""
#include <stdio.h>
struct Noisy { int id; Noisy(int i) : id(i) {} ~Noisy() { printf("~%d\n", id); } };
__attribute__((noinline)) void descend(int n) { Noisy noisy(n); if (n == 0) throw 42; descend(n - 1); }
int main() {
    try { Noisy outer(9); descend(2); } catch (int& value) { printf("caught %d\n", value); }
    return 0;
}
"""}, stdout="~0\n~1\n~2\n~9\ncaught 42\n")

case("an_uncaught_exception_is_reported", {"main.cpp": "namespace app { struct Error { int code; }; }\nint main() { throw app::Error{3}; }\n"}, status=121,
     stderr="ucc-objrun: an uncaught C++ exception ended the program: struct app::Error")


# Cases the interpreter gives another answer for, and why.
NOT_INTERPRETED = {
    "a_throw_unwinds_to_its_catch": "the interpreter does not unwind",
}


def run_case(objrun, clang, name, level, folder, interpreted=False):
    sources, status, stdout, stderr, entry, arguments = CASES[name]
    objects = []
    for file, text in sources.items():
        with open(os.path.join(folder, file), "w") as f:
            f.write(text)
    for file in sources:
        if file.endswith(".h"):
            continue
        if file.endswith(".ll") and interpreted:
            objects.append(os.path.join(folder, file))  # (a module as written: the interpreter runs it as it is)
            continue
        obj = os.path.join(folder, file + (".ll" if interpreted else ".obj"))
        language = ["-x", "c", "-std=gnu17"] if file.endswith(".c") else ["-x", "ir"] if file.endswith(".ll") else ["-x", "c++", "-std=c++20", "-fexceptions", "-fcxx-exceptions", "-fms-extensions"]
        built = subprocess.run([clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", SYSROOT, "-w", level, "-fno-builtin", *(["-S", "-emit-llvm"] if interpreted else ["-c"]),
                                *language, file, "-o", obj], cwd=folder, capture_output=True, text=True)
        if built.returncode != 0:
            return f"clang: {built.stderr}"
        objects.append(obj)
    command = [objrun] + (["--entry", entry] if entry else []) + objects + (["--", *arguments] if arguments else [])
    try:
        ran = subprocess.run(command, cwd=folder, capture_output=True, text=True, timeout=20)
    except subprocess.TimeoutExpired as e:
        return f"still running after 20 seconds\nstdout: {e.stdout}\nstderr: {e.stderr}"
    if ran.returncode != status:
        return f"exit status {ran.returncode}, expected {status}\nstdout: {ran.stdout}\nstderr: {ran.stderr}"
    if ran.stdout != stdout:
        return f"stdout:\n{ran.stdout}\nexpected:\n{stdout}"
    if stderr not in ran.stderr:
        return f"stderr:\n{ran.stderr}\nexpected to have: {stderr}"
    return None


def main():
    arguments = sys.argv[1:]
    clang = "clang"
    if "--clang" in arguments:
        at = arguments.index("--clang")
        clang = arguments[at + 1]
        del arguments[at:at + 2]
    if not arguments:
        sys.exit(__doc__)
    objrun, only = os.path.abspath(arguments[0]), arguments[1:]
    if not (sys.platform.startswith("linux") and os.uname().machine == "x86_64"):
        print("SKIPPED: ucc-objrun runs on Linux x86-64")
        return 0
    if not shutil.which(clang):
        print(f"SKIPPED: no {clang} to make Windows objects with")
        return 0
    failed = 0
    for name in CASES:
        if only and not any(o in name for o in only):
            continue
        for level, interpreted in (("-O0", False), ("-O2", False), ("-O0", True), ("-O2", True)):
            if interpreted and name in NOT_INTERPRETED:
                continue
            folder = tempfile.mkdtemp(prefix="uc-objrun-")
            try:
                why = run_case(objrun, clang, name, level, folder, interpreted)
            finally:
                shutil.rmtree(folder, ignore_errors=True)
            print(f"{'ok  ' if why is None else 'FAIL'} {name} {level}{' interpreted' if interpreted else ''}")
            if why is not None:
                failed += 1
                print("    " + why.replace("\n", "\n    "))
    print(f"{failed} failed" if failed else "all passed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
