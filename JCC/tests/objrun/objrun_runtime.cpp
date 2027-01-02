// jcc-objrun's stand-in C runtime: the names a loaded Windows object leaves undefined, as
// functions that take their arguments the Windows x64 way and do the work with the host's C
// library. It is the runtime tests/conformance/sysroot/include declares (the C library the test
// programs are compiled against), plus what the compiler itself calls (__chkstk, 128-bit
// division, operator new, the guards of function-local statics).
//
// Where Windows and the host differ, Windows wins: `long` is 32 bits (strtol, labs, "%ld"), a
// va_list is a pointer to 8-byte slots (so printf and sscanf read their arguments themselves),
// rand() is the Windows runtime's generator, the clocks count readings instead of time (so a run
// is the same every time), and a callback (qsort's comparison, an atexit
// function) is called the Windows way. FILE, time_t, struct tm and struct timespec are the host's,
// as the sysroot's headers lay them out.
//
// The loaded program's heap is the host's malloc: it is the program under test that allocates,
// not this tool (whose own memory is objrun.cpp's arena). What the program is given is zero: a
// program that reads memory before writing it (GCC's 941014-2.c prints such a value) then does
// the same from one run to the next and under every backend, where the host's malloc would hand
// it whatever was freed last.
#include "objrun.h"

#if UC_OBJRUN_SUPPORTED

#include <cctype>
#include <cerrno>
#include <climits>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <emmintrin.h>
#include <malloc.h>
#include <sys/time.h>
#include <unistd.h>

using namespace uc;

// ---- pieces that have to be assembly ------------------------------------------------------------
//
// __chkstk: called with the frame's size in rax before a frame larger than a page is made; touches
// each page so the stack grows in order. Keeps every register but r10 and r11, as Windows' does.
// setjmp (longjmp is in objrun_unwind.cpp): rcx is the buffer (256 bytes), which gets the registers a Windows function
// keeps: rbx rbp rsi rdi r12-r15, rsp, the return address, mxcsr, the x87 control word, xmm6-15.
__asm__(R"(
    .pushsection .text
    .globl uc_rt_chkstk
    .type uc_rt_chkstk, @function
uc_rt_chkstk:
    push %rcx
    push %rax
    cmp $0x1000, %rax
    lea 24(%rsp), %rcx
    jb 2f
1:  sub $0x1000, %rcx
    test %rcx, (%rcx)
    sub $0x1000, %rax
    cmp $0x1000, %rax
    ja 1b
2:  sub %rax, %rcx
    test %rcx, (%rcx)
    pop %rax
    pop %rcx
    ret
    .size uc_rt_chkstk, .-uc_rt_chkstk

    .globl uc_rt_setjmp
    .type uc_rt_setjmp, @function
uc_rt_setjmp:
    mov %rbx, 0(%rcx)
    mov %rbp, 8(%rcx)
    mov %rsi, 16(%rcx)
    mov %rdi, 24(%rcx)
    mov %r12, 32(%rcx)
    mov %r13, 40(%rcx)
    mov %r14, 48(%rcx)
    mov %r15, 56(%rcx)
    lea 8(%rsp), %rax
    mov %rax, 64(%rcx)
    mov (%rsp), %rax
    mov %rax, 72(%rcx)
    stmxcsr 80(%rcx)
    fnstcw 84(%rcx)
    movdqu %xmm6, 96(%rcx)
    movdqu %xmm7, 112(%rcx)
    movdqu %xmm8, 128(%rcx)
    movdqu %xmm9, 144(%rcx)
    movdqu %xmm10, 160(%rcx)
    movdqu %xmm11, 176(%rcx)
    movdqu %xmm12, 192(%rcx)
    movdqu %xmm13, 208(%rcx)
    movdqu %xmm14, 224(%rcx)
    movdqu %xmm15, 240(%rcx)
    xor %eax, %eax
    ret
    .size uc_rt_setjmp, .-uc_rt_setjmp
    .popsection
    .section .note.GNU-stack,"",@progbits
    .text
)");

extern "C" {
// Read by a sanitizer's runtime when the runner is built with one: what the loaded program leaks, or asks
// malloc for, is its own affair.
const char* __asan_default_options();
const char* __asan_default_options() { return "detect_leaks=0:allocator_may_return_null=1"; }
const char* __tsan_default_options();
const char* __tsan_default_options() { return "allocator_may_return_null=1"; }

float _Complex __mulsc3(float, float, float, float);
float _Complex __divsc3(float, float, float, float);
double _Complex __muldc3(double, double, double, double);
double _Complex __divdc3(double, double, double, double);
void uc_rt_chkstk();
void uc_rt_setjmp();
}

namespace {

using MsVaList = const u64*;  // a Windows va_list: the address of the next 8-byte argument slot

// ---- printf -------------------------------------------------------------------------------------

// Where formatted text goes: a FILE, or a buffer that keeps what fits and counts all of it.
struct Sink {
    FILE* file;
    char* buffer;
    u64 capacity;
    u64 length;
};
UC_ASSERT_PLAIN_DATA(Sink);

void sink_write(Sink* sink, const char* data, u64 n) {
    if (sink->file) {
        fwrite(data, 1, n, sink->file);
    } else if (sink->length < sink->capacity) {
        memcpy(sink->buffer + sink->length, data, min_of(n, sink->capacity - sink->length));
    }
    sink->length += n;
}

void sink_pad(Sink* sink, char c, i64 n) {
    for (; n > 0; n--) sink_write(sink, &c, 1);
}

// One conversion's number goes through the host's snprintf into this (a wider one is cut short).
char g_number[65536];

// A UTF-16 string as UTF-8, into g_number: "%ls". Returns its length.
u64 narrow(const u16* wide, u64 limit) {
    u64 n = 0;
    for (u64 i = 0; wide[i] && i < limit && n + 4 < sizeof(g_number); i++) {
        u32 c = wide[i];
        if (c >= 0xD800 && c < 0xDC00 && wide[i + 1] >= 0xDC00 && wide[i + 1] < 0xE000) {
            c = 0x10000 + ((c - 0xD800) << 10) + (wide[i + 1] - 0xDC00);
            i++;
        }
        if (c < 0x80) {
            g_number[n++] = static_cast<char>(c);
        } else if (c < 0x800) {
            g_number[n++] = static_cast<char>(0xC0 | (c >> 6));
            g_number[n++] = static_cast<char>(0x80 | (c & 63));
        } else if (c < 0x10000) {
            g_number[n++] = static_cast<char>(0xE0 | (c >> 12));
            g_number[n++] = static_cast<char>(0x80 | ((c >> 6) & 63));
            g_number[n++] = static_cast<char>(0x80 | (c & 63));
        } else {
            g_number[n++] = static_cast<char>(0xF0 | (c >> 18));
            g_number[n++] = static_cast<char>(0x80 | ((c >> 12) & 63));
            g_number[n++] = static_cast<char>(0x80 | ((c >> 6) & 63));
            g_number[n++] = static_cast<char>(0x80 | (c & 63));
        }
    }
    return n;
}

// printf's work, with the arguments read from Windows slots and each sized as Windows sizes it:
// "l" is 32 bits for integers, "L" is a double, "I64" is 64 bits, "%p" is 16 hex digits.
int format(Sink* sink, const char* f, MsVaList args) {
    while (*f) {
        if (*f != '%') {
            const char* end = strchrnul(f, '%');
            sink_write(sink, f, static_cast<u64>(end - f));
            f = end;
            continue;
        }
        const char* start = f++;
        char spec[64] = {'%'};
        u32 spec_len = 1;
        bool left = false;
        while (*f == '-' || *f == '+' || *f == ' ' || *f == '#' || *f == '0') {
            if (*f == '-') left = true;
            if (spec_len < 8) spec[spec_len++] = *f;
            f++;
        }
        i64 width = -1, precision = -1;
        if (*f == '*') {
            width = static_cast<i32>(*args++);
            if (width < 0) {
                left = true;
                if (spec_len < 9) spec[spec_len++] = '-';
                width = -width;
            }
            f++;
        } else if (*f >= '0' && *f <= '9') {
            width = strtol(f, const_cast<char**>(&f), 10);
        }
        if (*f == '.') {
            f++;
            if (*f == '*') {
                precision = static_cast<i32>(*args++);
                f++;
            } else {
                precision = strtol(f, const_cast<char**>(&f), 10);
            }
        }
        u32 bits = 32;
        bool wide = false, shorter = false;
        for (;; f++) {
            if (*f == 'h') {
                bits = bits == 16 ? 8 : 16;
                shorter = true;
            } else if (*f == 'l') {
                if (f[1] == 'l') {
                    bits = 64;
                    f++;
                }
                wide = true;
            } else if (*f == 'w') {
                wide = true;
            } else if (*f == 'j' || *f == 'z' || *f == 't' || *f == 'L') {
                bits = 64;
            } else if (*f == 'I') {
                bits = 64;
                if (f[1] == '3' && f[2] == '2') {
                    bits = 32;
                    f += 2;
                } else if (f[1] == '6' && f[2] == '4') {
                    f += 2;
                }
            } else {
                break;
            }
        }
        char conversion = *f;
        if (conversion == 0) {
            sink_write(sink, start, static_cast<u64>(f - start));
            break;
        }
        f++;
        if (width >= 0) spec_len += static_cast<u32>(snprintf(spec + spec_len, 24, "%lld", static_cast<long long>(width)));
        u32 spec_before_precision = spec_len;
        if (precision >= 0) spec_len += static_cast<u32>(snprintf(spec + spec_len, 24, ".%lld", static_cast<long long>(precision)));
        int n = 0;
        switch (conversion) {
            case '%':
                sink_write(sink, "%", 1);
                continue;
            case 'd':
            case 'i': {
                i64 v = static_cast<i64>(*args++);
                v = bits == 8 ? static_cast<i8>(v) : bits == 16 ? static_cast<i16>(v) : bits == 32 ? static_cast<i32>(v) : v;
                memcpy(spec + spec_len, "lld", 4);
                n = snprintf(g_number, sizeof(g_number), spec, static_cast<long long>(v));
                break;
            }
            case 'u':
            case 'o':
            case 'x':
            case 'X': {
                u64 v = *args++;
                v = bits == 8 ? static_cast<u8>(v) : bits == 16 ? static_cast<u16>(v) : bits == 32 ? static_cast<u32>(v) : v;
                spec[spec_len] = 'l';
                spec[spec_len + 1] = 'l';
                spec[spec_len + 2] = conversion;
                spec[spec_len + 3] = 0;
                n = snprintf(g_number, sizeof(g_number), spec, static_cast<unsigned long long>(v));
                break;
            }
            case 'p': {
                u64 v = *args++;
                spec_len = spec_before_precision;
                memcpy(spec + spec_len, ".16llX", 7);
                n = snprintf(g_number, sizeof(g_number), spec, static_cast<unsigned long long>(v));
                break;
            }
            case 'f':
            case 'F':
            case 'e':
            case 'E':
            case 'g':
            case 'G':
            case 'a':
            case 'A': {
                double v = 0;
                memcpy(&v, args++, 8);
                spec[spec_len] = conversion;
                spec[spec_len + 1] = 0;
                n = snprintf(g_number, sizeof(g_number), spec, v);
                break;
            }
            case 'c':
            case 'C': {
                u64 v = *args++;
                u64 length = 1;
                if (wide || conversion == 'C') {
                    u16 one[2] = {static_cast<u16>(v), 0};
                    length = narrow(one, 1);
                } else {
                    g_number[0] = static_cast<char>(v);
                }
                if (!left) sink_pad(sink, ' ', width - static_cast<i64>(length));
                sink_write(sink, g_number, length);
                if (left) sink_pad(sink, ' ', width - static_cast<i64>(length));
                continue;
            }
            case 's':
            case 'S': {
                const char* s = reinterpret_cast<const char*>(*args++);
                u64 limit = precision >= 0 ? static_cast<u64>(precision) : ~u64{0};
                u64 length = 0;
                if (s == nullptr) {
                    s = "(null)";
                    length = min_of<u64>(limit, 6);
                } else if ((wide || conversion == 'S') && !shorter) {
                    length = narrow(reinterpret_cast<const u16*>(s), limit);
                    s = g_number;
                } else {
                    length = strnlen(s, limit);
                }
                if (!left) sink_pad(sink, ' ', width - static_cast<i64>(length));
                sink_write(sink, s, length);
                if (left) sink_pad(sink, ' ', width - static_cast<i64>(length));
                continue;
            }
            case 'n': {
                void* where = reinterpret_cast<void*>(*args++);
                u64 count = sink->length;
                memcpy(where, &count, bits / 8);
                continue;
            }
            default:
                sink_write(sink, start, static_cast<u64>(f - start));
                continue;
        }
        if (n > 0) sink_write(sink, g_number, min_of<u64>(static_cast<u64>(n), sizeof(g_number) - 1));
    }
    return static_cast<int>(sink->length);
}

int format_file(FILE* file, const char* f, MsVaList args) {
    Sink sink = {};
    sink.file = file;
    return format(&sink, f, args);
}

int format_buffer(char* buffer, u64 capacity, const char* f, MsVaList args) {
    Sink sink = {};
    sink.buffer = buffer;
    sink.capacity = capacity ? capacity - 1 : 0;
    int n = format(&sink, f, args);
    if (capacity) buffer[min_of(sink.length, capacity - 1)] = 0;
    return n;
}

#define UC_MS_ARGS(last)                \
    __builtin_ms_va_list ms_list;       \
    __builtin_ms_va_start(ms_list, last); \
    MsVaList args = reinterpret_cast<MsVaList>(ms_list)

UC_MS int rt_printf(const char* f, ...) {
    UC_MS_ARGS(f);
    return format_file(stdout, f, args);
}
UC_MS int rt_fprintf(FILE* file, const char* f, ...) {
    UC_MS_ARGS(f);
    return format_file(file, f, args);
}
UC_MS int rt_sprintf(char* buffer, const char* f, ...) {
    UC_MS_ARGS(f);
    return format_buffer(buffer, ~u64{0}, f, args);
}
UC_MS int rt_snprintf(char* buffer, u64 capacity, const char* f, ...) {
    UC_MS_ARGS(f);
    return format_buffer(buffer, capacity, f, args);
}
UC_MS int rt_vprintf(const char* f, MsVaList args) { return format_file(stdout, f, args); }
UC_MS int rt_vfprintf(FILE* file, const char* f, MsVaList args) { return format_file(file, f, args); }
UC_MS int rt_vsprintf(char* buffer, const char* f, MsVaList args) { return format_buffer(buffer, ~u64{0}, f, args); }
UC_MS int rt_vsnprintf(char* buffer, u64 capacity, const char* f, MsVaList args) { return format_buffer(buffer, capacity, f, args); }

// ---- sscanf -------------------------------------------------------------------------------------

// One directive at a time through the host's sscanf (with "%n" to learn how far it read), and each
// value stored at the size Windows gives it.
int scan(const char* input, const char* f, MsVaList args) {
    u64 at = 0;
    int stored = 0;
    bool any = false;
    for (; *f; ) {
        if (isspace(static_cast<unsigned char>(*f))) {
            while (isspace(static_cast<unsigned char>(input[at]))) at++;
            f++;
            continue;
        }
        if (*f != '%' || f[1] == '%') {
            if (*f == '%') {
                f++;
                while (isspace(static_cast<unsigned char>(input[at]))) at++;
            }
            if (input[at] != *f) break;
            at++;
            f++;
            continue;
        }
        f++;
        char spec[300] = {'%'};
        u32 spec_len = 1;
        bool suppress = *f == '*';
        if (suppress) spec[spec_len++] = *f++;
        while (*f >= '0' && *f <= '9' && spec_len < 20) spec[spec_len++] = *f++;
        u32 bits = 32;
        bool is_long = false;
        for (;; f++) {
            if (*f == 'h') {
                bits = bits == 16 ? 8 : 16;
            } else if (*f == 'l') {
                is_long = true;
                if (f[1] == 'l') {
                    bits = 64;
                    f++;
                }
            } else if (*f == 'j' || *f == 'z' || *f == 't') {
                bits = 64;
            } else if (*f == 'L') {
                is_long = true;
            } else if (*f == 'I' && f[1] == '6' && f[2] == '4') {
                bits = 64;
                f += 2;
            } else {
                break;
            }
        }
        char conversion = *f;
        if (conversion == 0) break;
        f++;
        if (conversion == 'n') {
            void* where = reinterpret_cast<void*>(*args++);
            memcpy(where, &at, bits / 8);
            continue;
        }
        if (conversion != 'c' && conversion != '[') {
            while (isspace(static_cast<unsigned char>(input[at]))) at++;
        }
        if (input[at] == 0) {
            if (!any) return EOF;
            break;
        }
        int consumed = -1, got = 0;
        void* where = suppress ? nullptr : reinterpret_cast<void*>(*args++);
        if (strchr("diuoxX", conversion)) {
            long long v = 0;
            snprintf(spec + spec_len, 8, "ll%c%%n", conversion);
            got = suppress ? sscanf(input + at, spec, &consumed) : sscanf(input + at, spec, &v, &consumed);
            if (consumed < 0) break;
            if (where) memcpy(where, &v, bits / 8);
        } else if (strchr("eEfFgGaA", conversion)) {
            double v = 0;
            snprintf(spec + spec_len, 8, "lf%%n");
            got = suppress ? sscanf(input + at, spec, &consumed) : sscanf(input + at, spec, &v, &consumed);
            if (consumed < 0) break;
            float narrow_value = static_cast<float>(v);
            if (where && is_long) memcpy(where, &v, 8);
            if (where && !is_long) memcpy(where, &narrow_value, 4);
        } else if (conversion == 'p') {
            void* v = nullptr;
            snprintf(spec + spec_len, 8, "p%%n");
            got = suppress ? sscanf(input + at, spec, &consumed) : sscanf(input + at, spec, &v, &consumed);
            if (consumed < 0) break;
            if (where) memcpy(where, &v, 8);
        } else if (conversion == 'c' || conversion == 's' || conversion == '[') {
            spec[spec_len++] = conversion;
            if (conversion == '[') {
                // (The set: up to its ']', which may itself be the first character, after a '^' or not.)
                const char* end = f;
                if (*end == '^') end++;
                if (*end == ']') end++;
                while (*end && *end != ']') end++;
                if (*end == 0 || spec_len + static_cast<u64>(end - f) + 4 >= sizeof(spec)) break;
                memcpy(spec + spec_len, f, static_cast<u64>(end - f) + 1);
                spec_len += static_cast<u32>(end - f) + 1;
                f = end + 1;
            }
            memcpy(spec + spec_len, "%n", 3);
            got = suppress ? sscanf(input + at, spec, &consumed) : sscanf(input + at, spec, static_cast<char*>(where), &consumed);
            if (consumed < 0) break;
        } else {
            break;
        }
        (void)got;
        any = true;
        at += static_cast<u64>(consumed);
        if (!suppress) stored++;
    }
    return stored;
}

UC_MS int rt_sscanf(const char* input, const char* f, ...) {
    UC_MS_ARGS(f);
    return scan(input, f, args);
}

// ---- stdio, stdlib, string, time: mostly the host's, called the Windows way ---------------------

FILE* g_stdin;
FILE* g_stdout;
FILE* g_stderr;

UC_MS int rt_puts(const char* s) { return puts(s); }
UC_MS int rt_putchar(int c) { return putchar(c); }
UC_MS int rt_fputs(const char* s, FILE* f) { return fputs(s, f); }
UC_MS int rt_fputc(int c, FILE* f) { return fputc(c, f); }
UC_MS int rt_getchar() { return getchar(); }
UC_MS int rt_fgetc(FILE* f) { return fgetc(f); }
UC_MS char* rt_fgets(char* s, int n, FILE* f) { return fgets(s, n, f); }
UC_MS int rt_ungetc(int c, FILE* f) { return ungetc(c, f); }
UC_MS int rt_fflush(FILE* f) { return fflush(f); }
UC_MS FILE* rt_fopen(const char* path, const char* mode) { return fopen(path, mode); }
UC_MS int rt_fclose(FILE* f) { return fclose(f); }
UC_MS FILE* rt_freopen(const char* path, const char* mode, FILE* f) { return freopen(path, mode, f); }
UC_MS u64 rt_fread(void* p, u64 size, u64 count, FILE* f) { return fread(p, size, count, f); }
UC_MS u64 rt_fwrite(const void* p, u64 size, u64 count, FILE* f) { return fwrite(p, size, count, f); }
UC_MS int rt_fseek(FILE* f, i32 offset, int origin) { return fseek(f, offset, origin); }
UC_MS i32 rt_ftell(FILE* f) { return static_cast<i32>(ftell(f)); }
UC_MS int rt_feof(FILE* f) { return feof(f); }
UC_MS int rt_ferror(FILE* f) { return ferror(f); }
UC_MS int rt_remove(const char* path) { return remove(path); }
UC_MS void rt_perror(const char* s) { perror(s); }

// The functions atexit was given (the program's own, called the Windows way), run by exit.
using MsCallback = UC_MS void (*)();
MsCallback g_at_exit[1024];
u32 g_at_exit_count;

[[noreturn]] UC_MS void rt_exit(int status) {
    while (g_at_exit_count) g_at_exit[--g_at_exit_count]();
    exit(status);
}
[[noreturn]] UC_MS void rt_quick_exit(int status) {
    fflush(nullptr);
    _exit(status);
}
[[noreturn]] UC_MS void rt_abort() {
    fflush(nullptr);
    abort();
}
UC_MS int rt_atexit(MsCallback f) {
    if (g_at_exit_count == sizeof(g_at_exit) / sizeof(g_at_exit[0])) return 1;
    g_at_exit[g_at_exit_count++] = f;
    return 0;
}

void* aligned_zeroed(u64 n, u64 align) {
    u64 size = align_up(n ? n : 1, align);
    void* p = aligned_alloc(align, size);
    if (p) memset(p, 0, size);
    return p;
}

UC_MS void* rt_malloc(u64 n) { return calloc(1, n); }
UC_MS void* rt_calloc(u64 n, u64 size) { return calloc(n, size); }
UC_MS void* rt_realloc(void* p, u64 n) {
    // (What is added is zero too, so this is a new zeroed block and a copy. The old block's whole
    // size counts, not what was asked for: calloc zeroed all of it.)
    void* q = calloc(1, n);
    if (!q) return nullptr;
    if (p) {
        u64 had = malloc_usable_size(p);
        memcpy(q, p, had < n ? had : n);
        free(p);
    }
    return q;
}
UC_MS void rt_free(void* p) { free(p); }
UC_MS void* rt_new(u64 n) {
    void* p = calloc(1, n ? n : 1);
    if (!p) rt_throw_bad_alloc();
    return p;
}
UC_MS void* rt_new_nothrow(u64 n, const void*) { return calloc(1, n ? n : 1); }
UC_MS void rt_delete_nothrow(void* p, const void*) { free(p); }
UC_MS void rt_delete(void* p) { free(p); }
UC_MS void rt_delete_sized(void* p, u64) { free(p); }
UC_MS void* rt_new_aligned(u64 n, u64 align) { return aligned_zeroed(n, align); }
UC_MS void rt_delete_aligned(void* p, u64) { free(p); }
UC_MS void rt_delete_sized_aligned(void* p, u64, u64) { free(p); }
UC_MS void* rt_aligned_malloc(u64 n, u64 align) { return aligned_zeroed(n, align); }

UC_MS int rt_abs(int v) { return v < 0 ? -v : v; }
UC_MS i32 rt_labs(i32 v) { return v < 0 ? -v : v; }
UC_MS i64 rt_llabs(i64 v) { return v < 0 ? -v : v; }
UC_MS int rt_atoi(const char* s) { return atoi(s); }
UC_MS i32 rt_atol(const char* s) { return static_cast<i32>(atoll(s)); }
UC_MS i64 rt_atoll(const char* s) { return atoll(s); }
UC_MS double rt_atof(const char* s) { return atof(s); }
UC_MS i32 rt_strtol(const char* s, char** end, int base) {
    long long v = strtoll(s, end, base);
    if (v > INT_MAX || v < INT_MIN) {
        errno = ERANGE;
        return v > 0 ? INT_MAX : INT_MIN;
    }
    return static_cast<i32>(v);
}
UC_MS u32 rt_strtoul(const char* s, char** end, int base) {
    // (As the C library does it: a minus sign negates, and what does not fit is the largest.)
    const char* p = s;
    while (isspace(static_cast<unsigned char>(*p))) p++;
    bool negative = *p == '-';
    unsigned long long v = strtoull(s, end, base);
    if (negative) v = 0 - v;
    if (v > UINT_MAX) {
        errno = ERANGE;
        return UINT_MAX;
    }
    return negative ? 0 - static_cast<u32>(v) : static_cast<u32>(v);
}
UC_MS i64 rt_strtoll(const char* s, char** end, int base) { return strtoll(s, end, base); }
UC_MS u64 rt_strtoull(const char* s, char** end, int base) { return strtoull(s, end, base); }
UC_MS double rt_strtod(const char* s, char** end) { return strtod(s, end); }
UC_MS float rt_strtof(const char* s, char** end) { return strtof(s, end); }
UC_MS char* rt_getenv(const char* name) { return getenv(name); }

// The Windows runtime's rand(): programs that print what it gives print the same everywhere.
u32 g_rand_state = 1;
UC_MS int rt_rand() {
    g_rand_state = g_rand_state * 214013u + 2531011u;
    return static_cast<int>((g_rand_state >> 16) & 0x7fff);
}
UC_MS void rt_srand(u32 seed) { g_rand_state = seed; }

// qsort and bsearch call the program's comparison, which takes its arguments the Windows way.
using MsCompare = UC_MS int (*)(const void*, const void*);
int compare_through(const void* a, const void* b, void* compare) { return reinterpret_cast<MsCompare>(compare)(a, b); }
UC_MS void rt_qsort(void* base, u64 count, u64 size, MsCompare compare) {
    Crossing crossing = {};
    crossing_begin(&crossing);
    qsort_r(base, count, size, compare_through, reinterpret_cast<void*>(compare));
    crossing_end(&crossing);
}
UC_MS void* rt_bsearch(const void* key, const void* base, u64 count, u64 size, MsCompare compare) {
    const char* p = static_cast<const char*>(base);
    const char* found = nullptr;
    Crossing crossing = {};
    crossing_begin(&crossing);
    while (count) {
        u64 half = count / 2;
        int c = compare(key, p + half * size);
        if (c == 0) {
            found = p + half * size;
            break;
        }
        if (c > 0) {
            p += (half + 1) * size;
            count -= half + 1;
        } else {
            count = half;
        }
    }
    crossing_end(&crossing);
    return const_cast<char*>(found);
}

// (A null pointer is the program's fault, for the program to have: not one for a sanitizer to stop the runner at.)
#define UC_ANY_POINTER __attribute__((no_sanitize("undefined")))
UC_MS void* rt_memcpy(void* d, const void* s, u64 n) { return memcpy(d, s, n); }
UC_MS void* rt_memmove(void* d, const void* s, u64 n) { return memmove(d, s, n); }
UC_MS void* rt_mempcpy(void* d, const void* s, u64 n) { return static_cast<char*>(memmove(d, s, n)) + n; }
UC_MS void* rt_memset(void* d, int c, u64 n) { return memset(d, c, n); }
UC_MS int rt_memcmp(const void* a, const void* b, u64 n) { return memcmp(a, b, n); }
UC_MS void* rt_memchr(const void* p, int c, u64 n) { return const_cast<void*>(memchr(p, c, n)); }
UC_ANY_POINTER UC_MS u64 rt_strlen(const char* s) { return strlen(s); }
UC_MS u64 rt_wcslen(const u16* s) {
    u64 n = 0;
    while (s[n]) n++;
    return n;
}
UC_MS u64 rt_strnlen(const char* s, u64 n) { return strnlen(s, n); }
UC_ANY_POINTER UC_MS char* rt_strcpy(char* d, const char* s) { return strcpy(d, s); }
UC_MS char* rt_strncpy(char* d, const char* s, u64 n) { return strncpy(d, s, n); }
UC_MS char* rt_strcat(char* d, const char* s) { return strcat(d, s); }
UC_MS char* rt_strncat(char* d, const char* s, u64 n) { return strncat(d, s, n); }
UC_MS int rt_strcmp(const char* a, const char* b) { return strcmp(a, b); }
UC_MS int rt_strncmp(const char* a, const char* b, u64 n) { return strncmp(a, b, n); }
UC_MS char* rt_strchr(const char* s, int c) { return const_cast<char*>(strchr(s, c)); }
UC_MS char* rt_strrchr(const char* s, int c) { return const_cast<char*>(strrchr(s, c)); }
UC_MS char* rt_strstr(const char* s, const char* what) { return const_cast<char*>(strstr(s, what)); }
UC_MS char* rt_strdup(const char* s) { return strdup(s); }
UC_MS u64 rt_strspn(const char* s, const char* set) { return strspn(s, set); }
UC_MS u64 rt_strcspn(const char* s, const char* set) { return strcspn(s, set); }
UC_MS char* rt_strpbrk(const char* s, const char* set) { return const_cast<char*>(strpbrk(s, set)); }
UC_MS char* rt_strtok(char* s, const char* set) { return strtok(s, set); }
UC_MS char* rt_strerror(int e) { return strerror(e); }
UC_MS int* rt_errno() { return &errno; }

UC_MS int rt_isalpha(int c) { return isalpha(c); }
UC_MS int rt_isdigit(int c) { return isdigit(c); }
UC_MS int rt_isalnum(int c) { return isalnum(c); }
UC_MS int rt_isspace(int c) { return isspace(c); }
UC_MS int rt_isupper(int c) { return isupper(c); }
UC_MS int rt_islower(int c) { return islower(c); }
UC_MS int rt_isxdigit(int c) { return isxdigit(c); }
UC_MS int rt_isprint(int c) { return isprint(c); }
UC_MS int rt_isgraph(int c) { return isgraph(c); }
UC_MS int rt_ispunct(int c) { return ispunct(c); }
UC_MS int rt_iscntrl(int c) { return iscntrl(c); }
UC_MS int rt_toupper(int c) { return toupper(c); }
UC_MS int rt_tolower(int c) { return tolower(c); }

#define UC_MATH1(name)                                         \
    UC_MS double rt_##name(double x) { return name(x); }       \
    UC_MS float rt_##name##f(float x) { return name##f(x); }
#define UC_MATH2(name)                                                   \
    UC_MS double rt_##name(double x, double y) { return name(x, y); }    \
    UC_MS float rt_##name##f(float x, float y) { return name##f(x, y); }
UC_MATH1(fabs) UC_MATH1(sqrt) UC_MATH1(cbrt) UC_MATH1(sin) UC_MATH1(cos) UC_MATH1(tan) UC_MATH1(asin) UC_MATH1(acos) UC_MATH1(atan)
UC_MATH1(sinh) UC_MATH1(cosh) UC_MATH1(tanh) UC_MATH1(exp) UC_MATH1(exp2) UC_MATH1(expm1) UC_MATH1(log) UC_MATH1(log2) UC_MATH1(log10)
UC_MATH1(asinh) UC_MATH1(acosh) UC_MATH1(atanh)
UC_MATH1(log1p) UC_MATH1(floor) UC_MATH1(ceil) UC_MATH1(trunc) UC_MATH1(round) UC_MATH1(rint) UC_MATH1(nearbyint)
UC_MATH2(atan2) UC_MATH2(pow) UC_MATH2(fmod) UC_MATH2(copysign) UC_MATH2(hypot) UC_MATH2(fmin) UC_MATH2(fmax) UC_MATH2(remainder)
UC_MS double rt_ldexp(double x, int e) { return ldexp(x, e); }
UC_MS float rt_ldexpf(float x, int e) { return ldexpf(x, e); }
UC_MS double rt_frexp(double x, int* e) { return frexp(x, e); }
UC_MS double rt_modf(double x, double* whole) { return modf(x, whole); }
UC_MS float rt_modff(float x, float* whole) { return modff(x, whole); }
UC_MS double rt_fma(double x, double y, double z) { return fma(x, y, z); }
UC_MS float rt_fmaf(float x, float y, float z) { return fmaf(x, y, z); }
UC_MS i32 rt_lround(double x) { return static_cast<i32>(lround(x)); }
UC_MS i32 rt_lroundf(float x) { return static_cast<i32>(lroundf(x)); }
UC_MS i64 rt_llround(double x) { return llround(x); }
UC_MS i64 rt_llroundf(float x) { return llroundf(x); }
UC_MS i32 rt_lrint(double x) { return static_cast<i32>(lrint(x)); }
UC_MS i64 rt_llrint(double x) { return llrint(x); }

// The clocks are not the host's: every reading is one millisecond after the last, from a fixed
// start. A program that prints how long it took, or seeds from the time, then prints the same on
// every run, which is what lets two backends' objects be compared (and a test not be flaky).
constexpr i64 CLOCK_START_SECONDS = 1700000000;
u64 g_clock_readings;
u64 clock_milliseconds() { return ++g_clock_readings; }
UC_MS i32 rt_clock() { return static_cast<i32>(clock_milliseconds() * (CLOCKS_PER_SEC / 1000)); }
UC_MS i64 rt_time(i64* out) {
    i64 now = CLOCK_START_SECONDS + static_cast<i64>(clock_milliseconds() / 1000);
    if (out) *out = now;
    return now;
}
UC_MS double rt_difftime(i64 a, i64 b) { return difftime(a, b); }
UC_MS int rt_clock_gettime(int, struct timespec* out) {
    u64 now = clock_milliseconds();
    out->tv_sec = CLOCK_START_SECONDS + static_cast<i64>(now / 1000);
    out->tv_nsec = static_cast<long>(now % 1000) * 1000000;
    return 0;
}
UC_MS struct tm* rt_localtime(const i64* t) {
    time_t host = *t;
    return localtime(&host);
}
UC_MS struct tm* rt_gmtime(const i64* t) {
    time_t host = *t;
    return gmtime(&host);
}
UC_MS u64 rt_strftime(char* buffer, u64 size, const char* f, const struct tm* t) { return strftime(buffer, size, f, t); }
UC_MS int rt_gettimeofday(struct timeval* out, void*) {
    u64 now = clock_milliseconds();
    out->tv_sec = CLOCK_START_SECONDS + static_cast<i64>(now / 1000);
    out->tv_usec = static_cast<long>(now % 1000) * 1000;
    return 0;
}
UC_MS u32 rt_sleep(u32 seconds) {
    g_clock_readings += u64{seconds} * 1000;
    return 0;
}
UC_MS int rt_usleep(u32 microseconds) {
    g_clock_readings += microseconds / 1000;
    return 0;
}
UC_MS int rt_getpid() { return 4242; }
UC_MS int rt_isatty(int fd) { return isatty(fd); }

// ---- what the compiler calls ----------------------------------------------------------------------

// 128-bit integers: passed by address, and returned in xmm0 (as LLVM has it on Windows).
__int128 load128(const void* p) {
    __int128 v = 0;
    memcpy(&v, p, 16);
    return v;
}
__m128i result128(__int128 v) { return _mm_loadu_si128(reinterpret_cast<const __m128i*>(&v)); }
// A half is the low 16 bits of xmm0, coming and going.
UC_MS float rt_extendhfsf2(float x) {
    u32 half = 0;
    memcpy(&half, &x, 4);
    u32 sign = (half & 0x8000) << 16, rest = half & 0x7FFF;
    float r = 0;
    if (rest >= 0x7C00) {
        u32 bits = sign | 0x7F800000 | (rest & 0x3FF) << 13 | (rest > 0x7C00 ? 0x400000 : 0);
        memcpy(&r, &bits, 4);
        return r;
    }
    // (Exact for a denormal half as well: its value is a multiple of 2^-24.)
    r = rest < 0x400 ? static_cast<float>(rest) * 0x1p-24f : static_cast<float>((rest & 0x3FF) | 0x400) * ldexpf(1.0f, static_cast<int>(rest >> 10) - 25);
    return sign ? -r : r;
}
UC_MS float rt_truncdfhf2(double x) {
    u32 bits = 0;
    double magnitude = fabs(x);
    if (x != x) {
        u64 all = 0;
        memcpy(&all, &x, 8);
        bits = 0x7E00 | (static_cast<u32>(all >> 42) & 0x3FF);
    } else if (magnitude >= 65520.0) {
        bits = 0x7C00;
    } else if (magnitude < 0x1p-14) {
        bits = static_cast<u32>(nearbyint(magnitude * 0x1p24));  // (0x400 is the smallest normal one, as it should be)
    } else {
        int exponent = 0;
        double fraction = frexp(magnitude, &exponent);  // 0.5 <= fraction < 1
        bits = static_cast<u32>(exponent + 13) * 0x400 + static_cast<u32>(nearbyint(fraction * 0x1p11));
    }
    if (std::signbit(x)) bits |= 0x8000;
    float r = 0;
    memcpy(&r, &bits, 4);
    return r;
}
UC_MS float rt_truncsfhf2(float x) { return rt_truncdfhf2(static_cast<double>(x)); }
UC_MS double rt_powidf2(double x, int n) {
    double r = 1;
    for (u32 left = n < 0 ? 0u - static_cast<u32>(n) : static_cast<u32>(n); left; left >>= 1, x *= x) {
        if (left & 1) r *= x;
    }
    return n < 0 ? 1 / r : r;
}
UC_MS float rt_powisf2(float x, int n) {
    float r = 1;
    for (u32 left = n < 0 ? 0u - static_cast<u32>(n) : static_cast<u32>(n); left; left >>= 1, x *= x) {
        if (left & 1) r *= x;
    }
    return n < 0 ? 1 / r : r;
}
UC_MS double rt_roundeven(double x) { return x - remainder(x, 1.0); }
UC_MS float rt_roundevenf(float x) { return x - remainderf(x, 1.0f); }
UC_MS __m128i rt_divti3(const void* a, const void* b) { return result128(load128(a) / load128(b)); }
UC_MS __m128i rt_modti3(const void* a, const void* b) { return result128(load128(a) % load128(b)); }
UC_MS __m128i rt_udivti3(const void* a, const void* b) {
    return result128(static_cast<__int128>(static_cast<unsigned __int128>(load128(a)) / static_cast<unsigned __int128>(load128(b))));
}
UC_MS __m128i rt_umodti3(const void* a, const void* b) {
    return result128(static_cast<__int128>(static_cast<unsigned __int128>(load128(a)) % static_cast<unsigned __int128>(load128(b))));
}
UC_MS __m128i rt_multi3(const void* a, const void* b) {
    return result128(static_cast<__int128>(static_cast<unsigned __int128>(load128(a)) * static_cast<unsigned __int128>(load128(b))));
}
UC_MS double rt_floattidf(const void* a) { return static_cast<double>(load128(a)); }
UC_MS float rt_floattisf(const void* a) { return static_cast<float>(load128(a)); }
UC_MS double rt_floatuntidf(const void* a) { return static_cast<double>(static_cast<unsigned __int128>(load128(a))); }
UC_MS float rt_floatuntisf(const void* a) { return static_cast<float>(static_cast<unsigned __int128>(load128(a))); }
UC_MS __m128i rt_fixdfti(double x) { return result128(static_cast<__int128>(x)); }
UC_MS __m128i rt_fixsfti(float x) { return result128(static_cast<__int128>(x)); }
UC_MS __m128i rt_fixunsdfti(double x) { return result128(static_cast<__int128>(static_cast<unsigned __int128>(x))); }
UC_MS __m128i rt_fixunssfti(float x) { return result128(static_cast<__int128>(static_cast<unsigned __int128>(x))); }

// Complex multiplication and division: the host compiler's own helpers, with Windows' way of returning
// the pair (two floats in rax, two doubles through a pointer the caller passes first).
struct ComplexFloat {
    float re, im;
};
struct ComplexDouble {
    double re, im;
};
UC_MS ComplexFloat rt_mulsc3(float a, float b, float c, float d) {
    float _Complex r = __mulsc3(a, b, c, d);
    return {__real__ r, __imag__ r};
}
UC_MS ComplexFloat rt_divsc3(float a, float b, float c, float d) {
    float _Complex r = __divsc3(a, b, c, d);
    return {__real__ r, __imag__ r};
}
UC_MS ComplexDouble rt_muldc3(double a, double b, double c, double d) {
    double _Complex r = __muldc3(a, b, c, d);
    return {__real__ r, __imag__ r};
}
UC_MS ComplexDouble rt_divdc3(double a, double b, double c, double d) {
    double _Complex r = __divdc3(a, b, c, d);
    return {__real__ r, __imag__ r};
}

// Function-local statics, as the Windows runtime guards them (one thread here). The epoch each
// thread has seen is the program's own thread-local, in its thread-local block.
int g_epoch = INT_MIN;
int g_thread_epoch_start = INT_MIN;
void* g_thread_epoch;  // where _Init_thread_epoch is in the image
UC_MS void rt_init_thread_header(int* guard) {
    if (*guard == 0) {
        *guard = -1;
    } else {
        memcpy(g_thread_epoch, &g_epoch, 4);
    }
}
UC_MS void rt_init_thread_footer(int* guard) {
    *guard = ++g_epoch;
    memcpy(g_thread_epoch, &g_epoch, 4);
}
UC_MS void rt_init_thread_abort(int* guard) { *guard = 0; }
UC_MS void rt_dyn_tls_on_demand_init() {}  // (the main thread's were run before main)
u8 g_tls_guard_start = 1;

UC_MS void rt_purecall() {
    fflush(nullptr);
    abort();
}
UC_MS void rt_security_check_cookie(u64) {}

u32 g_zero32;
u64 g_cookie = 0x2B992DDFA232ull;
void* g_type_info_vtable[2];

#define UC_F(name, function) {name, reinterpret_cast<void*>(function), RT_FUNCTION, 0, nullptr}
#define UC_RAW(name, function) {name, reinterpret_cast<void*>(function), RT_RAW, 0, nullptr}
#define UC_SAME(name) UC_F(#name, rt_##name)
#define UC_SAME_F(name) UC_F(#name, rt_##name), UC_F(#name "f", rt_##name##f)

const RtSymbol g_symbols[] = {
    // <stdio.h>
    UC_SAME(printf), UC_SAME(fprintf), UC_SAME(sprintf), UC_SAME(snprintf), UC_F("_snprintf", rt_snprintf), UC_SAME(vprintf), UC_SAME(vfprintf),
    UC_SAME(vsprintf), UC_SAME(vsnprintf), UC_F("_vsnprintf", rt_vsnprintf), UC_SAME(sscanf), UC_SAME(puts), UC_SAME(putchar), UC_SAME(fputs),
    UC_SAME(fputc), UC_F("putc", rt_fputc), UC_SAME(getchar), UC_SAME(fgetc), UC_F("getc", rt_fgetc), UC_SAME(fgets), UC_SAME(ungetc), UC_SAME(fflush),
    UC_SAME(fopen), UC_SAME(freopen), UC_SAME(fclose), UC_SAME(fread), UC_SAME(fwrite), UC_SAME(fseek), UC_SAME(ftell), UC_SAME(feof), UC_SAME(ferror), UC_SAME(remove),
    UC_SAME(perror),
    {"stdin", &g_stdin, RT_DATA, 8, nullptr}, {"stdout", &g_stdout, RT_DATA, 8, nullptr}, {"stderr", &g_stderr, RT_DATA, 8, nullptr},
    // <stdlib.h>
    UC_SAME(exit), UC_F("_Exit", rt_quick_exit), UC_F("_exit", rt_quick_exit), UC_F("quick_exit", rt_quick_exit), UC_SAME(abort), UC_SAME(atexit),
    UC_SAME(malloc), UC_SAME(calloc), UC_SAME(realloc), UC_SAME(free), UC_F("_aligned_malloc", rt_aligned_malloc), UC_F("_aligned_free", rt_free),
    UC_SAME(abs), UC_SAME(labs), UC_SAME(llabs), UC_SAME(atoi), UC_SAME(atol), UC_SAME(atoll), UC_SAME(atof), UC_SAME(strtol), UC_SAME(strtoul),
    UC_SAME(strtoll), UC_SAME(strtoull), UC_F("_strtoi64", rt_strtoll), UC_F("_strtoui64", rt_strtoull), UC_SAME(strtod), UC_SAME(strtof),
    UC_SAME(getenv), UC_SAME(rand), UC_SAME(srand), UC_SAME(qsort), UC_SAME(bsearch),
    // <string.h>, <ctype.h>
    UC_SAME(memcpy), UC_SAME(memmove), UC_SAME(mempcpy), UC_SAME(memset), UC_SAME(memcmp), UC_SAME(memchr), UC_SAME(strlen), UC_SAME(wcslen), UC_SAME(strnlen),
    UC_SAME(strcpy), UC_SAME(strncpy), UC_SAME(strcat), UC_SAME(strncat), UC_SAME(strcmp), UC_SAME(strncmp), UC_SAME(strchr), UC_SAME(strrchr), UC_SAME(strstr),
    UC_SAME(strdup), UC_F("_strdup", rt_strdup), UC_SAME(strspn), UC_SAME(strcspn), UC_SAME(strpbrk), UC_SAME(strtok), UC_SAME(strerror),
    UC_F("_errno", rt_errno), UC_SAME(isalpha), UC_SAME(isdigit), UC_SAME(isalnum), UC_SAME(isspace), UC_SAME(isupper), UC_SAME(islower),
    UC_SAME(isxdigit), UC_SAME(isprint), UC_SAME(isgraph), UC_SAME(ispunct), UC_SAME(iscntrl), UC_SAME(toupper), UC_SAME(tolower),
    // <math.h>
    UC_SAME_F(fabs), UC_SAME_F(sqrt), UC_SAME_F(cbrt), UC_SAME_F(sin), UC_SAME_F(cos), UC_SAME_F(tan), UC_SAME_F(asin), UC_SAME_F(acos),
    UC_SAME_F(atan), UC_SAME_F(asinh), UC_SAME_F(acosh), UC_SAME_F(atanh), UC_SAME_F(sinh), UC_SAME_F(cosh), UC_SAME_F(tanh), UC_SAME_F(exp), UC_SAME_F(exp2), UC_SAME_F(expm1), UC_SAME_F(log),
    UC_SAME_F(log2), UC_SAME_F(log10), UC_SAME_F(log1p), UC_SAME_F(floor), UC_SAME_F(ceil), UC_SAME_F(trunc), UC_SAME_F(round), UC_SAME_F(rint),
    UC_SAME_F(nearbyint), UC_SAME_F(atan2), UC_SAME_F(pow), UC_SAME_F(fmod), UC_SAME_F(copysign), UC_F("_copysign", rt_copysign),
    UC_SAME_F(hypot), UC_F("_hypot", rt_hypot), UC_SAME_F(fmin), UC_SAME_F(fmax), UC_SAME_F(remainder), UC_SAME_F(ldexp), UC_SAME(frexp),
    UC_SAME_F(modf), UC_SAME_F(fma), UC_SAME_F(lround), UC_SAME_F(llround), UC_SAME(lrint), UC_SAME(llrint),
    // <time.h>, <sys/time.h>, <unistd.h>
    UC_SAME(clock), UC_SAME(time), UC_SAME(difftime), UC_SAME(clock_gettime), UC_SAME(localtime), UC_SAME(gmtime), UC_SAME(strftime),
    UC_SAME(gettimeofday), UC_SAME(sleep), UC_SAME(usleep), UC_SAME(getpid), UC_SAME(isatty),
    // <setjmp.h>
    UC_RAW("setjmp", uc_rt_setjmp), UC_RAW("_setjmp", uc_rt_setjmp), UC_RAW("_setjmpex", uc_rt_setjmp),
    // The compiler's own calls.
    UC_RAW("__chkstk", uc_rt_chkstk), UC_RAW("_alloca_probe", uc_rt_chkstk), UC_F("__divti3", rt_divti3), UC_F("__modti3", rt_modti3),
    UC_F("__udivti3", rt_udivti3), UC_F("__umodti3", rt_umodti3), UC_F("__multi3", rt_multi3), UC_F("__floattidf", rt_floattidf),
    UC_F("__floattisf", rt_floattisf), UC_F("__floatuntidf", rt_floatuntidf), UC_F("__floatuntisf", rt_floatuntisf), UC_F("__fixdfti", rt_fixdfti),
    UC_F("__fixsfti", rt_fixsfti), UC_F("__mulsc3", rt_mulsc3),
    UC_F("__extendhfsf2", rt_extendhfsf2), UC_F("__truncsfhf2", rt_truncsfhf2), UC_F("__truncdfhf2", rt_truncdfhf2),
    UC_F("__powidf2", rt_powidf2), UC_F("__powisf2", rt_powisf2), UC_F("roundeven", rt_roundeven), UC_F("roundevenf", rt_roundevenf),
    UC_F("__divsc3", rt_divsc3), UC_F("__muldc3", rt_muldc3), UC_F("__divdc3", rt_divdc3), UC_F("__fixunsdfti", rt_fixunsdfti), UC_F("__fixunssfti", rt_fixunssfti),
    {"_fltused", &g_zero32, RT_DATA, 4, nullptr}, {"_tls_index", &g_zero32, RT_DATA, 4, nullptr},
    {"__security_cookie", &g_cookie, RT_DATA, 8, nullptr}, UC_F("__security_check_cookie", rt_security_check_cookie),
    // C++: operator new and delete in their forms, the guards of local statics.
    UC_F("??2@YAPEAX_K@Z", rt_new), UC_F("??_U@YAPEAX_K@Z", rt_new), UC_F("??3@YAXPEAX@Z", rt_delete), UC_F("??_V@YAXPEAX@Z", rt_delete),
    UC_F("??2@YAPEAX_KAEBUnothrow_t@std@@@Z", rt_new_nothrow), UC_F("??_U@YAPEAX_KAEBUnothrow_t@std@@@Z", rt_new_nothrow),
    UC_F("??3@YAXPEAXAEBUnothrow_t@std@@@Z", rt_delete_nothrow), UC_F("??_V@YAXPEAXAEBUnothrow_t@std@@@Z", rt_delete_nothrow),
    {"?nothrow@std@@3Unothrow_t@1@B", &g_zero32, RT_DATA, 4, nullptr},
    UC_F("??3@YAXPEAX_K@Z", rt_delete_sized), UC_F("??_V@YAXPEAX_K@Z", rt_delete_sized),
    UC_F("??2@YAPEAX_KW4align_val_t@std@@@Z", rt_new_aligned), UC_F("??_U@YAPEAX_KW4align_val_t@std@@@Z", rt_new_aligned),
    UC_F("??3@YAXPEAXW4align_val_t@std@@@Z", rt_delete_aligned), UC_F("??_V@YAXPEAXW4align_val_t@std@@@Z", rt_delete_aligned),
    UC_F("??3@YAXPEAX_KW4align_val_t@std@@@Z", rt_delete_sized_aligned), UC_F("??_V@YAXPEAX_KW4align_val_t@std@@@Z", rt_delete_sized_aligned),
    UC_F("_Init_thread_header", rt_init_thread_header), UC_F("_Init_thread_footer", rt_init_thread_footer),
    UC_F("_Init_thread_abort", rt_init_thread_abort), UC_F("__tlregdtor", rt_atexit), UC_F("__dyn_tls_on_demand_init", rt_dyn_tls_on_demand_init),
    {"_Init_thread_epoch", &g_thread_epoch_start, RT_TLS, 4, &g_thread_epoch}, {"__tls_guard", &g_tls_guard_start, RT_TLS, 1, nullptr},
    {"??_7type_info@@6B@", g_type_info_vtable, RT_DATA, 16, nullptr},
    UC_F("_purecall", rt_purecall),
};

}  // namespace

namespace uc {

RtSymbol g_all[sizeof(g_symbols) / sizeof(g_symbols[0]) + 200];
u32 g_all_count;

void rt_init() {
    g_stdin = stdin;
    g_stdout = stdout;
    g_stderr = stderr;
    u32 counts[3] = {sizeof(g_symbols) / sizeof(g_symbols[0]), 0, 0};
    const RtSymbol* tables[3] = {g_symbols, rt_unwind_symbols(&counts[1]), rt_cxx_symbols(&counts[2])};
    for (u32 t = 0; t < 3; t++) {
        for (u32 i = 0; i < counts[t] && g_all_count < sizeof(g_all) / sizeof(g_all[0]); i++) g_all[g_all_count++] = tables[t][i];
    }
}

const RtSymbol* rt_symbols(u32* count) {
    *count = g_all_count;
    return g_all;
}

void rt_run(const RtStart& start) {
    rt_unwind_init(start, reinterpret_cast<u64>(__builtin_frame_address(0)));
    rt_cxx_init(start);
    for (u32 i = 0; i < start.c_init_count; i++) {
        int failed = reinterpret_cast<UC_MS int (*)()>(start.c_inits[i])();
        if (failed) rt_exit(failed);
    }
    for (u32 i = 0; i < start.cxx_init_count; i++) reinterpret_cast<MsCallback>(start.cxx_inits[i])();
    if (start.entry_is_plain) {
        int result = reinterpret_cast<UC_MS int (*)()>(start.entry)();
        printf("%d\n", result);
        rt_exit(0);
    }
    rt_exit(reinterpret_cast<UC_MS int (*)(int, char**, char**)>(start.entry)(start.argc, start.argv, start.envp));
}

}  // namespace uc

#endif
