#!/usr/bin/env python3
r"""Tests ucc-objrun, the loader that runs Windows x64 objects on Linux x86-64.

    python3 tests/objrun/objrun_test.py <ucc-objrun> [--clang clang] [--backend ucc-backend] [NAME ...]

Each case is a small program with the output it must give. clang compiles it for
x86_64-pc-windows-msvc, without optimization and with (-O2), against the small C library headers
the conformance suites use, and ucc-objrun runs the objects. The expected text is written out
here, not taken from another run: it is what the program prints on Windows.

Each case is then run twice more with no object at all: clang writes the module as LLVM IR text,
and ucc-objrun runs that with the backend's interpreter (src/backend/interp.cpp). With --backend, our
own backend makes the objects of the same modules as well.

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
# Cases the interpreter gives another answer for, and why.
NOT_INTERPRETED = {}
# Cases our backend does not compile, and why.
NOT_OURS = {
    "intrinsics_on_integers_of_192_bits": "llvm.fshl of 192 bits, which no frontend here writes",
    "chained_unwind_information_and_what_it_restores": "written in assembly, for the loader",
}
# Cases that need an instruction this machine may not have, as /proc/cpuinfo names it.
NEEDS = {"instructions_of_sha": "sha_ni"}
# Cases only our backend is given, as clang writes them before any pass (-O0), and why.
ONLY_OURS = {
    "throwing_out_of_coroutines": "LLVM moves a caught object into the coroutine's frame, where the runtime cannot copy it",
}


def case(name, sources, status=0, stdout="", stderr="", entry=None, arguments=(), unwinds=False):
    CASES[name] = (sources if isinstance(sources, dict) else {"main.c": sources}, status, stdout, stderr, entry, arguments)
    if unwinds:
        NOT_INTERPRETED[name] = "the interpreter does not unwind"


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

case("instructions_of_sse4", {"main.c": r"""
#include <stdio.h>
#include <string.h>
typedef float F __attribute__((vector_size(16)));
typedef long long L __attribute__((vector_size(16)));
typedef char B __attribute__((vector_size(16)));
#define ON __attribute__((target("sse4.2"), noinline))
static void show(const char* name, const void* p) { const unsigned* u = p; printf("%s %08x %08x %08x %08x\n", name, u[0], u[1], u[2], u[3]); }
ON static void floats(F x, F y) {
    F a = __builtin_ia32_insertps128(x, y, 0x90), b = __builtin_ia32_insertps128(x, y, 0x6A), c = __builtin_ia32_insertps128(y, x, 0x0C);
    show("insertps", &a); show("insertps", &b); show("insertps", &c);
}
ON static void tests(L x, L y) {
    printf("ptest %d %d %d\n", __builtin_ia32_ptestz128(x, y), __builtin_ia32_ptestc128(x, y), __builtin_ia32_ptestnzc128(x, y));
}
ON static void strings(B x, B y) {
    B m = __builtin_ia32_pcmpistrm128(x, y, 0x40), n = __builtin_ia32_pcmpistrm128(y, x, 0x00);
    printf("pcmpistri %d %d", __builtin_ia32_pcmpistri128(x, y, 0x00), __builtin_ia32_pcmpistri128(x, y, 0x4C));
    printf(" a%d c%d o%d s%d z%d\n", __builtin_ia32_pcmpistria128(x, y, 0x00), __builtin_ia32_pcmpistric128(x, y, 0x00), __builtin_ia32_pcmpistrio128(x, y, 0x00),
           __builtin_ia32_pcmpistris128(x, y, 0x00), __builtin_ia32_pcmpistriz128(x, y, 0x00));
    show("pcmpistrm", &m); show("pcmpistrm", &n);
}
int main(void) {
    F x = {1, 2, 3, 4}, y = {5, 6, 7, 8};
    floats(x, y);
    L p = {5, 0}, q = {4, 0}, r = {2, 8}, all = {-1, -1};
    tests(p, q); tests(q, p); tests(p, r); tests(all, p);
    static const char texts[4][17] = {"aeiou", "the quick brown", "nothing to find.", "xyz"};
    B s, t, u, v;
    memcpy(&s, texts[0], 16); memcpy(&t, texts[1], 16); memcpy(&u, texts[2], 16); memcpy(&v, texts[3], 16);
    strings(s, t); strings(s, u); strings(v, s);
    return 0;
}
"""}, stdout="""insertps 3f800000 40e00000 40400000 40800000
insertps 3f800000 00000000 40c00000 00000000
insertps 3f800000 40c00000 00000000 00000000
ptest 0 1 0
ptest 0 0 1
ptest 1 0 0
ptest 0 1 0
pcmpistri 2 16 a0 c1 o0 s1 z1
pcmpistrm 00ff0000 00ffff00 00000000 000000ff
pcmpistrm 0000001e 00000000 00000000 00000000
pcmpistri 1 16 a0 c1 o0 s1 z0
pcmpistrm 0000ff00 000000ff 0000ff00 000000ff
pcmpistrm 0000000c 00000000 00000000 00000000
pcmpistri 16 16 a0 c0 o0 s1 z1
pcmpistrm 00000000 00000000 00000000 00000000
pcmpistrm 00000000 00000000 00000000 00000000
""")

case("instructions_of_sha", {"main.c": r"""
#include <stdio.h>
typedef int I __attribute__((vector_size(16)));
#define ON __attribute__((target("sha,sse4.2"), noinline))
static void show(const char* name, const void* p) { const unsigned* u = p; printf("%s %08x %08x %08x %08x\n", name, u[0], u[1], u[2], u[3]); }
ON static void sha(I x, I y, I z) {
    I a = __builtin_ia32_sha1nexte(x, y), b = __builtin_ia32_sha1msg1(x, y), c = __builtin_ia32_sha1msg2(x, y), d = __builtin_ia32_sha1rnds4(x, y, 2);
    I e = __builtin_ia32_sha256rnds2(x, y, z), f = __builtin_ia32_sha256msg1(x, y), g = __builtin_ia32_sha256msg2(x, y);
    show("sha1nexte", &a); show("sha1msg1", &b); show("sha1msg2", &c); show("sha1rnds4", &d);
    show("sha256rnds2", &e); show("sha256msg1", &f); show("sha256msg2", &g);
}
int main(void) {
    I i = {0x01234567, 0x89ABCDEF, 0xFEDCBA98, 0x76543210}, j = {3, 1, 4, 1}, k = {0x428A2F98, 0x71374491, 0, 0};
    sha(i, j, k);
    return 0;
}
"""}, stdout="""sha1nexte 00000003 00000001 00000004 1d950c85
sha1msg1 01234563 89abcdee ffffffff ffffffff
sha1msg2 db16429f 13579bd9 fdb97533 eca86428
sha1rnds4 b8d37336 4e6bf312 8e562079 d32e46ba
sha256rnds2 d055fe06 629ba2c0 1181476e a654d64b
sha256msg1 3e8111b3 8a2bdf80 217eee4b 7c54f210
sha256msg2 0125c567 89ac6def 58fbe45f 31bc9108
""")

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
"""}, stdout="~0\n~1\n~2\n~9\ncaught 42\n", unwinds=True)

case("an_uncaught_exception_is_reported", {"main.cpp": "namespace app { struct Error { int code; }; }\nint main() { throw app::Error{3}; }\n"}, status=121,
     stderr="ucc-objrun: an uncaught C++ exception ended the program: struct app::Error")

case("catches_choose_by_type", {"main.cpp": r"""
#include <stdio.h>
struct Base { int b = 1; virtual ~Base() {} };
struct Other { int o = 2; };
struct Derived : Other, Base { int d = 3; };
struct Hidden : private Base {};
struct Unrelated {};
template <class F> const char* kind(F f) {
    static char text[64];
    try { f(); }
    catch (int v) { snprintf(text, 64, "int %d", v); }
    catch (const char* s) { snprintf(text, 64, "text %s", s); }
    catch (Base& b) { snprintf(text, 64, "Base& %d", b.b); }
    catch (Base* b) { snprintf(text, 64, "Base* %d", b->b); }
    catch (const Other* o) { snprintf(text, 64, "Other* %d", o->o); }
    catch (void* p) { snprintf(text, 64, "void* %d", p != nullptr); }
    catch (...) { snprintf(text, 64, "something else"); }
    return text;
}
int main() {
    static Derived derived;
    static Unrelated unrelated;
    static Base* none = nullptr;
    puts(kind([] { throw 7; }));
    puts(kind([] { throw "abc"; }));
    puts(kind([] { throw Derived(); }));
    puts(kind([] { throw &derived; }));
    puts(kind([] { throw (const Derived*)&derived; }));
    puts(kind([] { throw &unrelated; }));
    puts(kind([] { throw 7L; }));
    puts(kind([] { throw 1.5; }));
    puts(kind([] { throw Hidden(); }));
    try { throw &derived; } catch (Other* o) { printf("%d\n", o == &derived); }
    try { throw none; } catch (Base* b) { printf("%d\n", b == nullptr); }
    return 0;
}
"""}, stdout="""int 7
text abc
Base& 1
Base* 1
Other* 2
void* 1
something else
something else
something else
1
1
""", unwinds=True)

case("the_exception_object_is_copied_and_destroyed", {"main.cpp": r"""
#include <stdio.h>
struct Top { int top; Top(int t) : top(t) {} };
struct Tracked : virtual Top {
    int id;
    static int made;
    Tracked() : Top(70), id(++made) { printf("make %d\n", id); }
    Tracked(const Tracked& from) : Top(from), id(++made) { printf("copy %d to %d, top %d\n", from.id, id, top); }
    ~Tracked() { printf("destroy %d\n", id); }
};
int Tracked::made;
struct Local { const char* name; ~Local() { printf("leave %s\n", name); } };
__attribute__((noinline)) void raise() { Local l{"raise"}; throw Tracked(); }
int main() {
    try { Local l{"try"}; raise(); } catch (Tracked t) { Local l{"handler"}; printf("by value %d top %d\n", t.id, t.top); }
    puts("--");
    try { raise(); } catch (const Tracked& t) { printf("by reference %d\n", t.id); }
    puts("--");
    try { raise(); } catch (Top& t) { printf("its virtual base %d\n", t.top); }
    puts("--");
    try { raise(); } catch (Top t) { printf("a copy of the base %d\n", t.top); }
    puts("--");
    try { raise(); } catch (...) { puts("anything"); }
    puts("end");
    return 0;
}
"""}, stdout="""make 1
copy 1 to 2, top 70
leave raise
leave try
by value 2 top 70
leave handler
destroy 2
destroy 1
--
make 3
leave raise
by reference 3
destroy 3
--
make 4
leave raise
its virtual base 70
destroy 4
--
make 5
leave raise
a copy of the base 70
destroy 5
--
make 6
leave raise
anything
destroy 6
end
""", unwinds=True)

case("throwing_again_and_nested_try_blocks", {"main.cpp": r"""
#include <stdio.h>
struct E { int id; E(int i) : id(i) {} E(const E& e) : id(e.id + 100) {} ~E() { printf("~E%d\n", id); } };
struct L { int id; ~L() { printf("~L%d\n", id); } };
extern "C" int __uncaught_exceptions();
__attribute__((noinline)) void raise(int i) { throw E(i); }
__attribute__((noinline)) void pass_on() { L l{1}; try { raise(1); } catch (E& e) { L m{2}; e.id = 5; throw; } }
__attribute__((noinline)) void replace() { L l{3}; try { raise(2); } catch (E&) { L m{4}; raise(3); } }
__attribute__((noinline)) void in_handler() {
    try { raise(6); }
    catch (E& a) {
        L l{5};
        try { L m{6}; raise(7); } catch (E& b) { printf("inner %d %d\n", a.id, b.id); }
        printf("outer still %d\n", a.id);
        try { throw; } catch (E& c) { printf("same %d\n", &c == &a); }
        printf("alive %d\n", a.id);
    }
}
__attribute__((noinline)) void deep() {
    try {
        L l{7};
        try { raise(8); }
        catch (int) { puts("no"); }
        catch (E& a) {
            try { L m{8}; raise(9); }
            catch (E& b) { L n{9}; try { raise(a.id + b.id); } catch (int) { puts("no"); } }
        }
    } catch (E& e) { printf("from three deep %d\n", e.id); }
}
struct Guard { ~Guard() { printf("in flight %d\n", __uncaught_exceptions()); try { raise(20); } catch (E&) { printf("inside %d\n", __uncaught_exceptions()); } printf("again %d\n", __uncaught_exceptions()); } };
int main() {
    try { pass_on(); } catch (E& e) { printf("main %d\n", e.id); }
    puts("--");
    try { replace(); } catch (E& e) { printf("main %d\n", e.id); }
    puts("--");
    in_handler();
    puts("--");
    deep();
    puts("--");
    try { Guard g; raise(10); } catch (E& e) { printf("main %d %d\n", e.id, __uncaught_exceptions()); }
    int sum = 0;
    for (int i = 0; i < 2000; i++) { try { try { throw i; } catch (int v) { if (v % 2) throw (long)v; sum++; } } catch (long v) { sum += 2; } }
    printf("%d %d\n", sum, __uncaught_exceptions());
    return 0;
}
"""}, stdout="""~L2
~L1
main 5
~E5
--
~L4
~E2
~L3
main 3
~E3
--
~L6
inner 6 7
~E7
outer still 6
same 1
alive 6
~L5
~E6
--
~L8
~L9
~E9
~E8
~L7
from three deep 17
~E17
--
in flight 1
inside 1
~E20
again 1
main 10 0
~E10
3000 0
""", unwinds=True)

case("a_long_unwind_restores_every_register", {"main.cpp": r"""
#include <stdio.h>
struct Undo { double* at; double v; ~Undo() { *at += v; } };
volatile int zero;
__attribute__((noinline)) double mix(double a, double b) { return a * 1.5 + b; }
__attribute__((noinline)) double small_frame(int n, double x) {
    if (n == 0) throw x;
    double a = mix(x, 1), b = mix(a, 2), c = mix(b, 3), d = mix(c, 4), e = mix(d, 5), f = mix(e, 6);
    double r = small_frame(n - 1, x + 1);
    return a + b + c + d + e + f + r;
}
__attribute__((noinline)) double big_frame(int n, double x) {
    volatile char space[70000];
    space[0] = (char)n; space[69999] = 1;
    double a = mix(x, space[0]);
    double r = small_frame(n, x) + a;
    return r + space[69999];
}
__attribute__((noinline)) double huge_frame(int n, double x) {
    volatile char space[700000];
    space[0] = (char)n; space[699999] = 1;
    return big_frame(n, x) + space[0] + space[699999];
}
struct alignas(64) Wide { double v[8]; };
__attribute__((noinline)) double aligned_frame(int n, double x) {
    Wide w = {{x, 1, 2, 3, 4, 5, 6, 7}};
    volatile Wide* p = &w;
    double undone = 0;
    if (((unsigned long long)&w & 63) != 0) return -1;
    try { Undo u{&undone, p->v[7]}; return huge_frame(n, p->v[0]); } catch (long) { return 0; } catch (double d) { if (d < 100) throw d + undone + p->v[6]; return d + undone; }
}
__attribute__((noinline)) double moving_frame(int n, double x) {
    char* space = (char*)_alloca(n * 1000 + 16);
    for (int i = 0; i < n * 1000 + 16; i++) space[i] = (char)i;
    double sum = 0;
    try { char* more = (char*)_alloca(n * 77 + 16); more[0] = 1; sum = aligned_frame(n, x) + more[0]; }
    catch (double d) { sum = d; }
    for (int i = 0; i < n * 1000 + 16; i++) sum += space[i] != (char)i;
    char* after = (char*)_alloca(n * 10 + 16);
    after[5] = 3;
    return sum + after[5];
}
int main() {
    double total = 0;
    long long a = 1, b = 2, c = 3, d = 4, e = 5, f = 6, g = 7, h = 8;
    double p = 1.25, q = 2.25, r = 3.25, s = 4.25, t = 5.25, u = 6.25, v = 7.25, w = 8.25, x = 9.25, y = 10.25;
    for (int i = 1; i < 6; i++) {
        a += i; b ^= a; c += b; d ^= c; e += d; f ^= e; g += f; h ^= g;
        p += i; q += p; r += q; s += r; t += s; u += t; v += u; w += v; x += w; y += x;
        total += moving_frame(i, i * 10);
        a += zero; p += zero;
    }
    printf("%g\n", total);
    printf("%lld %lld %lld %lld %lld %lld %lld %lld\n", a, b, c, d, e, f, g, h);
    printf("%g %g %g %g %g %g %g %g %g %g\n", p, q, r, s, t, u, v, w, x, y);
    return 0;
}
"""}, stdout="""245
16 24 42 50 96 94 195 143
16.25 43.5 103.25 224 451.5 855 1534.5 2629 4325.75 6870.5
""", unwinds=True)

case("noexcept_calls_terminate", {"main.cpp": r"""
#include <stdio.h>
#include <stdlib.h>
#include <exception>
struct L { ~L() { puts("~L"); } };
__attribute__((noinline)) void raise() { throw 1; }
__attribute__((noinline)) void promises() noexcept { L l; raise(); }
int main() {
    set_terminate([] { puts("terminated"); exit(9); });
    try { promises(); } catch (int) { puts("caught?"); }
    return 0;
}
"""}, status=9, stdout="terminated\n", unwinds=True)

case("a_destructor_that_throws_while_unwinding_ends_the_program", {"main.cpp": r"""
#include <stdio.h>
volatile bool ready = true;
__attribute__((noinline)) void raise(int v = 1) { if (ready) throw v; }
struct Bad { ~Bad() noexcept(false) { raise(2); } };
int main() {
    puts("start");
    try { try { Bad b; } catch (int v) { printf("alone it is caught: %d\n", v); } Bad b; raise(); } catch (...) { puts("caught?"); }
    return 0;
}
"""}, status=-6, stdout="start\nalone it is caught: 2\n", stderr="ucc-objrun: std::terminate was called", unwinds=True)

case("nothing_to_throw_again", {"main.cpp": "#include <stdio.h>\nint main() { puts(\"a\"); try { throw; } catch (...) { puts(\"b\"); } }\n"}, status=-6, stdout="a\n", stderr="std::terminate", unwinds=True)

case("constructors_and_arrays_that_fail_half_way", {"main.cpp": r"""
#include <stdio.h>
struct Part { static int count; int id; Part() : id(++count) { if (id == 4 || id == 9) throw id; printf("+%d ", id); } ~Part() { printf("-%d ", id); } };
int Part::count;
struct Whole { Part a, b; Part many[3]; Whole() { puts("whole"); } ~Whole() { puts("~whole"); } };
int main() {
    try { Whole w; } catch (int v) { printf("failed at %d\n", v); }
    try { Part* p = new Part[5]; delete[] p; puts("made"); } catch (int v) { printf("failed at %d\n", v); }
    { Whole w; }
    return 0;
}
"""}, stdout="""+1 +2 +3 -3 -2 -1 failed at 4
+5 +6 +7 +8 -8 -7 -6 -5 failed at 9
+10 +11 +12 +13 +14 whole
~whole
-14 -13 -12 -11 -10 """, unwinds=True)

case("the_runtime_helpers_that_build_arrays", {"main.cpp": r"""
#include <stdio.h>
extern "C" void __ehvec_ctor(void*, unsigned long long, unsigned long long, void (*)(void*), void (*)(void*));
extern "C" void __ehvec_dtor(void*, unsigned long long, unsigned long long, void (*)(void*));
static int made;
void make(void* p) { if (++made == 4) throw 4; *(int*)p = made; }
void unmake(void* p) { printf("-%d ", *(int*)p); }
int main() {
    int values[6];
    try { __ehvec_ctor(values, sizeof(int), 6, make, unmake); } catch (int v) { printf("failed at %d\n", v); }
    __ehvec_ctor(values, sizeof(int), 3, make, unmake);
    __ehvec_dtor(values, sizeof(int), 3, unmake);
    try { __ehvec_dtor(values, sizeof(int), 3, [](void* p) { if (*(int*)p == 6) throw 6; unmake(p); }); } catch (int v) { printf("failed at %d\n", v); }
    return 0;
}
"""}, stdout="-3 -2 -1 failed at 4\n-7 -6 -5 -7 -5 failed at 6\n", unwinds=True)

case("throwing_through_qsort_and_bsearch", {"main.cpp": r"""
#include <stdio.h>
#include <stdlib.h>
struct L { const char* n; ~L() { printf("~%s\n", n); } };
static int calls;
static int fussy(const void* a, const void* b) { L l{"compare"}; if (++calls == 3) throw calls; return *(const int*)a - *(const int*)b; }
static int nested(const void* a, const void* b) {
    int inner[3] = {3, 1, 2};
    if (++calls == 2) { try { calls = 0; qsort(inner, 3, 4, fussy); calls = 100; qsort(inner, 3, 4, fussy); } catch (int v) { printf("inner %d\n", v); throw 1.5; } }
    return *(const int*)a - *(const int*)b;
}
int main() {
    int numbers[8] = {5, 3, 9, 1, 7, 2, 8, 6}, key = 3;
    try { L l{"main"}; qsort(numbers, 8, sizeof(int), fussy); } catch (int v) { printf("caught %d\n", v); }
    calls = 2;
    try { bsearch(&key, numbers, 8, sizeof(int), fussy); } catch (int v) { printf("caught %d\n", v); }
    calls = 0;
    try { qsort(numbers, 8, sizeof(int), nested); } catch (double v) { printf("caught %g\n", v); }
    calls = 1000;
    qsort(numbers, 8, sizeof(int), nested);
    printf("%d %d\n", numbers[0], numbers[7]);
    return 0;
}
"""}, stdout="""~compare
~compare
~compare
~main
caught 3
~compare
caught 3
~compare
~compare
~compare
inner 3
caught 1.5
1 9
""", unwinds=True)

case("run_time_type_information", {"main.cpp": r"""
#include <stdio.h>
#include <typeinfo>
struct A { virtual ~A() {} int a = 1; };
struct B : A { int b = 2; };
struct C : A { int c = 3; };
struct D : B, C { int d = 4; };
struct V { virtual ~V() {} int v = 5; };
struct W : virtual V { int w = 6; };
struct X : virtual V { int x = 7; };
struct Y : W, X, private A { int y = 8; };
namespace n { class Q {}; enum E {}; }
template <class T> struct Box {};
struct Watch { V* self; bool ok; Watch(V* s) : self(s), ok(typeid(*s) == typeid(X)) {} };
int main() {
    D d; Y y;
    A* by_b = static_cast<B*>(&d); A* by_c = static_cast<C*>(&d);
    printf("%d %d %d\n", dynamic_cast<D*>(by_b) == &d, dynamic_cast<D*>(by_c) == &d, dynamic_cast<void*>(by_c) == &d);
    printf("%d %d\n", dynamic_cast<C*>(by_b) == static_cast<C*>(&d), dynamic_cast<W*>(by_b) == nullptr);
    V* v = &y;
    printf("%d %d %d\n", dynamic_cast<W*>(v) == static_cast<W*>(&y), dynamic_cast<X*>(static_cast<W*>(&y)) == static_cast<X*>(&y), dynamic_cast<A*>(v) == nullptr);
    C c; A* only = &c;
    printf("%d %d\n", dynamic_cast<B*>(only) == nullptr, dynamic_cast<C*>(only) == &c);
    try { dynamic_cast<B&>(*only); } catch (std::bad_cast& e) { printf("%s\n", e.what()); }
    try { A* none = nullptr; typeid(*none); } catch (std::exception& e) { printf("%s\n", e.what()); }
    printf("%s %s %s %s\n", typeid(*by_c).name(), typeid(n::Q).name(), typeid(n::E).name(), typeid(int).name());
    printf("%s %s %s\n", typeid(const char*).name(), typeid(unsigned long long).name(), typeid(*v).name());
    printf("%s\n", typeid(Box<int>).raw_name());
    printf("%d %d %d\n", typeid(*by_b) == typeid(D), typeid(int) == typeid(long), typeid(int).hash_code() == typeid(const int).hash_code());
    return 0;
}
"""}, stdout="""1 1 1
1 1
1 1 1
1 1
Bad dynamic_cast!
Attempted a typeid of nullptr pointer!
struct D class n::Q enum n::E int
char const * __ptr64 unsigned __int64 struct Y
.?AU?$Box@H@@
1 0 1
""", unwinds=True)

case("type_info_declared_without_its_bodies", {"main.cpp": r"""
#include <stdio.h>
class type_info { public: virtual ~type_info(); bool operator==(const type_info&) const; bool before(const type_info&) const; const char* name() const; const char* raw_name() const; unsigned long long hash_code() const; };
struct S { virtual ~S() {} };
struct T : S {};
int main() {
    T t; S& s = t;
    printf("%d %d %s %s %d\n", typeid(s) == typeid(T), typeid(s) == typeid(S), typeid(s).name(), typeid(s).raw_name(), typeid(s).hash_code() == typeid(T).hash_code());
    return 0;
}
"""}, stdout="1 0 struct T .?AUT@@ 1\n")

case("the_standard_exceptions", {"main.cpp": r"""
#include <stdio.h>
#include <new>
#include <exception>
#include <stdexcept>
struct Mine : std::exception { const char* what() const noexcept override { return "mine"; } };
volatile unsigned long long too_many = 1ull << 60;
int main() {
    try { throw Mine(); } catch (const std::exception& e) { puts(e.what()); }
    try { throw std::runtime_error("run time"); } catch (const std::logic_error&) { puts("no"); } catch (const std::exception& e) { puts(e.what()); }
    try { try { throw std::out_of_range("range"); } catch (std::logic_error& e) { printf("%s\n", e.what()); throw; } } catch (std::out_of_range e) { puts(e.what()); }
    try { char* p = new char[too_many]; p[0] = 1; } catch (std::bad_alloc& e) { puts(e.what()); }
    try { throw std::bad_alloc(); } catch (std::bad_alloc e) { puts(e.what()); }
    printf("%d\n", new (std::nothrow) char[too_many] == nullptr);
    return 0;
}
"""}, stdout="mine\nrun time\nrange\nrange\nbad allocation\nbad allocation\n1\n", unwinds=True)

case("structured_exceptions", {"main.c": r"""
#include <stdio.h>
typedef unsigned long DWORD;
typedef struct Record { DWORD code, flags; struct Record* nested; void* address; DWORD count; unsigned long long info[15]; } Record;
typedef struct { Record* record; void* context; } Pointers;
void RaiseException(DWORD, DWORD, DWORD, const unsigned long long*);
#define GetExceptionCode _exception_code
#define GetExceptionInformation() ((Pointers*)_exception_info())
unsigned long _exception_code(void); void* _exception_info(void); int _abnormal_termination(void);
int trace(const char* text, int result) { puts(text); return result; }
int look(Pointers* p, int* seen) { *seen = (int)p->record->info[1]; return p->record->code == 0xE0000001 && p->record->count == 2; }
__attribute__((noinline)) void raise(DWORD code) { unsigned long long info[2] = {5, 77}; RaiseException(code, 0, 2, info); puts("went on"); }
__attribute__((noinline)) int filters(void) {
    int seen = 0;
    __try {
        __try { raise(0xE0000001); }
        __except (trace("inner filter", 0)) { puts("no"); }
        puts("not here");
    } __except (look(GetExceptionInformation(), &seen)) { printf("handler %lx seen %d\n", GetExceptionCode(), seen); }
    return seen;
}
__attribute__((noinline)) void finallys(int how) {
    __try {
        __try {
            __try { if (how == 1) raise(0xE0000002); if (how == 2) __leave; if (how == 3) return; puts("body"); }
            __finally { printf("first finally %d\n", _abnormal_termination() != 0); }
            puts("between");
        } __finally { printf("second finally %d\n", _abnormal_termination() != 0); if (how == 4) raise(0xE0000004); }
    } __except (1) { printf("taken %lx\n", GetExceptionCode()); }
    puts("done");
}
__attribute__((noinline)) void collide(void) {
    __try {
        __try {
            __try { __try { raise(0xE0000005); } __except (trace("asked once", 0)) {} }
            __finally { puts("raise another"); raise(0xE0000006); }
        } __finally { puts("outer finally"); }
    } __except (trace("filter", GetExceptionCode() == 0xE0000006 ? 1 : 1)) { printf("taken %lx\n", GetExceptionCode()); }
}
__attribute__((noinline)) void in_a_filter(void) {
    int n = 0;
    __try { __try { raise(0xE0000007); } __except (n++ == 0 ? (raise(0xE0000008), 0) : 0) {} }
    __except (GetExceptionCode() == 0xE0000008) { printf("from the filter %lx\n", GetExceptionCode()); }
}
int main(void) {
    printf("%d\n", filters());
    for (int how = 0; how < 5; how++) { printf("- %d\n", how); finallys(how); }
    collide();
    in_a_filter();
    __try { raise(0xE0000009); } __except (-1) { puts("no"); }
    return 0;
}
"""}, stdout="""inner filter
handler e0000001 seen 77
77
- 0
body
first finally 0
between
second finally 0
done
- 1
first finally 1
second finally 1
taken e0000002
done
- 2
first finally 0
between
second finally 0
done
- 3
first finally 1
second finally 1
- 4
body
first finally 0
between
second finally 0
taken e0000004
done
asked once
filter
raise another
filter
outer finally
taken e0000006
from the filter e0000008
went on
""", unwinds=True)

case("faults_become_structured_exceptions", {"main.c": r"""
#include <stdio.h>
#include <string.h>
unsigned long _exception_code(void); void* _exception_info(void);
typedef struct { struct { unsigned long code, flags; void* nested; char* address; unsigned long count; unsigned long long info[15]; }* record; char* context; } Pointers;
static unsigned long long info0, info1;
static int keep(Pointers* p) { info0 = p->record->info[0]; info1 = p->record->info[1]; return 1; }
static int skip_int3(Pointers* p) { if (*(unsigned char*)p->record->address != 0xCC) return 1; *(char**)(p->context + 0xF8) += 1; return -1; }
static int repair(Pointers* p, int** where, int* good) { *where = good; *(unsigned long long*)(p->context + 0x90) = 0; return 0; }
#define TRY(what, ...) __try { __VA_ARGS__; puts("not reached"); } __except (keep(_exception_info())) { printf("%s %lx\n", what, _exception_code()); }
volatile int zero, one = 1;
int* volatile null;
__attribute__((noinline)) int read(int* p) { return *p; }
__attribute__((noinline)) double leaf(double x, volatile int* p) { double y = x * 3; *p = 1; return y; }
__attribute__((noinline)) void divide(void) { zero = one / zero; }
__attribute__((noinline)) void trap(void) { __builtin_trap(); }
__attribute__((noinline)) void breakpoint(void) { __debugbreak(); puts("next"); }
typedef void (*Function)(void);
Function volatile nowhere;
int main(void) {
    volatile double kept = 1.5;
    TRY("read", read(null));
    printf("%llu %llx\n", info0, info1);
    TRY("write", leaf(2, (int*)0x1230));
    printf("%llu %llx\n", info0, info1);
    TRY("divide", divide());
    TRY("trap", trap());
    TRY("call", nowhere());
    printf("%llu %llx\n", info0, info1);
    TRY("in the runtime", strlen((char*)null));
    char buffer[8] = "x";
    TRY("copy", strcpy((char*)null, buffer));
    __try { breakpoint(); puts("past the breakpoint"); } __except (skip_int3(_exception_info())) { puts("no"); }
    printf("%g\n", kept);
    return 0;
}
"""}, stdout="""read c0000005
0 0
write c0000005
1 1230
divide c0000094
trap c000001d
call c0000005
8 0
in the runtime c0000005
copy c0000005
next
past the breakpoint
1.5
""", unwinds=True)

case("a_fault_in_a_callback", {"main.c": r"""
#include <stdio.h>
#include <stdlib.h>
unsigned long _exception_code(void);
int* volatile null;
__attribute__((noinline)) static int read(const int* p) { return *(*p == 9 ? null : p); }
static int compare(const void* a, const void* b) { int r = 0; __try { r = *(int*)a - read(b); } __finally { puts("finally"); } return r; }
int main(void) {
    int v[4] = {4, 9, 2, 1};
    __try { qsort(v, 4, 4, compare); } __except (_exception_code() == 0xC0000005) { puts("taken"); }
    __try { qsort((void*)8, 4, 4, compare); } __except (_exception_code() == 0xC0000005) { puts("taken again"); }
    return 0;
}
"""}, stdout="finally\ntaken\ntaken again\n", unwinds=True)

case("structured_exceptions_pass_cxx_frames", {"seh.cpp": r"""
#include <stdio.h>
extern "C" void RaiseException(unsigned long, unsigned long, unsigned long, const unsigned long long*);
extern "C" unsigned long _exception_code();
struct L { int i; ~L() { printf("~L%d\n", i); } };
__attribute__((noinline)) void raise(int how) { if (how) throw 5; RaiseException(0xE0000001, 0, 0, 0); }
__attribute__((noinline)) void cxx(int how) { try { L l{how}; raise(how); } catch (long) { puts("no"); } catch (...) { puts("caught all"); throw; } }
__attribute__((noinline)) void seh(int how) { __try { cxx(how); } __finally { puts("finally"); } }
__attribute__((noinline)) unsigned long guard(int how) { __try { seh(how); } __except (_exception_code() != 1) { return _exception_code(); } return 0; }
int main() {
    printf("%lx\n", guard(0));
    printf("%lx\n", guard(1));
    try { seh(1); } catch (int v) { printf("int %d\n", v); }
    return 0;
}
"""}, stdout="""finally
e0000001
~L1
caught all
finally
e06d7363
~L1
caught all
finally
int 5
""", unwinds=True)

case("longjmp_runs_the_clean_up_it_passes", {"main.cpp": r"""
#include <stdio.h>
#include <setjmp.h>
#include <stdlib.h>
struct L { int i; ~L() { printf("~L%d\n", i); } };
static jmp_buf buffer;
__attribute__((noinline)) void jump(int v) { longjmp(buffer, v); }
__attribute__((noinline)) void through(int v) { L l{v}; jump(v); }
__attribute__((noinline)) void finally_too(int v) { __try { through(v); } __finally { puts("finally"); } }
static int compare(const void*, const void*) { jump(4); return 0; }
int main() {
    volatile int round = 0;
    int came = setjmp(buffer);
    round = round + 1;
    printf("round %d came %d\n", round, came);
    if (round == 1) through(1);
    if (round == 2) finally_too(2);
    if (round == 3) { try { throw 1; } catch (int) { jump(3); } }
    int v[3] = {3, 2, 1};
    if (round == 4) qsort(v, 3, 4, compare);
    try { throw 2; } catch (int e) { printf("still works %d\n", e); }
    return 0;
}
"""}, stdout="""round 1 came 0
~L1
round 2 came 1
~L2
finally
round 3 came 2
round 4 came 3
round 5 came 4
still works 2
""", unwinds=True)

case("an_uncaught_structured_exception_is_reported", {"main.c": "void RaiseException(unsigned long, unsigned long, unsigned long, void*);\nint main(void) { RaiseException(0xE0001234, 0, 0, 0); return 0; }\n"}, status=121,
     stderr="ucc-objrun: an uncaught structured exception 0xE0001234 ended the program, raised in main+0x", unwinds=True)

case("local_unwind_runs_the_finally_blocks_it_leaves", {"main.c": r"""
#include <stdio.h>
void _local_unwind(void* frame, void* target);
int _abnormal_termination(void);
volatile int yes = 1;
__attribute__((noinline)) void leave(void* frame, void* target) { if (yes) _local_unwind(frame, target); puts("no"); }
__attribute__((noinline)) void inner(void* frame, void* target) { __try { leave(frame, target); } __finally { printf("callee's %d\n", _abnormal_termination() != 0); } }
__attribute__((noinline)) int function(void) {
    void* frame;
    void* volatile target = &&out;
    __asm__("movq %%rsp, %0" : "=r"(frame));  // (which is the frame's name to an unwinder, where nothing moves rsp)
    if (!yes) goto *target;
    // (The store keeps the call's return address out of the next guarded range, which clang's tables would count it in.)
    __try { __try { inner(frame, target); yes = 1; } __finally { printf("inner %d\n", _abnormal_termination() != 0); } }
    __finally { puts("outer"); }
    puts("not here");
out:
    puts("arrived");
    return 5;
}
int main(void) { printf("%d\n", function()); return 0; }
"""}, stdout="callee's 1\ninner 1\nouter\narrived\n5\n", unwinds=True)

case("containers_clean_up_when_an_element_throws", {"main.cpp": r"""
#include <stdio.h>
#include <string>
#include <vector>
#include <stdexcept>
struct Element { std::string name; int* live; Element(const char* n, int* l) : name(n), live(l) { ++*live; } Element(const Element& e) : name(e.name), live(e.live) { if (*live > 9) throw std::length_error("too many " + name); ++*live; } ~Element() { --*live; } };
int main() {
    int live = 0;
    try {
        std::vector<Element> all;
        for (int i = 0; i < 100; i++) all.push_back(Element("element", &live));
    } catch (const std::exception& e) { printf("%s, %d left\n", e.what(), live); }
    return 0;
}
"""}, stdout="too many element, 0 left\n", unwinds=True)

case("chained_unwind_information_and_what_it_restores", {"main.cpp": r"""
#include <stdio.h>
// `clobber` keeps rsi in a chained part of its unwind information, rbx and xmm6 in the first, and calls
// raise() with all three changed. `check` has known values in them around a call of a function that
// catches: they are right after it only if the unwinder brought them back.
__asm__(R"(
    .text
    .globl clobber
    .def clobber; .scl 2; .type 32; .endef
    .seh_proc clobber
clobber:
    pushq %rbx
    .seh_pushreg %rbx
    subq $0x60, %rsp
    .seh_stackalloc 0x60
    movaps %xmm6, 0x20(%rsp)
    .seh_savexmm %xmm6, 0x20
    .seh_endprologue
    xorl %ebx, %ebx
    .seh_startchained
    movq %rsi, 0x40(%rsp)
    .seh_savereg %rsi, 0x40
    .seh_endprologue
    movq $-1, %rsi
    pxor %xmm6, %xmm6
    callq raise
    nop
    movq 0x40(%rsp), %rsi
    .seh_endchained
    movaps 0x20(%rsp), %xmm6
    addq $0x60, %rsp
    popq %rbx
    retq
    .seh_endproc

    .globl check
    .def check; .scl 2; .type 32; .endef
    .seh_proc check
check:
    pushq %rbx
    .seh_pushreg %rbx
    pushq %rsi
    .seh_pushreg %rsi
    subq $0x38, %rsp
    .seh_stackalloc 0x38
    movaps %xmm6, 0x20(%rsp)
    .seh_savexmm %xmm6, 0x20
    .seh_endprologue
    movl $1111, %ebx
    movl $2222, %esi
    movl $3333, %eax
    movd %eax, %xmm6
    callq catches
    movd %xmm6, %eax
    addl %ebx, %eax
    addl %esi, %eax
    movaps 0x20(%rsp), %xmm6
    addq $0x38, %rsp
    popq %rsi
    popq %rbx
    retq
    .seh_endproc
)");
extern "C" void clobber();
extern "C" int check();
extern "C" void raise() { throw 5; }
extern "C" void catches() { try { clobber(); } catch (int v) { printf("caught %d\n", v); } }
int main() { printf("%d\n", check()); return 0; }
"""}, stdout="caught 5\n6666\n", unwinds=True)

case("an_exception_from_one_object_caught_in_another", {
    "error.h": "struct Error { int code; Error(int c); Error(const Error&); ~Error(); };\nvoid fail(int);\n",
    "main.cpp": "#include <stdio.h>\n#include \"error.h\"\nint main() { try { fail(12); } catch (const Error& e) { printf(\"%d\\n\", e.code); } return 0; }\n",
    "other.cpp": "#include <stdio.h>\n#include \"error.h\"\nError::Error(int c) : code(c) {}\nError::Error(const Error& e) : code(e.code) {}\nError::~Error() { puts(\"~Error\"); }\nvoid fail(int c) { throw Error(c); }\n"},
    stdout="12\n~Error\n", unwinds=True)


case("imported_and_thread_local_addresses_in_constants", {
    "main.cpp": r"""
#include <stdio.h>
struct __declspec(dllimport) Widget { int n; int twice(int v); int thrice(int v); };
struct Bound { int (Widget::*call)(int); int extra; };
extern __declspec(dllimport) int imported_value;
__declspec(dllimport) int imported_function(int);
struct Addresses { int* a; int (*f)(int); int n; int* b[9]; };
__declspec(noinline) int use(Widget* w, Bound b) { return (w->*b.call)(4) + b.extra; }
__declspec(noinline) int sum(const Addresses& t) { return *t.a + t.f(3) + t.n + *t.b[7]; }
__declspec(noinline) Bound pick(bool other) { Bound one = {&Widget::twice, 1}, two = {&Widget::thrice, 2}; return other ? two : one; }
extern "C" int read_them();
int main() {
    printf("%d\n", read_them());
    Widget w = {5};
    printf("%d %d\n", use(&w, pick(false)), use(&w, pick(true)));
    Addresses t = {&imported_value, imported_function, 1000, {0, 0, 0, 0, 0, 0, 0, &imported_value, 0}};
    printf("%d\n", sum(t));
    return 0;
}
""",
    "other.cpp": r"""
struct Widget { int n; int twice(int v); int thrice(int v); };
int Widget::twice(int v) { return n + 2 * v; }
int Widget::thrice(int v) { return n + 3 * v; }
int imported_value = 77;
extern "C" int imported = 5;
int imported_function(int v) { return v * v; }
""",
    "tls.ll": r"""
target triple = "x86_64-pc-windows-msvc"
@mine = thread_local global [2 x i32] [i32 7, i32 8]
@imported = external dllimport global i32
define internal void @fill(ptr %p) noinline {
  store <2 x ptr> <ptr @mine, ptr @imported>, ptr %p
  %q = getelementptr i8, ptr %p, i64 16
  store { [2 x ptr], i32 } { [2 x ptr] [ptr getelementptr (i8, ptr @mine, i64 4), ptr null], i32 9 }, ptr %q
  ret void
}
define i32 @read_them() {
  %p = alloca [5 x ptr], align 16
  call void @fill(ptr %p)
  %a = load ptr, ptr %p
  %q = getelementptr i8, ptr %p, i64 16
  %b = load ptr, ptr %q
  %x = load i32, ptr %a
  %y = load i32, ptr %b
  %z = mul i32 %x, 10
  %r = add i32 %z, %y
  ret i32 %r
}
"""""}, stdout="78\n14 19\n1163\n")

case("values_chosen_where_an_exception_passes_handlers", {"main.cpp": r"""
#include <stdio.h>
struct Big { long long a[5]; Big(int x) { for (int i = 0; i < 5; i++) a[i] = x + i; } ~Big() { printf("~%d ", (int)a[2]); } };
struct A { int v; };
__declspec(noinline) int thrower(int k) { if (k % 5 == 0) throw k; if (k % 7 == 0) throw A{k}; return k + 1; }
// A variable assigned between two calls that throw past two lists of handlers.
__declspec(noinline) int two_lists(int a, int b) {
    int c = a ^ b;
    try {
        try { try { a = thrower(b + 9); int v = a; v = thrower(b + 2); } catch (Big&) {} } catch (Big&) {}
        Big o(thrower(c + 4));
    } catch (...) {}
    return a + b;
}
// A handler that goes on in a loop, where its value lives across calls.
__declspec(noinline) int in_a_loop(int a, int b) {
    int c = a ^ b;
    for (int i = 0; i < 4; i++) {
        if (b % 3) continue;
        try {
            try { c = thrower(c + 3); Big o(thrower(c)); } catch (...) { if (c % 3 == 0) break; }
            b = thrower(c + a);
        } catch (A&) {}
    }
    return a * 100 + b * 10 + c;
}
// A clean-up between the call and the handlers it passes.
__declspec(noinline) int through_a_clean_up(int a, int b) {
    int c = a ^ b;
    for (int i = 0; i < 2; i++) {
        try {
            try { Big o(b); int v = thrower(a + 10); b = 1; } catch (const char*) { if (c % 3 == 0) break; }
            a = thrower(c + 18);
        } catch (...) {}
    }
    return a * 10 + b;
}
int main() {
    int (*tests[])(int, int) = {two_lists, in_a_loop, through_a_clean_up};
    for (auto test : tests) {
        for (int i = 0; i < 12; i++) {
            try { printf("%d ", test(i, 7 - i)); } catch (int e) { printf("int %d ", e); } catch (A& e) { printf("A %d ", e.v); }
        }
        puts("");
    }
    return 0;
}
"""}, stdout="~14 24 7 7 ~14 18 16 ~14 14 7 ~14 10 8 7 4 7 \n"
           "77 197 257 347 527 527 617 707 781 871 int 5 1051 \n"
           "~9 ~9 7 ~8 ~3 11 ~7 ~3 21 ~6 ~3 31 ~5 ~5 43 ~4 ~4 52 ~3 ~3 61 ~2 ~3 71 ~1 ~3 101 ~0 ~3 101 ~-1 ~-1 97 ~-2 ~-2 106 \n", unwinds=True)

case("throwing_out_of_coroutines", {"main.cpp": r"""
#include <stdio.h>
#include <stdlib.h>
namespace std {
template <class R, class...> struct coroutine_traits { using promise_type = typename R::promise_type; };
template <class P = void> struct coroutine_handle;
template <> struct coroutine_handle<void> {
    void* at;
    static coroutine_handle from_address(void* p) { return {p}; }
    void resume() { __builtin_coro_resume(at); }
    void destroy() { __builtin_coro_destroy(at); }
    bool done() { return __builtin_coro_done(at); }
};
template <class P> struct coroutine_handle : coroutine_handle<void> {
    static coroutine_handle from_address(void* p) { coroutine_handle h; h.at = p; return h; }
    static coroutine_handle from_promise(P& p) { return from_address(__builtin_coro_promise(&p, alignof(P), true)); }
    P& promise() { return *(P*)__builtin_coro_promise(at, alignof(P), false); }
};
struct suspend_always { bool await_ready() noexcept { return false; } void await_suspend(coroutine_handle<>) noexcept {} void await_resume() noexcept {} };
struct suspend_never { bool await_ready() noexcept { return true; } void await_suspend(coroutine_handle<>) noexcept {} void await_resume() noexcept {} };
}
struct Noisy { int id; Noisy(int i) : id(i) { printf("+%d ", id); } Noisy(const Noisy& o) : id(o.id + 100) { printf("c%d ", id); } ~Noisy() { printf("-%d ", id); } };
struct Numbers {
    struct promise_type {
        int value; int caught;
        Numbers get_return_object() { return {std::coroutine_handle<promise_type>::from_promise(*this)}; }
        std::suspend_always initial_suspend() { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        std::suspend_always yield_value(int v) { value = v; return {}; }
        void return_void() {}
        void unhandled_exception() { try { throw; } catch (int e) { caught = e; } catch (const char*) { throw; } }
    };
    std::coroutine_handle<promise_type> h;
};
__declspec(noinline) int risky(int v) { if (v == 3) throw 30; if (v == 5) throw "five"; return v * 2; }
Numbers count(int from, Noisy kept) {
    Noisy outer(from);
    for (int i = from;; i++) {
        Noisy inner(i * 10);
        try {
            co_yield risky(i);
        } catch (int e) {
            Noisy handler(e + 1);
            printf("[%d %d] ", e, kept.id);
            if (from == 3) throw e + kept.id;
        }
        co_yield -i;
    }
}
int drive(int from, int steps) {
    Numbers n = count(from, Noisy(7));
    n.h.promise().caught = 0;
    int sum = 0;
    try {
        for (int i = 0; i < steps && !n.h.done(); i++) {
            n.h.resume();
            if (!n.h.done()) printf("= %d\n", n.h.promise().value), sum += n.h.promise().value;
        }
    } catch (const char* s) {
        printf("out %s ", s);
    }
    printf("done %d caught %d ", n.h.done(), n.h.promise().caught);
    n.h.destroy();
    printf("sum %d\n", sum);
    return sum;
}
int main() { drive(1, 3); drive(2, 9); drive(3, 4); return 0; }
"""}, stdout="""+7 c107 -7 +1 +10 = 2
= -1
-10 +20 = 4
done 0 caught 0 -20 -1 -107 sum 5
+7 c107 -7 +2 +20 = 4
= -2
-20 +30 +31 [30 107] -31 = -3
-30 +40 = 8
= -4
-40 +50 -50 -2 out five done 1 caught 0 -107 sum 3
+7 c107 -7 +3 +30 +31 [30 107] -31 -30 -3 done 1 caught 137 -107 sum 0
""", unwinds=True)


def run_case(objrun, clang, name, level, folder, interpreted=False, backend=None):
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
        obj = os.path.join(folder, file + (".ll" if interpreted else ".ir.ll" if backend else ".obj"))
        language = ["-x", "c", "-std=gnu17"] if file.endswith(".c") else ["-x", "ir"] if file.endswith(".ll") else ["-x", "c++", "-std=c++20", "-fexceptions", "-fcxx-exceptions", "-fms-extensions"]
        built = subprocess.run([clang, "--target=x86_64-pc-windows-msvc", "-nostdinc", "-isystem", SYSROOT, "-isystem", SYSROOT + "_cxx", "-w", level, "-fno-builtin", *(["-Xclang", "-disable-llvm-passes"] if backend and level == "-O0" else []), *(["-S", "-emit-llvm"] if interpreted or backend else ["-c"]),
                                *language, file, "-o", obj], cwd=folder, capture_output=True, text=True)
        if built.returncode != 0:
            return f"clang: {built.stderr}"
        if backend:
            module, obj = obj, os.path.join(folder, file + ".obj")
            built = subprocess.run([backend, "compile", module, "-o", obj], cwd=folder, capture_output=True, text=True)
            if built.returncode != 0:
                return f"ucc-backend: {built.stderr}"
        objects.append(obj)
    command = [objrun] + (["--entry", entry] if entry else []) + objects + (["--", *arguments] if arguments else [])
    try:
        ran = subprocess.run(command, cwd=folder, capture_output=True, text=True, timeout=60)  # (one takes 12 in a build with the address sanitizer)
    except subprocess.TimeoutExpired as e:
        return f"still running after 60 seconds\nstdout: {e.stdout}\nstderr: {e.stderr}"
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
    backend = None
    if "--backend" in arguments:
        at = arguments.index("--backend")
        backend = os.path.abspath(arguments[at + 1])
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
    with open("/proc/cpuinfo", encoding="utf-8") as f:
        cpu = f.read()
    for name in CASES:
        if only and not any(o in name for o in only):
            continue
        if name in NEEDS and NEEDS[name] not in cpu:
            print(f"skip {name}: this machine has no {NEEDS[name]}")
            continue
        runs = [("-O0", False, None), ("-O2", False, None), ("-O0", True, None), ("-O2", True, None)]
        if backend:
            runs += [("-O0", False, backend), ("-O2", False, backend)]
        for level, interpreted, ours in runs:
            if (interpreted and name in NOT_INTERPRETED) or (ours and name in NOT_OURS) or (name in ONLY_OURS and not (ours and level == "-O0")):
                continue
            folder = tempfile.mkdtemp(prefix="uc-objrun-")
            try:
                why = run_case(objrun, clang, name, level, folder, interpreted, ours)
            finally:
                shutil.rmtree(folder, ignore_errors=True)
            print(f"{'ok  ' if why is None else 'FAIL'} {name} {level}{' interpreted' if interpreted else ' our backend' if ours else ''}")
            if why is not None:
                failed += 1
                print("    " + why.replace("\n", "\n    "))
    print(f"{failed} failed" if failed else "all passed")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
