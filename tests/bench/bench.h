// What the speed benchmarks data_bench.cpp and vector_bench.cpp share: the clock, memory, random numbers,
// checksums, and the program that runs a table of kernels. See docs/backend/speed-benchmarks.md.
#pragma once
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#if defined(__SSE2__) || defined(_M_X64)
#include <emmintrin.h>
#define DATA_SIMD 1
#endif
#if defined(__POPCNT__) || (defined(_MSC_VER) && !defined(__clang__) && defined(_M_X64))
#include <nmmintrin.h>
#define DATA_POPCNT 1
#endif
#if defined(_MSC_VER) && !defined(__clang__)
#include <intrin.h>
#endif

typedef uint8_t u8;
typedef uint32_t u32;
typedef uint64_t u64;
typedef int32_t i32;
typedef float f32;

// DATA_PLAIN_CLOCK: time with the C library's clock() and leave the thread where it is, for a run whose
// times do not count (a correctness run under the object runner).
// DATA_TSC_CLOCK=<GHz>: time with the processor's own counter, for a timed run under the object runner,
// whose clock() counts readings (tools/backend/data_bench_linux.py).
#if defined(_WIN32) && !defined(DATA_PLAIN_CLOCK)
extern "C" {
__declspec(dllimport) int __stdcall QueryPerformanceCounter(long long* count);
__declspec(dllimport) int __stdcall QueryPerformanceFrequency(long long* frequency);
__declspec(dllimport) void* __stdcall GetCurrentThread(void);
__declspec(dllimport) void* __stdcall GetCurrentProcess(void);
__declspec(dllimport) u64 __stdcall SetThreadAffinityMask(void* thread, u64 mask);
__declspec(dllimport) int __stdcall SetPriorityClass(void* process, unsigned long priority);
}
static u64 now_ns() {
    long long count = 0, frequency = 1;
    QueryPerformanceCounter(&count);
    QueryPerformanceFrequency(&frequency);
    return (u64)count / (u64)frequency * 1000000000ull + (u64)count % (u64)frequency * 1000000000ull / (u64)frequency;
}
// One core and a high priority, so the scheduler moves the run as little as it can.
static void settle_thread() {
    SetThreadAffinityMask(GetCurrentThread(), 4);
    SetPriorityClass(GetCurrentProcess(), 0x80);  // HIGH_PRIORITY_CLASS
}
#elif defined(DATA_PLAIN_CLOCK) || defined(_WIN32)
#include <time.h>
#if defined(DATA_TSC_CLOCK) && defined(DATA_OUR_FRONTEND)
extern "C" unsigned long long __rdtsc(void);  // (which our frontend knows by the name MSVC has for it)
static u64 now_ns() { return (u64)((double)__rdtsc() / DATA_TSC_CLOCK); }
#elif defined(DATA_TSC_CLOCK)
static u64 now_ns() { return (u64)((double)__builtin_ia32_rdtsc() / DATA_TSC_CLOCK); }
#else
static u64 now_ns() { return (u64)clock() * (1000000000ull / CLOCKS_PER_SEC); }
#endif
static void settle_thread() {}
#else
#include <time.h>
static u64 now_ns() {
    struct timespec t = {};
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (u64)t.tv_sec * 1000000000ull + (u64)t.tv_nsec;
}
static void settle_thread() {}
#endif

#if defined(_MSC_VER) && !defined(__clang__)
#define NOINLINE __declspec(noinline)
static inline u32 lowest_bit(u64 v) { unsigned long i = 0; _BitScanForward64(&i, v); return (u32)i; }
#else
#define NOINLINE __attribute__((noinline))
static inline u32 lowest_bit(u64 v) { return (u32)__builtin_ctzll(v); }
#endif

// ---- Memory, random numbers, checksums ----

// All of a kernel's memory: one block, handed out from the front, zero-filled by calloc.
struct Arena {
    u8* base;
    u64 used;
    u64 size;
};

static void* push_bytes(Arena* a, u64 bytes) {
    u64 at = (a->used + 63) & ~63ull;
    if (at + bytes > a->size) {
        fprintf(stderr, "bench: a kernel needs more than its %llu MB\n", (unsigned long long)(a->size >> 20));
        exit(2);
    }
    a->used = at + bytes;
    return a->base + at;
}
#define PUSH(arena, T, count) ((T*)push_bytes(arena, sizeof(T) * (u64)(count)))

struct Rng {
    u64 state;
};
static inline u64 rng_next(Rng* r) {  // xorshift64*
    u64 x = r->state;
    x ^= x >> 12;
    x ^= x << 25;
    x ^= x >> 27;
    r->state = x;
    return x * 0x2545F4914F6CDD1Dull;
}
static inline u32 rng_below(Rng* r, u32 n) { return (u32)((rng_next(r) >> 32) * n >> 32); }
static inline f32 rng_unit(Rng* r) { return (f32)(rng_next(r) >> 40) * (1.0f / 16777216.0f); }  // [0, 1)
static inline f32 rng_range(Rng* r, f32 lo, f32 hi) { return lo + (hi - lo) * rng_unit(r); }

static inline u64 fold(u64 h, u64 v) {
    h = (h ^ v) * 0x9E3779B97F4A7C15ull;
    return h ^ h >> 29;
}
static u64 fold_u32s(u64 h, const u32* v, u64 n) {
    for (u64 i = 0; i < n; i++) h = fold(h, v[i]);
    return h;
}
static u64 fold_f32s(u64 h, const f32* v, u64 n) {
    for (u64 i = 0; i < n; i++) {
        u32 bits = 0;
        memcpy(&bits, &v[i], 4);
        h = fold(h, bits);
    }
    return h;
}
// What a kernel reads and writes. Each kernel uses the fields it needs: setup fills them from the
// arena, run does the timed work, check folds what run wrote. Run writes the same bytes every time.
struct Bench {
    Arena arena;
    Rng rng;
    u32 scale;  // percent of the full size
    u32 n;
    u32 groups;
    u32 steps;
    u32 count;
    u64 total;
    u64 extra;
    f32* in[12];
    f32* out[8];
    double* din[4];
    double* dout[4];
    u32* a32;
    u32* b32;
    u32* c32;
    u32* d32;
    u64* a64;
    u64* b64;
    u64* c64;
    u8* bytes;
    u64 byte_count;
};

// The arrays of most kernels fit in a core's own cache, and the kernel goes over them many times: the time
// is then the code's, not the memory's, and a busy neighbour disturbs it less. How often a kernel goes over
// its arrays. A small run for a check does fewer passes too.
static u32 passes(const Bench* b, u32 full) {
    u32 n = b->scale < 100 ? full * b->scale / 100 : full;
    return n < 2 ? 2 : n;
}

// ---- The run ----

struct Kernel {
    const char* name;
    u64 seed;
    u32 megabytes;  // at full size
    u32 passes;  // runs in one timing
    void (*setup)(Bench*);
    void (*run)(Bench*);
    u64 (*check)(Bench*);
};

static const u32 MAX_REPS = 64;

// The program: runs the kernels the command line asks for. `name` is the benchmark's, for messages and the JSON.
static int bench_main(const char* name, const Kernel* kernels, u32 kernel_count, int argc, char** argv) {
    u32 scale = 100, reps = 7, checksums_only = 0;
    const char* only = 0;
    const char* json_path = 0;
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--scale") == 0 && i + 1 < argc) scale = (u32)atoi(argv[++i]);
        else if (strcmp(argv[i], "--reps") == 0 && i + 1 < argc) reps = (u32)atoi(argv[++i]);
        else if (strcmp(argv[i], "--only") == 0 && i + 1 < argc) only = argv[++i];
        else if (strcmp(argv[i], "--json") == 0 && i + 1 < argc) json_path = argv[++i];
        else if (strcmp(argv[i], "--checksums") == 0) checksums_only = 1;
        else {
            fprintf(stderr, "usage: %s_bench [--scale <percent>] [--reps <n>] [--only <text>] [--json <path>] [--checksums]\n", name);
            return 2;
        }
    }
    if (scale < 1 || scale > 1000 || reps < 1 || reps > MAX_REPS) {
        fprintf(stderr, "%s_bench: --scale is 1 to 1000 and --reps is 1 to %u\n", name, MAX_REPS);
        return 2;
    }
    FILE* json = 0;
    if (json_path) {
        json = fopen(json_path, "w");
        if (!json) {
            fprintf(stderr, "%s_bench: cannot write %s\n", name, json_path);
            return 2;
        }
        fprintf(json, "{\"benchmark\": \"%s\", \"scale\": %u, \"kernels\": [", name, scale);
    }
    settle_thread();
    u32 written = 0;
    for (u32 k = 0; k < kernel_count; k++) {
        const Kernel* kernel = &kernels[k];
        if (only && !strstr(kernel->name, only)) continue;
        Bench b = {};
        b.scale = scale;
        b.rng.state = kernel->seed * 0x9E3779B97F4A7C15ull;
        b.arena.size = ((u64)kernel->megabytes * scale / 100 + 4) << 20;
        b.arena.base = (u8*)calloc(b.arena.size, 1);
        if (!b.arena.base) {
            fprintf(stderr, "%s_bench: no memory for %s\n", name, kernel->name);
            return 2;
        }
        kernel->setup(&b);
        kernel->run(&b);  // Warm-up: the pages are touched and the caches are as a later run finds them.
        u64 times[MAX_REPS] = {};
        u64 best = ~0ull;
        for (u32 rep = 0; rep < reps; rep++) {
            u64 start = now_ns();
            for (u32 pass = 0; pass < kernel->passes; pass++) kernel->run(&b);
            times[rep] = now_ns() - start;
            if (times[rep] < best) best = times[rep];
        }
        u64 checksum = kernel->check(&b);
        if (checksums_only) printf("%-16s %016llx\n", kernel->name, (unsigned long long)checksum);
        else printf("%-16s %016llx %9.3f ms\n", kernel->name, (unsigned long long)checksum, (double)best / 1.0e6);
        fflush(stdout);
        if (json) {
            fprintf(json, "%s\n {\"name\": \"%s\", \"checksum\": \"%016llx\", \"ns\": [", written ? "," : "", kernel->name, (unsigned long long)checksum);
            for (u32 rep = 0; rep < reps; rep++) fprintf(json, "%s%llu", rep ? ", " : "", (unsigned long long)times[rep]);
            fprintf(json, "]}");
        }
        written++;
        free(b.arena.base);
    }
    if (json) {
        fprintf(json, "\n]}\n");
        fclose(json);
    }
    if (!written) {
        fprintf(stderr, "%s_bench: no kernel named like %s\n", name, only);
        return 2;
    }
    return 0;
}
