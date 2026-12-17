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

case("recursion_a_hundred_thousand_deep", r"""
#include <stdio.h>
int depth(int n, volatile int* sink) { *sink = n; return n == 0 ? 0 : 1 + depth(n - 1, sink); }
int main(void) { volatile int sink = 0; printf("%d\n", depth(100000, &sink)); return 0; }
""", stdout="100000\n")

case("abort_ends_by_its_signal", "#include <stdlib.h>\n#include <stdio.h>\nint main(void) { printf(\"flushed\\n\"); abort(); }\n", status=-6, stdout="flushed\n")

case("an_undefined_symbol_is_refused", "int missing_function(int);\nint main(void) { return missing_function(1); }\n", status=120, stderr="ucc-objrun: undefined symbol: missing_function")

case("a_symbol_defined_twice_is_refused", {"main.c": "int twice = 1;\nint main(void) { return 0; }\n", "other.c": "int twice = 2;\n"}, status=120,
     stderr="ucc-objrun: defined twice: twice")

case("a_throw_is_not_supported", {"main.cpp": "int main() { try { throw 1; } catch (int) { return 0; } return 1; }\n"}, status=121,
     stderr="ucc-objrun: not supported: a C++ exception was thrown")


# Cases the interpreter gives another answer for, and why.
NOT_INTERPRETED = {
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
        obj = os.path.join(folder, file + (".ll" if interpreted else ".obj"))
        language = ["-x", "c", "-std=gnu17"] if file.endswith(".c") else ["-x", "c++", "-std=c++20", "-fexceptions", "-fcxx-exceptions"]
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
