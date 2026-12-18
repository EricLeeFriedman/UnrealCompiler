// The `data` speed benchmark: timed kernels of data-oriented code, to compare the code two backends
// make from the same source. See docs/backend/speed-benchmarks.md.
//
// One file, no Unreal, no C++ library: flat arrays, structure-of-arrays, 32-bit indices, functions that
// take a batch. Every input comes from the generator below with a fixed seed, and every kernel folds
// what it wrote into a 64-bit checksum, so builds can be compared for a wrong answer as well as a slow
// one. A kernel that is a simple loop over arrays comes twice: plain, and with SSE intrinsics (".simd"),
// to show how much of a difference between two builds is auto-vectorization.
//
//     data_bench [--scale <percent>] [--reps <n>] [--only <text>] [--json <path>] [--checksums]
//
// Build it with strict floating point (no fast-math, no fused multiply-add): the checksums of the plain
// and the SSE form of a kernel are then the same number, on every compiler.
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
static u64 now_ns() { return (u64)clock() * (1000000000ull / CLOCKS_PER_SEC); }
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
        fprintf(stderr, "data_bench: a kernel needs more than its %llu MB\n", (unsigned long long)(a->size >> 20));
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
static u64 fold_u64s(u64 h, const u64* v, u64 n) {
    for (u64 i = 0; i < n; i++) h = fold(h, v[i]);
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

static u32 scaled(const Bench* b, u32 full) {
    u64 n = (u64)full * b->scale / 100;
    return n < 64 ? 64 : (u32)(n & ~15ull);  // A multiple of 16, so SSE forms need no tail loop.
}

// The arrays of most kernels fit in a core's own cache, and the kernel goes over them many times: the time
// is then the code's, not the memory's, and a busy neighbour disturbs it less. How often a kernel goes over
// its arrays. A small run for a check does fewer passes too.
static u32 passes(const Bench* b, u32 full) {
    u32 n = b->scale < 100 ? full * b->scale / 100 : full;
    return n < 2 ? 2 : n;
}

// ---- transform: positions by one matrix per group ----

static const u32 GROUP = 1024;

static void transform_setup(Bench* b) {
    b->n = scaled(b, 1 << 14) / GROUP * GROUP;
    if (b->n < GROUP) b->n = GROUP;
    b->groups = b->n / GROUP;
    b->steps = passes(b, 51200);
    for (u32 i = 0; i < 3; i++) {
        b->in[i] = PUSH(&b->arena, f32, b->n);
        b->out[i] = PUSH(&b->arena, f32, b->n);
        for (u32 k = 0; k < b->n; k++) b->in[i][k] = rng_range(&b->rng, -100.0f, 100.0f);
    }
    b->in[3] = PUSH(&b->arena, f32, b->groups * 12);
    for (u32 k = 0; k < b->groups * 12; k++) b->in[3][k] = rng_range(&b->rng, -2.0f, 2.0f);
}

NOINLINE static void transform_run(Bench* b) {
    const f32* x = b->in[0];
    const f32* y = b->in[1];
    const f32* z = b->in[2];
    for (u32 pass = 0; pass < b->steps; pass++) {
        for (u32 g = 0; g < b->groups; g++) {
            const f32* m = b->in[3] + g * 12;
            u32 first = g * GROUP;
            for (u32 row = 0; row < 3; row++) {
                f32* out = b->out[row];
                f32 m0 = m[row * 4], m1 = m[row * 4 + 1], m2 = m[row * 4 + 2], m3 = m[row * 4 + 3];
                for (u32 i = first; i < first + GROUP; i++) out[i] = m0 * x[i] + m1 * y[i] + m2 * z[i] + m3;
            }
        }
    }
}

#ifdef DATA_SIMD
NOINLINE static void transform_run_simd(Bench* b) {
    const f32* x = b->in[0];
    const f32* y = b->in[1];
    const f32* z = b->in[2];
    for (u32 pass = 0; pass < b->steps; pass++) {
        for (u32 g = 0; g < b->groups; g++) {
            const f32* m = b->in[3] + g * 12;
            u32 first = g * GROUP;
            for (u32 row = 0; row < 3; row++) {
                f32* out = b->out[row];
                __m128 m0 = _mm_set1_ps(m[row * 4]), m1 = _mm_set1_ps(m[row * 4 + 1]);
                __m128 m2 = _mm_set1_ps(m[row * 4 + 2]), m3 = _mm_set1_ps(m[row * 4 + 3]);
                for (u32 i = first; i < first + GROUP; i += 4) {
                    __m128 sum = _mm_add_ps(_mm_mul_ps(m0, _mm_loadu_ps(x + i)), _mm_mul_ps(m1, _mm_loadu_ps(y + i)));
                    sum = _mm_add_ps(_mm_add_ps(sum, _mm_mul_ps(m2, _mm_loadu_ps(z + i))), m3);
                    _mm_storeu_ps(out + i, sum);
                }
            }
        }
    }
}
#endif

static u64 transform_check(Bench* b) {
    u64 h = 0;
    for (u32 i = 0; i < 3; i++) h = fold_f32s(h, b->out[i], b->n);
    return h;
}

// ---- integrate: particles stepped inside a box ----

static const f32 BOX_LO = -50.0f, BOX_HI = 50.0f, STEP_DT = 1.0f / 64.0f, GRAVITY = 9.75f;

static void integrate_setup(Bench* b) {
    b->n = scaled(b, 1 << 14);
    b->steps = passes(b, 15360);
    for (u32 i = 0; i < 6; i++) {
        b->in[i] = PUSH(&b->arena, f32, b->n);
        b->out[i] = PUSH(&b->arena, f32, b->n);
        f32 reach = i < 3 ? 50.0f : 30.0f;  // positions, then velocities
        for (u32 k = 0; k < b->n; k++) b->in[i][k] = rng_range(&b->rng, -reach, reach);
    }
}

NOINLINE static void integrate_run(Bench* b) {
    for (u32 i = 0; i < 6; i++) memcpy(b->out[i], b->in[i], sizeof(f32) * b->n);
    for (u32 step = 0; step < b->steps; step++) {
        f32* vy = b->out[4];
        for (u32 i = 0; i < b->n; i++) vy[i] = vy[i] - GRAVITY * STEP_DT;
        for (u32 axis = 0; axis < 3; axis++) {
            f32* p = b->out[axis];
            f32* v = b->out[axis + 3];
            for (u32 i = 0; i < b->n; i++) {
                f32 at = p[i] + v[i] * STEP_DT;
                if (at < BOX_LO) {
                    at = BOX_LO;
                    v[i] = -v[i];
                } else if (at > BOX_HI) {
                    at = BOX_HI;
                    v[i] = -v[i];
                }
                p[i] = at;
            }
        }
    }
}

#ifdef DATA_SIMD
NOINLINE static void integrate_run_simd(Bench* b) {
    for (u32 i = 0; i < 6; i++) memcpy(b->out[i], b->in[i], sizeof(f32) * b->n);
    const __m128 dt = _mm_set1_ps(STEP_DT), lo = _mm_set1_ps(BOX_LO), hi = _mm_set1_ps(BOX_HI);
    const __m128 fall = _mm_set1_ps(GRAVITY * STEP_DT), sign = _mm_castsi128_ps(_mm_set1_epi32((int)0x80000000u));
    for (u32 step = 0; step < b->steps; step++) {
        f32* vy = b->out[4];
        for (u32 i = 0; i < b->n; i += 4) _mm_storeu_ps(vy + i, _mm_sub_ps(_mm_loadu_ps(vy + i), fall));
        for (u32 axis = 0; axis < 3; axis++) {
            f32* p = b->out[axis];
            f32* v = b->out[axis + 3];
            for (u32 i = 0; i < b->n; i += 4) {
                __m128 speed = _mm_loadu_ps(v + i);
                __m128 at = _mm_add_ps(_mm_loadu_ps(p + i), _mm_mul_ps(speed, dt));
                __m128 outside = _mm_or_ps(_mm_cmplt_ps(at, lo), _mm_cmpgt_ps(at, hi));
                _mm_storeu_ps(v + i, _mm_xor_ps(speed, _mm_and_ps(outside, sign)));
                _mm_storeu_ps(p + i, _mm_min_ps(_mm_max_ps(at, lo), hi));
            }
        }
    }
}
#endif

static u64 integrate_check(Bench* b) {
    u64 h = 0;
    for (u32 i = 0; i < 6; i++) h = fold_f32s(h, b->out[i], b->n);
    return h;
}

// ---- cull: spheres against six planes, visible indices written out ----

static void cull_setup(Bench* b) {
    b->n = scaled(b, 1 << 16);
    b->steps = passes(b, 640);
    for (u32 i = 0; i < 4; i++) b->in[i] = PUSH(&b->arena, f32, b->n);
    for (u32 k = 0; k < b->n; k++) {
        for (u32 i = 0; i < 3; i++) b->in[i][k] = rng_range(&b->rng, -400.0f, 400.0f);
        b->in[3][k] = rng_range(&b->rng, 0.5f, 12.0f);
    }
    // An axis-aligned box seen at a slant: each plane is a rough normal and a distance.
    b->in[4] = PUSH(&b->arena, f32, 24 * b->steps);
    for (u32 view = 0; view < b->steps; view++) {
        f32* planes = b->in[4] + view * 24;
        for (u32 p = 0; p < 6; p++) {
            for (u32 i = 0; i < 3; i++) planes[p * 4 + i] = rng_range(&b->rng, -0.25f, 0.25f);
            planes[p * 4 + p / 2] = p & 1 ? -1.0f : 1.0f;
            planes[p * 4 + 3] = rng_range(&b->rng, 150.0f, 300.0f);
        }
    }
    b->a32 = PUSH(&b->arena, u32, b->n + 4);
}

NOINLINE static void cull_run(Bench* b) {
    const f32* x = b->in[0];
    const f32* y = b->in[1];
    const f32* z = b->in[2];
    const f32* radius = b->in[3];
    u64 total = 0;
    u32 count = 0;
    for (u32 view = 0; view < b->steps; view++) {
        const f32* planes = b->in[4] + view * 24;
        count = 0;
        for (u32 i = 0; i < b->n; i++) {
            u32 inside = 1;
            for (u32 p = 0; p < 6; p++) {
                f32 distance = planes[p * 4] * x[i] + planes[p * 4 + 1] * y[i] + planes[p * 4 + 2] * z[i] + planes[p * 4 + 3];
                if (distance < -radius[i]) {
                    inside = 0;
                    break;
                }
            }
            if (inside) b->a32[count++] = i;
        }
        total += count;
    }
    b->count = count;
    b->total = total;
}

#ifdef DATA_SIMD
NOINLINE static void cull_run_simd(Bench* b) {
    const f32* x = b->in[0];
    const f32* y = b->in[1];
    const f32* z = b->in[2];
    const f32* radius = b->in[3];
    const __m128 zero = _mm_setzero_ps();
    u64 total = 0;
    u32 count = 0;
    for (u32 view = 0; view < b->steps; view++) {
        const f32* planes = b->in[4] + view * 24;
        count = 0;
        for (u32 i = 0; i < b->n; i += 4) {
            __m128 px = _mm_loadu_ps(x + i), py = _mm_loadu_ps(y + i), pz = _mm_loadu_ps(z + i);
            __m128 reach = _mm_sub_ps(zero, _mm_loadu_ps(radius + i));
            int inside = 15;
            for (u32 p = 0; p < 6 && inside; p++) {
                __m128 distance = _mm_add_ps(_mm_mul_ps(_mm_set1_ps(planes[p * 4]), px), _mm_mul_ps(_mm_set1_ps(planes[p * 4 + 1]), py));
                distance = _mm_add_ps(_mm_add_ps(distance, _mm_mul_ps(_mm_set1_ps(planes[p * 4 + 2]), pz)), _mm_set1_ps(planes[p * 4 + 3]));
                inside &= ~_mm_movemask_ps(_mm_cmplt_ps(distance, reach));
            }
            // Four stores and a count that moves by what was kept: no branch on the mask.
            b->a32[count] = i;
            count += inside & 1;
            b->a32[count] = i + 1;
            count += inside >> 1 & 1;
            b->a32[count] = i + 2;
            count += inside >> 2 & 1;
            b->a32[count] = i + 3;
            count += inside >> 3 & 1;
        }
        total += count;
    }
    b->count = count;
    b->total = total;
}
#endif

static u64 cull_check(Bench* b) { return fold(fold_u32s(0, b->a32, b->count), b->total); }

// ---- sort: radix sort of 32-bit keys, each with the index it came from ----

static void sort_setup(Bench* b) {
    b->n = scaled(b, 1 << 18);
    b->a32 = PUSH(&b->arena, u32, b->n);  // keys
    b->b32 = PUSH(&b->arena, u32, b->n);  // sorted keys
    b->c32 = PUSH(&b->arena, u32, b->n);  // sorted indices
    b->d32 = PUSH(&b->arena, u32, b->n * 2);  // the other buffer of each pass
    for (u32 i = 0; i < b->n; i++) b->a32[i] = (u32)(rng_next(&b->rng) >> 32);
}

// Least significant digit first, 11 bits a pass. Keys and indices end in keys_out and indices_out;
// spare is 2 * n words.
static void radix_sort(const u32* keys_in, u32 n, u32* keys_out, u32* indices_out, u32* spare) {
    const u32 BITS = 11, BUCKETS = 1u << BITS;
    u32 counts[3][1u << 11];
    memset(counts, 0, sizeof(counts));
    for (u32 i = 0; i < n; i++) {
        u32 key = keys_in[i];
        counts[0][key & (BUCKETS - 1)]++;
        counts[1][key >> BITS & (BUCKETS - 1)]++;
        counts[2][key >> (BITS * 2)]++;
    }
    for (u32 pass = 0; pass < 3; pass++) {
        u32 sum = 0;
        for (u32 k = 0; k < BUCKETS; k++) {
            u32 c = counts[pass][k];
            counts[pass][k] = sum;
            sum += c;
        }
    }
    u32* keys_a = spare;
    u32* indices_a = spare + n;
    for (u32 i = 0; i < n; i++) {
        u32 at = counts[0][keys_in[i] & (BUCKETS - 1)]++;
        keys_a[at] = keys_in[i];
        indices_a[at] = i;
    }
    for (u32 i = 0; i < n; i++) {
        u32 at = counts[1][keys_a[i] >> BITS & (BUCKETS - 1)]++;
        keys_out[at] = keys_a[i];
        indices_out[at] = indices_a[i];
    }
    for (u32 i = 0; i < n; i++) {
        u32 at = counts[2][keys_out[i] >> (BITS * 2)]++;
        keys_a[at] = keys_out[i];
        indices_a[at] = indices_out[i];
    }
    memcpy(keys_out, keys_a, sizeof(u32) * n);
    memcpy(indices_out, indices_a, sizeof(u32) * n);
}

NOINLINE static void sort_run(Bench* b) { radix_sort(b->a32, b->n, b->b32, b->c32, b->d32); }

static u64 sort_check(Bench* b) {
    for (u32 i = 1; i < b->n; i++) {
        if (b->b32[i - 1] > b->b32[i]) return 0;  // Not sorted: no build's checksum is 0.
    }
    return fold_u32s(fold_u32s(1, b->b32, b->n), b->c32, b->n);
}

// ---- hash: an open-addressing table of 64-bit keys ----

static void hash_setup(Bench* b) {
    b->n = scaled(b, 1 << 16);
    u32 slots = 1;
    while (slots < b->n * 2) slots <<= 1;
    b->count = slots;
    b->steps = 4;  // lookups for each key stored
    b->a64 = PUSH(&b->arena, u64, b->n);  // keys to store; none is 0
    b->b64 = PUSH(&b->arena, u64, (u64)b->n * b->steps);  // keys to look up: half are stored
    b->c64 = PUSH(&b->arena, u64, slots);  // the table's keys; 0 is an empty slot
    b->a32 = PUSH(&b->arena, u32, slots);  // the table's values
    for (u32 i = 0; i < b->n; i++) b->a64[i] = rng_next(&b->rng) | 1;
    for (u64 i = 0; i < (u64)b->n * b->steps; i++) {
        u64 stored = b->a64[rng_below(&b->rng, b->n)];
        b->b64[i] = rng_next(&b->rng) & 1 ? stored : stored + 1;  // Stored keys are odd, so this one is not stored.
    }
}

NOINLINE static void hash_run(Bench* b) {
    u64* keys = b->c64;
    u32* values = b->a32;
    u32 mask = b->count - 1;
    u32 shift = 64;
    for (u32 s = b->count; s > 1; s >>= 1) shift--;
    memset(keys, 0, sizeof(u64) * b->count);
    for (u32 i = 0; i < b->n; i++) {
        u64 key = b->a64[i];
        u32 slot = (u32)(key * 0x9E3779B97F4A7C15ull >> shift);
        while (keys[slot] != 0 && keys[slot] != key) slot = (slot + 1) & mask;
        keys[slot] = key;
        values[slot] = i;
    }
    u64 found = 0, sum = 0;
    u64 lookups = (u64)b->n * b->steps;
    for (u64 i = 0; i < lookups; i++) {
        u64 key = b->b64[i];
        u32 slot = (u32)(key * 0x9E3779B97F4A7C15ull >> shift);
        while (keys[slot] != 0 && keys[slot] != key) slot = (slot + 1) & mask;
        if (keys[slot] == key) {
            found++;
            sum += values[slot];
        }
    }
    b->total = found;
    b->extra = sum;
}

static u64 hash_check(Bench* b) { return fold(fold(fold_u64s(0, b->c64, b->count), b->total), b->extra); }

// ---- sweep: boxes sorted on one axis, overlapping pairs found ----

static void sweep_setup(Bench* b) {
    b->n = scaled(b, 1 << 17);
    for (u32 i = 0; i < 6; i++) b->in[i] = PUSH(&b->arena, f32, b->n);  // min x y z, max x y z
    for (u32 i = 0; i < 6; i++) b->out[i] = PUSH(&b->arena, f32, b->n);  // the same, in order of min x
    f32 world = 40.0f * sqrtf((f32)b->n);  // The same crowding at every size.
    for (u32 k = 0; k < b->n; k++) {
        for (u32 i = 0; i < 3; i++) {
            b->in[i][k] = rng_range(&b->rng, 0.0f, i == 0 ? world * 8.0f : world);
            b->in[i + 3][k] = b->in[i][k] + rng_range(&b->rng, 20.0f, i == 0 ? 2400.0f : 800.0f);
        }
    }
    b->a32 = PUSH(&b->arena, u32, b->n);  // sort keys
    b->b32 = PUSH(&b->arena, u32, b->n);
    b->c32 = PUSH(&b->arena, u32, b->n);  // box indices in order of min x
    b->d32 = PUSH(&b->arena, u32, b->n * 2);
}

NOINLINE static void sweep_run(Bench* b) {
    u32 n = b->n;
    for (u32 i = 0; i < n; i++) b->a32[i] = (u32)(b->in[0][i] * 16.0f);
    radix_sort(b->a32, n, b->b32, b->c32, b->d32);
    for (u32 field = 0; field < 6; field++) {
        const f32* from = b->in[field];
        f32* to = b->out[field];
        for (u32 i = 0; i < n; i++) to[i] = from[b->c32[i]];
    }
    const f32* min_x = b->out[0];
    const f32* min_y = b->out[1];
    const f32* min_z = b->out[2];
    const f32* max_x = b->out[3];
    const f32* max_y = b->out[4];
    const f32* max_z = b->out[5];
    u64 pairs = 0, h = 0;
    for (u32 i = 0; i < n; i++) {
        f32 end = max_x[i];
        for (u32 j = i + 1; j < n && min_x[j] <= end; j++) {
            if (min_y[j] <= max_y[i] && min_y[i] <= max_y[j] && min_z[j] <= max_z[i] && min_z[i] <= max_z[j]) {
                pairs++;
                h += (u64)b->c32[i] * 0x9E3779B1u ^ b->c32[j];
            }
        }
    }
    b->total = pairs;
    b->extra = h;
}

static u64 sweep_check(Bench* b) { return fold(fold(fold_u32s(0, b->c32, b->n), b->total), b->extra); }

// ---- blend: two poses of joint rotations blended and normalized ----

static void blend_setup(Bench* b) {
    b->n = scaled(b, 1 << 13);
    b->steps = passes(b, 28160);
    for (u32 i = 0; i < 9; i++) b->in[i] = PUSH(&b->arena, f32, b->n);  // a.xyzw, b.xyzw, weight
    for (u32 i = 0; i < 4; i++) b->out[i] = PUSH(&b->arena, f32, b->n);
    for (u32 k = 0; k < b->n; k++) {
        for (u32 pose = 0; pose < 2; pose++) {
            f32 q[4] = {};
            f32 length = 0.0f;
            for (u32 i = 0; i < 4; i++) {
                q[i] = rng_range(&b->rng, -1.0f, 1.0f);
                length += q[i] * q[i];
            }
            length = sqrtf(length + 1.0e-6f);
            for (u32 i = 0; i < 4; i++) b->in[pose * 4 + i][k] = q[i] / length;
        }
        b->in[8][k] = rng_unit(&b->rng);
    }
}

NOINLINE static void blend_run(Bench* b) {
    const f32* weight = b->in[8];
    for (u32 pass = 0; pass < b->steps; pass++) {
        f32 bias = (f32)(pass & 31) * (1.0f / 64.0f);
        for (u32 i = 0; i < b->n; i++) {
            f32 ax = b->in[0][i], ay = b->in[1][i], az = b->in[2][i], aw = b->in[3][i];
            f32 bx = b->in[4][i], by = b->in[5][i], bz = b->in[6][i], bw = b->in[7][i];
            f32 dot = ax * bx + ay * by + az * bz + aw * bw;
            if (dot < 0.0f) {  // The short way round.
                bx = -bx;
                by = -by;
                bz = -bz;
                bw = -bw;
            }
            f32 t = weight[i] + bias;
            f32 x = ax + t * (bx - ax), y = ay + t * (by - ay), z = az + t * (bz - az), w = aw + t * (bw - aw);
            f32 scale = 1.0f / sqrtf(x * x + y * y + z * z + w * w);
            b->out[0][i] = x * scale;
            b->out[1][i] = y * scale;
            b->out[2][i] = z * scale;
            b->out[3][i] = w * scale;
        }
    }
}

#ifdef DATA_SIMD
NOINLINE static void blend_run_simd(Bench* b) {
    const f32* weight = b->in[8];
    const __m128 sign = _mm_castsi128_ps(_mm_set1_epi32((int)0x80000000u)), one = _mm_set1_ps(1.0f);
    for (u32 pass = 0; pass < b->steps; pass++) {
        __m128 bias = _mm_set1_ps((f32)(pass & 31) * (1.0f / 64.0f));
        for (u32 i = 0; i < b->n; i += 4) {
            __m128 ax = _mm_loadu_ps(b->in[0] + i), ay = _mm_loadu_ps(b->in[1] + i), az = _mm_loadu_ps(b->in[2] + i), aw = _mm_loadu_ps(b->in[3] + i);
            __m128 bx = _mm_loadu_ps(b->in[4] + i), by = _mm_loadu_ps(b->in[5] + i), bz = _mm_loadu_ps(b->in[6] + i), bw = _mm_loadu_ps(b->in[7] + i);
            __m128 dot = _mm_add_ps(_mm_add_ps(_mm_add_ps(_mm_mul_ps(ax, bx), _mm_mul_ps(ay, by)), _mm_mul_ps(az, bz)), _mm_mul_ps(aw, bw));
            __m128 flip = _mm_and_ps(_mm_cmplt_ps(dot, _mm_setzero_ps()), sign);
            bx = _mm_xor_ps(bx, flip);
            by = _mm_xor_ps(by, flip);
            bz = _mm_xor_ps(bz, flip);
            bw = _mm_xor_ps(bw, flip);
            __m128 t = _mm_add_ps(_mm_loadu_ps(weight + i), bias);
            __m128 x = _mm_add_ps(ax, _mm_mul_ps(t, _mm_sub_ps(bx, ax))), y = _mm_add_ps(ay, _mm_mul_ps(t, _mm_sub_ps(by, ay)));
            __m128 z = _mm_add_ps(az, _mm_mul_ps(t, _mm_sub_ps(bz, az))), w = _mm_add_ps(aw, _mm_mul_ps(t, _mm_sub_ps(bw, aw)));
            __m128 length = _mm_add_ps(_mm_add_ps(_mm_add_ps(_mm_mul_ps(x, x), _mm_mul_ps(y, y)), _mm_mul_ps(z, z)), _mm_mul_ps(w, w));
            __m128 scale = _mm_div_ps(one, _mm_sqrt_ps(length));
            _mm_storeu_ps(b->out[0] + i, _mm_mul_ps(x, scale));
            _mm_storeu_ps(b->out[1] + i, _mm_mul_ps(y, scale));
            _mm_storeu_ps(b->out[2] + i, _mm_mul_ps(z, scale));
            _mm_storeu_ps(b->out[3] + i, _mm_mul_ps(w, scale));
        }
    }
}
#endif

static u64 blend_check(Bench* b) {
    u64 h = 0;
    for (u32 i = 0; i < 4; i++) h = fold_f32s(h, b->out[i], b->n);
    return h;
}

// ---- bits: set operations, counting, and walking the set bits ----

static void bits_setup(Bench* b) {
    b->n = scaled(b, 1 << 14);  // 64-bit words
    b->steps = passes(b, 8192);
    b->a64 = PUSH(&b->arena, u64, b->n);
    b->b64 = PUSH(&b->arena, u64, b->n);
    b->c64 = PUSH(&b->arena, u64, b->n);
    for (u32 i = 0; i < b->n; i++) {
        b->a64[i] = rng_next(&b->rng) & rng_next(&b->rng);  // a quarter of the bits
        b->b64[i] = rng_next(&b->rng) & rng_next(&b->rng) & rng_next(&b->rng);  // an eighth
    }
}

static inline u32 count_bits(u64 v) {
    v = v - (v >> 1 & 0x5555555555555555ull);
    v = (v & 0x3333333333333333ull) + (v >> 2 & 0x3333333333333333ull);
    v = (v + (v >> 4)) & 0x0F0F0F0F0F0F0F0Full;
    return (u32)(v * 0x0101010101010101ull >> 56);
}

NOINLINE static void bits_run(Bench* b) {
    u64 total = 0, walked = 0;
    for (u32 pass = 0; pass < b->steps; pass++) {
        const u64* x = b->a64;
        const u64* y = b->b64;
        u64* out = b->c64;
        u32 turn = pass % 9 * 7 + 1;
        for (u32 i = 0; i < b->n; i++) {
            u64 mixed = (x[i] | y[i]) & ~(x[i] & (y[i] << turn | y[i] >> (64 - turn)));
            out[i] = mixed;
            total += count_bits(mixed);
        }
        for (u32 i = 0; i < b->n; i += 8) {  // Every eighth word, bit by bit.
            for (u64 word = out[i]; word != 0; word &= word - 1) {
                u64 lowest = word & (0 - word);
                walked += (u64)i * 64 + count_bits(lowest - 1);
            }
        }
    }
    b->total = total;
    b->extra = walked;
}

#ifdef DATA_POPCNT
NOINLINE static void bits_run_simd(Bench* b) {
    u64 total = 0, walked = 0;
    for (u32 pass = 0; pass < b->steps; pass++) {
        const u64* x = b->a64;
        const u64* y = b->b64;
        u64* out = b->c64;
        u32 turn = pass % 9 * 7 + 1;
        for (u32 i = 0; i < b->n; i++) {
            u64 mixed = (x[i] | y[i]) & ~(x[i] & (y[i] << turn | y[i] >> (64 - turn)));
            out[i] = mixed;
            total += (u64)_mm_popcnt_u64(mixed);
        }
        for (u32 i = 0; i < b->n; i += 8) {
            for (u64 word = out[i]; word != 0; word &= word - 1) walked += (u64)i * 64 + lowest_bit(word);
        }
    }
    b->total = total;
    b->extra = walked;
}
#endif

static u64 bits_check(Bench* b) { return fold(fold(fold_u64s(0, b->c64, b->n), b->total), b->extra); }

// ---- tokenize: text split into names, numbers and marks, names interned ----

static const char MARKS[] = "(){}[];,.+-*/=<>&|!";

static void tokenize_setup(Bench* b) {
    u32 words = 4096;
    u8* vocabulary = PUSH(&b->arena, u8, words * 16);
    for (u32 w = 0; w < words; w++) {
        u32 length = 2 + rng_below(&b->rng, 13);
        for (u32 i = 0; i < length; i++) vocabulary[w * 16 + i] = (u8)("abcdefghijklmnopqrstuvwxyz_ABCDEFGHIJKLMNOPQRSTUVWXYZ"[rng_below(&b->rng, 53)]);
    }
    u64 size = (u64)scaled(b, 48 << 20);
    b->bytes = PUSH(&b->arena, u8, size + 32);
    u64 at = 0;
    while (at + 24 < size) {
        u32 kind = rng_below(&b->rng, 16);
        if (kind < 9) {
            const u8* word = vocabulary + rng_below(&b->rng, words) * 16;
            for (u32 i = 0; i < 16 && word[i]; i++) b->bytes[at++] = word[i];
        } else if (kind < 12) {
            u32 digits = 1 + rng_below(&b->rng, 8);
            for (u32 i = 0; i < digits; i++) b->bytes[at++] = (u8)('0' + rng_below(&b->rng, 10));
        } else {
            b->bytes[at++] = (u8)MARKS[rng_below(&b->rng, sizeof(MARKS) - 1)];
        }
        b->bytes[at++] = rng_below(&b->rng, 12) == 0 ? '\n' : ' ';
    }
    b->byte_count = at;
    b->count = 1 << 14;  // slots of the name table
    b->a32 = PUSH(&b->arena, u32, b->count);  // where each name starts, plus 1; 0 is an empty slot
    b->b32 = PUSH(&b->arena, u32, b->count);  // its length
    b->c32 = PUSH(&b->arena, u32, b->count);  // how often it was seen
}

NOINLINE static void tokenize_run(Bench* b) {
    u8 kind_of[256];
    memset(kind_of, 0, sizeof(kind_of));
    for (u32 c = 'a'; c <= 'z'; c++) kind_of[c] = kind_of[c - 32] = 1;
    kind_of[(u8)'_'] = 1;
    for (u32 c = '0'; c <= '9'; c++) kind_of[c] = 2;
    kind_of[(u8)' '] = kind_of[(u8)'\n'] = 3;
    memset(b->a32, 0, sizeof(u32) * b->count);
    memset(b->c32, 0, sizeof(u32) * b->count);
    const u8* text = b->bytes;
    u32 mask = b->count - 1;
    u64 at = 0, end = b->byte_count, tokens = 0, h = 0, lines = 0;
    while (at < end) {
        u8 c = text[at];
        u8 kind = kind_of[c];
        if (kind == 3) {
            lines += c == '\n';
            at++;
        } else if (kind == 1) {
            u64 start = at;
            u32 hash = 2166136261u;
            while (kind_of[text[at]] == 1 || kind_of[text[at]] == 2) hash = (hash ^ text[at++]) * 16777619u;
            u32 length = (u32)(at - start);
            u32 slot = hash & mask;
            while (b->a32[slot] != 0 && (b->b32[slot] != length || memcmp(text + b->a32[slot] - 1, text + start, length) != 0)) slot = (slot + 1) & mask;
            if (b->a32[slot] == 0) {
                b->a32[slot] = (u32)start + 1;
                b->b32[slot] = length;
            }
            b->c32[slot]++;
            h = fold(h, slot);
            tokens++;
        } else if (kind == 2) {
            u64 value = 0;
            while (kind_of[text[at]] == 2) value = value * 10 + (text[at++] - '0');
            h = fold(h, value);
            tokens++;
        } else {
            h = fold(h, c);
            at++;
            tokens++;
        }
    }
    b->total = tokens;
    b->extra = fold(h, lines);
}

static u64 tokenize_check(Bench* b) { return fold(fold(fold_u32s(0, b->c32, b->count), b->total), b->extra); }

// ---- interpret: a small register machine run through a switch ----

enum Op : u8 { OP_HALT, OP_ADD, OP_SUB, OP_MUL, OP_XOR, OP_AND, OP_SHR, OP_ADDI, OP_LOAD, OP_STORE, OP_JNZ, OP_JZ };

struct Instruction {
    u8 op;
    u8 a;
    u8 b;
    u8 c;
};

// r0 counts down, r1 is the running value, r2 walks memory. r4 to r7 hold constants.
static const Instruction PROGRAM[] = {
    {OP_LOAD, 3, 2, 0},    //  0: r3 = memory[r2]
    {OP_MUL, 3, 3, 4},     //  1: r3 *= r4
    {OP_XOR, 3, 3, 1},     //  2: r3 ^= r1
    {OP_SHR, 8, 3, 7},     //  3: r8 = r3 >> 7
    {OP_ADD, 1, 1, 8},     //  4: r1 += r8
    {OP_AND, 9, 3, 6},     //  5: r9 = r3 & r6
    {OP_JZ, 9, 8, 0},      //  6: if r9 == 0 goto 8
    {OP_XOR, 1, 1, 5},     //  7: r1 ^= r5
    {OP_STORE, 1, 2, 0},   //  8: memory[r2] = r1
    {OP_ADDI, 2, 2, 37},   //  9: r2 += 37
    {OP_AND, 2, 2, 10},    // 10: r2 &= r10
    {OP_ADDI, 0, 0, 255},  // 11: r0 -= 1
    {OP_JNZ, 0, 0, 0},     // 12: if r0 != 0 goto 0
    {OP_HALT, 0, 0, 0},
};

static void interpret_setup(Bench* b) {
    b->n = 4096;
    b->steps = scaled(b, 16 << 20);
    b->a64 = PUSH(&b->arena, u64, b->n);
    b->b64 = PUSH(&b->arena, u64, b->n);
    for (u32 i = 0; i < b->n; i++) b->a64[i] = rng_next(&b->rng);
}

NOINLINE static void interpret_run(Bench* b) {
    u64* memory = b->b64;
    memcpy(memory, b->a64, sizeof(u64) * b->n);
    u64 r[16] = {};
    r[0] = b->steps;
    r[4] = 0x9E3779B97F4A7C15ull;
    r[5] = 0xD1B54A32D192ED03ull;
    r[6] = 0x10;
    r[7] = 7;
    r[10] = b->n - 1;
    u32 pc = 0;
    for (;;) {
        Instruction in = PROGRAM[pc++];
        switch (in.op) {
        case OP_ADD: r[in.a] = r[in.b] + r[in.c]; break;
        case OP_SUB: r[in.a] = r[in.b] - r[in.c]; break;
        case OP_MUL: r[in.a] = r[in.b] * r[in.c]; break;
        case OP_XOR: r[in.a] = r[in.b] ^ r[in.c]; break;
        case OP_AND: r[in.a] = r[in.b] & r[in.c]; break;
        case OP_SHR: r[in.a] = r[in.b] >> (r[in.c] & 63); break;
        case OP_ADDI: r[in.a] = r[in.b] + (u64)(int8_t)in.c; break;
        case OP_LOAD: r[in.a] = memory[r[in.b]]; break;
        case OP_STORE: memory[r[in.b]] = r[in.a]; break;
        case OP_JNZ:
            if (r[in.a] != 0) pc = in.b;
            break;
        case OP_JZ:
            if (r[in.a] == 0) pc = in.b;
            break;
        default:
            b->total = r[1];
            return;
        }
    }
}

static u64 interpret_check(Bench* b) { return fold(fold_u64s(0, b->b64, b->n), b->total); }

// ---- The kernels, and the run ----

struct Kernel {
    const char* name;
    u64 seed;
    u32 megabytes;  // at full size
    u32 passes;  // runs in one timing
    void (*setup)(Bench*);
    void (*run)(Bench*);
    u64 (*check)(Bench*);
};

static const Kernel KERNELS[] = {
    {"transform", 0x1001, 64, 1, transform_setup, transform_run, transform_check},
    {"integrate", 0x1002, 64, 1, integrate_setup, integrate_run, integrate_check},
    {"cull", 0x1003, 64, 1, cull_setup, cull_run, cull_check},
    {"blend", 0x1004, 96, 1, blend_setup, blend_run, blend_check},
#ifdef DATA_SIMD
    {"transform.simd", 0x1001, 64, 1, transform_setup, transform_run_simd, transform_check},
    {"integrate.simd", 0x1002, 64, 1, integrate_setup, integrate_run_simd, integrate_check},
    {"cull.simd", 0x1003, 64, 1, cull_setup, cull_run_simd, cull_check},
    {"blend.simd", 0x1004, 96, 1, blend_setup, blend_run_simd, blend_check},
#endif
    {"bits", 0x1005, 96, 1, bits_setup, bits_run, bits_check},
#ifdef DATA_POPCNT
    {"bits.simd", 0x1005, 96, 1, bits_setup, bits_run_simd, bits_check},
#endif
    {"sort", 0x1006, 16, 144, sort_setup, sort_run, sort_check},
    {"hash", 0x1007, 16, 112, hash_setup, hash_run, hash_check},
    {"sweep", 0x1008, 32, 1, sweep_setup, sweep_run, sweep_check},
    {"tokenize", 0x1009, 64, 3, tokenize_setup, tokenize_run, tokenize_check},
    {"interpret", 0x100A, 1, 1, interpret_setup, interpret_run, interpret_check},
};
static const u32 KERNEL_COUNT = sizeof(KERNELS) / sizeof(KERNELS[0]);
static const u32 MAX_REPS = 64;

int main(int argc, char** argv) {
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
            fprintf(stderr, "usage: data_bench [--scale <percent>] [--reps <n>] [--only <text>] [--json <path>] [--checksums]\n");
            return 2;
        }
    }
    if (scale < 1 || scale > 1000 || reps < 1 || reps > MAX_REPS) {
        fprintf(stderr, "data_bench: --scale is 1 to 1000 and --reps is 1 to %u\n", MAX_REPS);
        return 2;
    }
    FILE* json = 0;
    if (json_path) {
        json = fopen(json_path, "w");
        if (!json) {
            fprintf(stderr, "data_bench: cannot write %s\n", json_path);
            return 2;
        }
        fprintf(json, "{\"benchmark\": \"data\", \"scale\": %u, \"kernels\": [", scale);
    }
    settle_thread();
    u32 written = 0;
    for (u32 k = 0; k < KERNEL_COUNT; k++) {
        const Kernel* kernel = &KERNELS[k];
        if (only && !strstr(kernel->name, only)) continue;
        Bench b = {};
        b.scale = scale;
        b.rng.state = kernel->seed * 0x9E3779B97F4A7C15ull;
        b.arena.size = ((u64)kernel->megabytes * scale / 100 + 4) << 20;
        b.arena.base = (u8*)calloc(b.arena.size, 1);
        if (!b.arena.base) {
            fprintf(stderr, "data_bench: no memory for %s\n", kernel->name);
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
        fprintf(stderr, "data_bench: no kernel named like %s\n", only);
        return 2;
    }
    return 0;
}
