// The `vector` speed benchmark: timed kernels of the kind of vector code a game engine's math is made of, to
// compare the code two backends make from the same source. See docs/backend/speed-benchmarks.md.
//
// The engine writes its math with SSE intrinsics inside small functions that are always inlined, on vectors of
// four floats (one register) and of four doubles (two registers in a struct). So does this. The kernels fold
// what they wrote into a checksum, as data_bench.cpp's do, and take the same options.
//
//     vector_bench [--scale <percent>] [--reps <n>] [--only <text>] [--json <path>] [--checksums]
//
// It is made for SSE4.2 whatever the build is for. Build it with strict floating point: the checksums are then the same on every compiler.
#include "bench.h"

#include <nmmintrin.h>

#if defined(__clang__)
#pragma clang attribute push(__attribute__((target("sse4.2,popcnt"))), apply_to = function)
#elif defined(__GNUC__)
#pragma GCC target("sse4.2,popcnt")
#endif

typedef uint16_t u16;
typedef double f64;

#if defined(_MSC_VER) && !defined(__clang__)
#define INLINE static __forceinline
#else
#define INLINE static inline __attribute__((always_inline))
#endif

// ---- Vectors of four floats and of four doubles ----

typedef __m128 V4f;
struct V4d {
    __m128d xy;
    __m128d zw;
};

INLINE V4d v4d(__m128d xy, __m128d zw) {
    V4d r = {};
    r.xy = xy;
    r.zw = zw;
    return r;
}
INLINE V4d make4d(f64 x, f64 y, f64 z, f64 w) { return v4d(_mm_setr_pd(x, y), _mm_setr_pd(z, w)); }
INLINE V4d splat4d(f64 x) { return v4d(_mm_set1_pd(x), _mm_set1_pd(x)); }
INLINE V4d load4d(const f64* p) { return v4d(_mm_loadu_pd(p), _mm_loadu_pd(p + 2)); }
INLINE V4d load3d(const f64* p) { return v4d(_mm_loadu_pd(p), _mm_load_sd(p + 2)); }
INLINE void store4d(f64* p, V4d v) {
    _mm_storeu_pd(p, v.xy);
    _mm_storeu_pd(p + 2, v.zw);
}
INLINE void store3d(f64* p, V4d v) {
    _mm_storeu_pd(p, v.xy);
    _mm_store_sd(p + 2, v.zw);
}
INLINE V4d add(V4d a, V4d b) { return v4d(_mm_add_pd(a.xy, b.xy), _mm_add_pd(a.zw, b.zw)); }
INLINE V4d sub(V4d a, V4d b) { return v4d(_mm_sub_pd(a.xy, b.xy), _mm_sub_pd(a.zw, b.zw)); }
INLINE V4d mul(V4d a, V4d b) { return v4d(_mm_mul_pd(a.xy, b.xy), _mm_mul_pd(a.zw, b.zw)); }
INLINE V4d div(V4d a, V4d b) { return v4d(_mm_div_pd(a.xy, b.xy), _mm_div_pd(a.zw, b.zw)); }
INLINE V4d min(V4d a, V4d b) { return v4d(_mm_min_pd(a.xy, b.xy), _mm_min_pd(a.zw, b.zw)); }
INLINE V4d max(V4d a, V4d b) { return v4d(_mm_max_pd(a.xy, b.xy), _mm_max_pd(a.zw, b.zw)); }
INLINE V4d sqrt(V4d a) { return v4d(_mm_sqrt_pd(a.xy), _mm_sqrt_pd(a.zw)); }
INLINE V4d less(V4d a, V4d b) { return v4d(_mm_cmplt_pd(a.xy, b.xy), _mm_cmplt_pd(a.zw, b.zw)); }
INLINE V4d less_equal(V4d a, V4d b) { return v4d(_mm_cmple_pd(a.xy, b.xy), _mm_cmple_pd(a.zw, b.zw)); }
INLINE __m128d pick(__m128d mask, __m128d a, __m128d b) { return _mm_xor_pd(b, _mm_and_pd(mask, _mm_xor_pd(a, b))); }
INLINE V4d select(V4d mask, V4d a, V4d b) { return v4d(pick(mask.xy, a.xy, b.xy), pick(mask.zw, a.zw, b.zw)); }
INLINE int mask_bits(V4d m) { return _mm_movemask_pd(m.xy) | _mm_movemask_pd(m.zw) << 2; }
INLINE V4d floor(V4d a) { return v4d(_mm_floor_pd(a.xy), _mm_floor_pd(a.zw)); }

// The elements of `v` in another order, by numbers known when this is compiled.
template <int X, int Y, int Z, int W> INLINE V4d swizzle(V4d v) {
    __m128d xy = _mm_shuffle_pd(X < 2 ? v.xy : v.zw, Y < 2 ? v.xy : v.zw, (X & 1) | (Y & 1) << 1);
    __m128d zw = _mm_shuffle_pd(Z < 2 ? v.xy : v.zw, W < 2 ? v.xy : v.zw, (Z & 1) | (W & 1) << 1);
    return v4d(xy, zw);
}
template <int I> INLINE V4d replicate(V4d v) { return swizzle<I, I, I, I>(v); }
#define SWIZZLE4F(v, x, y, z, w) _mm_shuffle_ps(v, v, _MM_SHUFFLE(w, z, y, x))
#define SPLAT4F(v, i) SWIZZLE4F(v, i, i, i, i)

INLINE V4d dot4(V4d a, V4d b) {
    V4d p = mul(a, b);
    __m128d s = _mm_add_pd(p.xy, p.zw);
    s = _mm_add_sd(s, _mm_unpackhi_pd(s, s));
    s = _mm_unpacklo_pd(s, s);
    return v4d(s, s);
}
INLINE V4d cross(V4d a, V4d b) {
    V4d c = sub(mul(a, swizzle<1, 2, 0, 3>(b)), mul(swizzle<1, 2, 0, 3>(a), b));
    return swizzle<1, 2, 0, 3>(c);
}

INLINE V4d quat_multiply(V4d a, V4d b) {
    V4d r = mul(replicate<3>(a), b);
    r = add(r, mul(mul(replicate<0>(a), swizzle<3, 2, 1, 0>(b)), make4d(1, -1, 1, -1)));
    r = add(r, mul(mul(replicate<1>(a), swizzle<2, 3, 0, 1>(b)), make4d(1, 1, -1, -1)));
    return add(r, mul(mul(replicate<2>(a), swizzle<1, 0, 3, 2>(b)), make4d(-1, 1, 1, -1)));
}
INLINE V4d quat_rotate(V4d q, V4d v) {
    V4d w = replicate<3>(q);
    V4d t = cross(q, v);
    t = add(t, t);
    return add(add(v, mul(w, t)), cross(q, t));
}
INLINE V4d quat_normalize(V4d q) {
    V4d d = dot4(q, q);
    V4d unit = div(q, sqrt(d));
    return select(less_equal(splat4d(1.0e-8), d), unit, make4d(0, 0, 0, 1));
}

// ---- Numbers the kernels read ----

static f64* random_f64s(Bench* b, u32 n, f32 lo, f32 hi) {
    f64* p = PUSH(&b->arena, f64, n);
    for (u32 i = 0; i < n; i++) p[i] = (f64)rng_range(&b->rng, lo, hi);
    return p;
}
static f32* random_f32s(Bench* b, u32 n, f32 lo, f32 hi) {
    f32* p = PUSH(&b->arena, f32, n);
    for (u32 i = 0; i < n; i++) p[i] = rng_range(&b->rng, lo, hi);
    return p;
}
static u64 fold_f64s(u64 h, const f64* v, u64 n) {
    for (u64 i = 0; i < n; i++) {
        u64 bits = 0;
        memcpy(&bits, &v[i], 8);
        h = fold(h, bits);
    }
    return h;
}

// ---- quats: rotations multiplied and normalized (doubles) ----

static void quats_setup(Bench* b) {
    b->n = 128;
    b->steps = passes(b, 580000);
    b->din[0] = random_f64s(b, b->n * 4, -1, 1);
    b->din[1] = random_f64s(b, b->n * 4, -1, 1);
    b->dout[0] = PUSH(&b->arena, f64, b->n * 4);
}
NOINLINE static void quats_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        const f64 *p = b->din[0], *q = b->din[1];
        f64* o = b->dout[0];
        for (u32 i = 0; i < b->n; i++) store4d(o + i * 4, quat_normalize(quat_multiply(load4d(p + i * 4), load4d(q + i * 4))));
    }
}
static u64 quats_check(Bench* b) { return fold_f64s(0, b->dout[0], b->n * 4); }

// ---- rotate: points turned by a rotation, and the box around them (doubles) ----

static void rotate_setup(Bench* b) {
    b->n = 128;
    b->steps = passes(b, 720000);
    b->din[0] = random_f64s(b, b->n * 3, -100, 100);
    b->din[1] = random_f64s(b, 4, -1, 1);
    b->dout[0] = PUSH(&b->arena, f64, b->n * 3);
    b->dout[1] = PUSH(&b->arena, f64, 8);
}
NOINLINE static void rotate_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        V4d q = load4d(b->din[1]);
        V4d low = splat4d(1.0e30), high = splat4d(-1.0e30);
        for (u32 i = 0; i < b->n; i++) {
            V4d v = quat_rotate(q, load3d(b->din[0] + i * 3));
            low = min(low, v);
            high = max(high, v);
            store3d(b->dout[0] + i * 3, v);
        }
        store4d(b->dout[1], low);
        store4d(b->dout[1] + 4, high);
    }
}
static u64 rotate_check(Bench* b) { return fold_f64s(fold_f64s(0, b->dout[0], b->n * 3), b->dout[1], 8); }

// ---- compose: transforms (rotation, translation, scale) multiplied, as a skeleton's are (doubles) ----

struct Transform {
    V4d rotation, translation, scale;
};

static void compose_setup(Bench* b) {
    b->n = 64;
    b->steps = passes(b, 820000);
    b->din[0] = random_f64s(b, b->n * 12, 0.25f, 1);
    b->din[1] = random_f64s(b, b->n * 12, 0.25f, 1);
    b->dout[0] = PUSH(&b->arena, f64, b->n * 12);
}
NOINLINE static void compose(Transform* o, const Transform* a, const Transform* b) {
    // (Mirrored transforms take another way in the engine, so each multiplication asks.)
    if (mask_bits(less(min(a->scale, b->scale), splat4d(0)))) {
        *o = *a;
        return;
    }
    V4d rotation = quat_multiply(b->rotation, a->rotation);
    V4d moved = quat_rotate(b->rotation, mul(b->scale, a->translation));
    o->scale = mul(a->scale, b->scale);
    o->translation = add(moved, b->translation);
    o->rotation = rotation;
}
NOINLINE static void compose_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        const Transform *p = (const Transform*)b->din[0], *q = (const Transform*)b->din[1];
        Transform* o = (Transform*)b->dout[0];
        for (u32 i = 0; i < b->n; i++) compose(&o[i], &p[i], &q[i]);
    }
}
static u64 compose_check(Bench* b) { return fold_f64s(0, b->dout[0], b->n * 12); }

// ---- inverse: 4x4 matrices of floats inverted by their 2x2 blocks ----

static void inverse_setup(Bench* b) {
    b->n = 128;
    b->steps = passes(b, 310000);
    b->in[0] = random_f32s(b, b->n * 16, -1, 1);
    for (u32 i = 0; i < b->n * 4; i++) b->in[0][i * 4 + i % 4] += 4;
    b->out[0] = PUSH(&b->arena, f32, b->n * 16);
}
INLINE V4f mul2x2(V4f a, V4f b) {
    return _mm_add_ps(_mm_mul_ps(a, SWIZZLE4F(b, 0, 3, 0, 3)), _mm_mul_ps(SWIZZLE4F(a, 1, 0, 3, 2), SWIZZLE4F(b, 2, 1, 2, 1)));
}
INLINE V4f adjugate_mul(V4f a, V4f b) {
    return _mm_sub_ps(_mm_mul_ps(SWIZZLE4F(a, 3, 3, 0, 0), b), _mm_mul_ps(SWIZZLE4F(a, 1, 1, 2, 2), SWIZZLE4F(b, 2, 3, 0, 1)));
}
INLINE V4f mul_adjugate(V4f a, V4f b) {
    return _mm_sub_ps(_mm_mul_ps(a, SWIZZLE4F(b, 3, 0, 3, 0)), _mm_mul_ps(SWIZZLE4F(a, 1, 0, 3, 2), SWIZZLE4F(b, 2, 1, 2, 1)));
}
NOINLINE static void inverse_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        for (u32 i = 0; i < b->n; i++) {
            const f32* m = b->in[0] + i * 16;
            V4f r0 = _mm_loadu_ps(m), r1 = _mm_loadu_ps(m + 4), r2 = _mm_loadu_ps(m + 8), r3 = _mm_loadu_ps(m + 12);
            V4f A = _mm_movelh_ps(r0, r1), B = _mm_movehl_ps(r1, r0), C = _mm_movelh_ps(r2, r3), D = _mm_movehl_ps(r3, r2);
            V4f dets = _mm_sub_ps(_mm_mul_ps(_mm_shuffle_ps(r0, r2, _MM_SHUFFLE(2, 0, 2, 0)), _mm_shuffle_ps(r1, r3, _MM_SHUFFLE(3, 1, 3, 1))),
                                  _mm_mul_ps(_mm_shuffle_ps(r0, r2, _MM_SHUFFLE(3, 1, 3, 1)), _mm_shuffle_ps(r1, r3, _MM_SHUFFLE(2, 0, 2, 0))));
            V4f det_a = SPLAT4F(dets, 0), det_b = SPLAT4F(dets, 1), det_c = SPLAT4F(dets, 2), det_d = SPLAT4F(dets, 3);
            V4f DC = adjugate_mul(D, C), AB = adjugate_mul(A, B);
            V4f X = _mm_sub_ps(_mm_mul_ps(det_d, A), mul2x2(B, DC));
            V4f W = _mm_sub_ps(_mm_mul_ps(det_a, D), mul2x2(C, AB));
            V4f Y = _mm_sub_ps(_mm_mul_ps(det_b, C), mul_adjugate(D, AB));
            V4f Z = _mm_sub_ps(_mm_mul_ps(det_c, B), mul_adjugate(A, DC));
            V4f trace = _mm_mul_ps(AB, SWIZZLE4F(DC, 0, 2, 1, 3));
            trace = _mm_add_ps(trace, _mm_movehl_ps(trace, trace));
            trace = _mm_add_ss(trace, SPLAT4F(trace, 1));
            V4f det = _mm_sub_ps(_mm_add_ps(_mm_mul_ps(det_a, det_d), _mm_mul_ps(det_b, det_c)), SPLAT4F(trace, 0));
            V4f scale = _mm_div_ps(_mm_setr_ps(1, -1, -1, 1), det);
            X = _mm_mul_ps(X, scale), Y = _mm_mul_ps(Y, scale), Z = _mm_mul_ps(Z, scale), W = _mm_mul_ps(W, scale);
            f32* o = b->out[0] + i * 16;
            _mm_storeu_ps(o, _mm_shuffle_ps(X, Y, _MM_SHUFFLE(1, 3, 1, 3)));
            _mm_storeu_ps(o + 4, _mm_shuffle_ps(X, Y, _MM_SHUFFLE(0, 2, 0, 2)));
            _mm_storeu_ps(o + 8, _mm_shuffle_ps(Z, W, _MM_SHUFFLE(1, 3, 1, 3)));
            _mm_storeu_ps(o + 12, _mm_shuffle_ps(Z, W, _MM_SHUFFLE(0, 2, 0, 2)));
        }
    }
}
static u64 inverse_check(Bench* b) { return fold_f32s(0, b->out[0], b->n * 16); }

// ---- skin: vertices moved by the blend of four matrices each (floats) ----

static void skin_setup(Bench* b) {
    b->n = 128;
    b->steps = passes(b, 190000);
    b->in[0] = random_f32s(b, b->n * 3, -10, 10);
    b->in[1] = random_f32s(b, b->n * 3, -1, 1);
    b->in[2] = random_f32s(b, 32 * 12, -1, 1);
    b->bytes = PUSH(&b->arena, u8, b->n * 8);
    for (u32 i = 0; i < b->n * 8; i++) b->bytes[i] = (u8)(i % 8 < 4 ? rng_below(&b->rng, 32) : rng_below(&b->rng, 256));
    b->out[0] = PUSH(&b->arena, f32, b->n * 6);
}
INLINE V4f load3f(const f32* p) { return _mm_movelh_ps(_mm_loadl_pi(_mm_setzero_ps(), (const __m64*)p), _mm_load_ss(p + 2)); }
INLINE void store3f(f32* p, V4f v) {
    _mm_storel_pi((__m64*)p, v);  // (which may be anywhere)
    _mm_store_ss(p + 2, _mm_movehl_ps(v, v));
}
INLINE f32 dot4f(V4f a, V4f b) {
    V4f p = _mm_mul_ps(a, b);
    p = _mm_add_ps(p, _mm_movehl_ps(p, p));
    return _mm_cvtss_f32(_mm_add_ss(p, SPLAT4F(p, 1)));
}
NOINLINE static void skin_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        for (u32 i = 0; i < b->n; i++) {
            const u8* influence = b->bytes + i * 8;
            i32 packed = 0;
            memcpy(&packed, influence + 4, 4);
            V4f weights = _mm_mul_ps(_mm_cvtepi32_ps(_mm_cvtepu8_epi32(_mm_cvtsi32_si128(packed))), _mm_set1_ps(1.0f / 255.0f));
            const f32* bones = b->in[2];
            V4f rows[3] = {};
            for (u32 r = 0; r < 3; r++) {
                rows[r] = _mm_mul_ps(_mm_loadu_ps(bones + influence[0] * 12 + r * 4), SPLAT4F(weights, 0));
                rows[r] = _mm_add_ps(rows[r], _mm_mul_ps(_mm_loadu_ps(bones + influence[1] * 12 + r * 4), SPLAT4F(weights, 1)));
                rows[r] = _mm_add_ps(rows[r], _mm_mul_ps(_mm_loadu_ps(bones + influence[2] * 12 + r * 4), SPLAT4F(weights, 2)));
                rows[r] = _mm_add_ps(rows[r], _mm_mul_ps(_mm_loadu_ps(bones + influence[3] * 12 + r * 4), SPLAT4F(weights, 3)));
            }
            V4f at = _mm_insert_ps(load3f(b->in[0] + i * 3), _mm_set_ss(1), 0x30);
            V4f normal = load3f(b->in[1] + i * 3);
            V4f moved = _mm_setr_ps(dot4f(rows[0], at), dot4f(rows[1], at), dot4f(rows[2], at), 0);
            V4f turned = _mm_setr_ps(dot4f(rows[0], normal), dot4f(rows[1], normal), dot4f(rows[2], normal), 0);
            V4f length = _mm_sqrt_ps(_mm_max_ps(_mm_dp_ps(turned, turned, 0x7F), _mm_set1_ps(1.0e-8f)));
            store3f(b->out[0] + i * 6, moved);
            store3f(b->out[0] + i * 6 + 3, _mm_div_ps(turned, length));
        }
    }
}
static u64 skin_check(Bench* b) { return fold_f32s(0, b->out[0], b->n * 6); }

// ---- boxes: rays against boxes, by the slabs between their sides (floats) ----

static void boxes_setup(Bench* b) {
    b->n = 512;
    b->steps = passes(b, 300000);
    b->in[0] = random_f32s(b, b->n * 8, -10, 10);
    for (u32 i = 0; i < b->n; i++) {
        f32* box = b->in[0] + i * 8;
        for (u32 k = 0; k < 4; k++) box[k + 4] = box[k] + rng_range(&b->rng, 1, 8);
    }
    b->in[1] = random_f32s(b, 8, -3, 3);
    b->a32 = PUSH(&b->arena, u32, b->n + 1);
}
NOINLINE static void boxes_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        V4f start = _mm_loadu_ps(b->in[1]), along = _mm_loadu_ps(b->in[1] + 4);
        V4f parallel = _mm_cmple_ps(_mm_andnot_ps(_mm_set1_ps(-0.0f), along), _mm_set1_ps(1.0e-6f));
        V4f inverse = _mm_blendv_ps(_mm_div_ps(_mm_set1_ps(1), along), _mm_set1_ps(1.0e30f), parallel);
        u32 found = 0;
        for (u32 i = 0; i < b->n; i++) {
            const f32* box = b->in[0] + i * 8;
            V4f t0 = _mm_mul_ps(_mm_sub_ps(_mm_loadu_ps(box), start), inverse);
            V4f t1 = _mm_mul_ps(_mm_sub_ps(_mm_loadu_ps(box + 4), start), inverse);
            V4f enter = _mm_min_ps(t0, t1), leave = _mm_max_ps(t0, t1);
            enter = _mm_max_ps(enter, SWIZZLE4F(enter, 1, 2, 0, 3));
            enter = _mm_max_ps(enter, SWIZZLE4F(enter, 2, 0, 1, 3));
            leave = _mm_min_ps(leave, SWIZZLE4F(leave, 1, 2, 0, 3));
            leave = _mm_min_ps(leave, SWIZZLE4F(leave, 2, 0, 1, 3));
            V4f hit = _mm_and_ps(_mm_cmple_ps(_mm_max_ps(enter, _mm_setzero_ps()), leave), _mm_cmple_ps(enter, _mm_set1_ps(1)));
            b->a32[found] = i;
            found += (u32)_mm_movemask_ps(hit) & 1;
        }
        b->count = found;
    }
}
static u64 boxes_check(Bench* b) { return fold(fold_u32s(0, b->a32, b->count), b->count); }

// ---- angles: rotations from angles, by polynomials for the sine and cosine (doubles in, floats inside) ----

static void angles_setup(Bench* b) {
    b->n = 128;
    b->steps = passes(b, 170000);
    b->din[0] = random_f64s(b, b->n * 3, -720, 720);
    b->dout[0] = PUSH(&b->arena, f64, b->n * 4);
}
INLINE void sin_cos(V4f* sine, V4f* cosine, V4f x) {
    V4f turns = _mm_round_ps(_mm_mul_ps(x, _mm_set1_ps(0.15915494f)), _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
    x = _mm_sub_ps(x, _mm_mul_ps(turns, _mm_set1_ps(6.2831853f)));
    // Into the quarter turns next to 0: there the sine is the same and the cosine has the other sign.
    V4f sign = _mm_and_ps(x, _mm_set1_ps(-0.0f));
    V4f mirrored = _mm_sub_ps(_mm_or_ps(_mm_set1_ps(3.1415927f), sign), x);
    V4f near = _mm_cmple_ps(_mm_andnot_ps(sign, x), _mm_set1_ps(1.5707964f));
    x = _mm_or_ps(_mm_and_ps(near, x), _mm_andnot_ps(near, mirrored));
    sign = _mm_or_ps(_mm_and_ps(near, _mm_set1_ps(1)), _mm_andnot_ps(near, _mm_set1_ps(-1)));
    V4f x2 = _mm_mul_ps(x, x);
    V4f s = _mm_add_ps(_mm_mul_ps(x2, _mm_set1_ps(-2.3889859e-08f)), _mm_set1_ps(2.7525562e-06f));
    s = _mm_add_ps(_mm_mul_ps(s, x2), _mm_set1_ps(-1.9840874e-04f));
    s = _mm_add_ps(_mm_mul_ps(s, x2), _mm_set1_ps(8.3333310e-03f));
    s = _mm_add_ps(_mm_mul_ps(s, x2), _mm_set1_ps(-1.6666667e-01f));
    s = _mm_add_ps(_mm_mul_ps(s, x2), _mm_set1_ps(1));
    *sine = _mm_mul_ps(s, x);
    V4f c = _mm_add_ps(_mm_mul_ps(x2, _mm_set1_ps(-2.6051615e-07f)), _mm_set1_ps(2.4760495e-05f));
    c = _mm_add_ps(_mm_mul_ps(c, x2), _mm_set1_ps(-1.3888378e-03f));
    c = _mm_add_ps(_mm_mul_ps(c, x2), _mm_set1_ps(4.1666638e-02f));
    c = _mm_add_ps(_mm_mul_ps(c, x2), _mm_set1_ps(-0.5f));
    c = _mm_add_ps(_mm_mul_ps(c, x2), _mm_set1_ps(1));
    *cosine = _mm_mul_ps(c, sign);
}
NOINLINE static void angles_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        for (u32 i = 0; i < b->n; i++) {
            V4d angles = load3d(b->din[0] + i * 3);
            angles = sub(angles, mul(floor(div(angles, splat4d(360))), splat4d(360)));
            V4f half = _mm_movelh_ps(_mm_cvtpd_ps(angles.xy), _mm_cvtpd_ps(angles.zw));
            half = _mm_mul_ps(half, _mm_set1_ps(0.0087266463f));
            V4f sine, cosine;
            sin_cos(&sine, &cosine, half);
            V4f pitch = _mm_unpacklo_ps(sine, cosine), roll = _mm_unpackhi_ps(sine, cosine);
            V4f yaw = _mm_movehl_ps(pitch, pitch);
            V4f a = _mm_mul_ps(_mm_mul_ps(SWIZZLE4F(roll, 0, 1, 1, 1), SWIZZLE4F(pitch, 1, 0, 1, 1)), SWIZZLE4F(yaw, 1, 1, 0, 1));
            V4f c = _mm_mul_ps(_mm_mul_ps(SWIZZLE4F(roll, 1, 0, 0, 0), SWIZZLE4F(pitch, 0, 1, 0, 0)), SWIZZLE4F(yaw, 0, 0, 1, 0));
            V4f q = _mm_add_ps(a, _mm_xor_ps(c, _mm_setr_ps(0.0f, -0.0f, 0.0f, -0.0f)));
            store4d(b->dout[0] + i * 4, v4d(_mm_cvtps_pd(q), _mm_cvtps_pd(_mm_movehl_ps(q, q))));
        }
    }
}
static u64 angles_check(Bench* b) { return fold_f64s(0, b->dout[0], b->n * 4); }

// ---- colors: linear colors to bytes and back, through the curve's square root (floats and bytes) ----

static void colors_setup(Bench* b) {
    b->n = 256;
    b->steps = passes(b, 590000);
    b->in[0] = random_f32s(b, b->n * 4, -0.1f, 1.2f);
    b->out[0] = PUSH(&b->arena, f32, b->n * 4);
    b->a32 = PUSH(&b->arena, u32, b->n);
}
NOINLINE static void colors_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        for (u32 i = 0; i < b->n; i++) {
            V4f c = _mm_loadu_ps(b->in[0] + i * 4);
            c = _mm_min_ps(_mm_max_ps(c, _mm_setzero_ps()), _mm_set1_ps(1));
            V4f curved = _mm_sqrt_ps(c);
            c = _mm_blend_ps(curved, c, 8);
            c = _mm_add_ps(_mm_mul_ps(c, _mm_set1_ps(255)), _mm_set1_ps(0.5f));
            __m128i wide = _mm_cvttps_epi32(SWIZZLE4F(c, 2, 1, 0, 3));
            wide = _mm_packs_epi32(wide, wide);
            wide = _mm_packus_epi16(wide, wide);
            b->a32[i] = (u32)_mm_cvtsi128_si32(wide);
        }
        for (u32 i = 0; i < b->n; i++) {
            __m128i zero = _mm_setzero_si128();
            __m128i wide = _mm_unpacklo_epi16(_mm_unpacklo_epi8(_mm_cvtsi32_si128((i32)b->a32[i]), zero), zero);
            V4f c = _mm_mul_ps(_mm_cvtepi32_ps(wide), _mm_set1_ps(1.0f / 255.0f));
            c = SWIZZLE4F(c, 2, 1, 0, 3);
            c = _mm_blend_ps(_mm_mul_ps(c, c), c, 8);
            _mm_storeu_ps(b->out[0] + i * 4, c);
        }
    }
}
static u64 colors_check(Bench* b) { return fold_f32s(fold_u32s(0, b->a32, b->n), b->out[0], b->n * 4); }

// ---- text: bytes widened to 16 bits while they are ASCII, letters made small (bytes) ----

static void text_setup(Bench* b) {
    b->n = 4096;
    b->steps = passes(b, 1480000);
    b->bytes = PUSH(&b->arena, u8, b->n);
    for (u32 i = 0; i < b->n; i++) b->bytes[i] = (u8)(32 + rng_below(&b->rng, 95));
    for (u32 i = 0; i < b->n / 256; i++) b->bytes[rng_below(&b->rng, b->n)] = 0xC3;
    b->a32 = PUSH(&b->arena, u32, b->n / 2);
}
NOINLINE static void text_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        u16* o = (u16*)b->a32;
        u32 others = 0;
        for (u32 i = 0; i < b->n; i += 16) {
            __m128i c = _mm_loadu_si128((const __m128i*)(b->bytes + i));
            __m128i capital = _mm_and_si128(_mm_cmpgt_epi8(c, _mm_set1_epi8('A' - 1)), _mm_cmplt_epi8(c, _mm_set1_epi8('Z' + 1)));
            c = _mm_or_si128(c, _mm_and_si128(capital, _mm_set1_epi8(32)));
            u32 high = (u32)_mm_movemask_epi8(c);
            if (high) {
                others += (u32)_mm_popcnt_u32(high);
                c = _mm_blendv_epi8(c, _mm_set1_epi8('?'), c);
            }
            _mm_storeu_si128((__m128i*)(o + i), _mm_unpacklo_epi8(c, _mm_setzero_si128()));
            _mm_storeu_si128((__m128i*)(o + i + 8), _mm_unpackhi_epi8(c, _mm_setzero_si128()));
        }
        b->count = others;
    }
}
static u64 text_check(Bench* b) { return fold(fold_u32s(0, b->a32, b->n / 2), b->count); }

// ---- groups: a hash table whose slots are looked at sixteen at a time by a byte of their hash ----

static const u32 GROUPS = 256;

static void groups_setup(Bench* b) {
    b->n = 1024;
    b->steps = passes(b, 190000);
    b->bytes = PUSH(&b->arena, u8, GROUPS * 16);
    b->a32 = PUSH(&b->arena, u32, GROUPS * 16);
    b->b32 = PUSH(&b->arena, u32, b->n);
    memset(b->bytes, 0x80, GROUPS * 16);
    for (u32 i = 0; i < GROUPS * 11; i++) {
        u32 key = (u32)rng_next(&b->rng);
        u32 hash = key * 0x9E3779B1u, group = hash >> 24;
        for (;; group = (group + 1) % GROUPS) {
            u32 slot = 0;
            while (slot < 16 && b->bytes[group * 16 + slot] != 0x80) slot++;
            if (slot == 16) continue;
            b->bytes[group * 16 + slot] = (u8)(hash & 0x7F);
            b->a32[group * 16 + slot] = key;
            break;
        }
        if (i < b->n) b->b32[i] = i % 4 ? key : key ^ 0x5555;
    }
}
NOINLINE static u32 find_key(const u8* tags, const u32* keys, u32 key) {
    u32 hash = key * 0x9E3779B1u;
    __m128i wanted = _mm_set1_epi8((char)(hash & 0x7F));
    for (u32 group = hash >> 24;; group = (group + 1) % GROUPS) {
        __m128i have = _mm_load_si128((const __m128i*)(tags + group * 16));
        for (u32 same = (u32)_mm_movemask_epi8(_mm_cmpeq_epi8(have, wanted)); same; same &= same - 1) {
            u32 at = group * 16 + lowest_bit(same);
            if (keys[at] == key) return at;
        }
        if (_mm_movemask_epi8(have)) return ~0u;
    }
}
NOINLINE static void groups_run(Bench* b) {
    u64 h = 0;
    for (u32 s = 0; s < b->steps; s++)
        for (u32 i = 0; i < b->n; i++) h += find_key(b->bytes, b->a32, b->b32[i]);
    b->total = h;
}
static u64 groups_check(Bench* b) { return fold(0, b->total); }

// ---- halves: floats to halves and back with integer operations ----

static void halves_setup(Bench* b) {
    b->n = 512;
    b->steps = passes(b, 1100000);
    b->in[0] = random_f32s(b, b->n, -70000, 70000);
    for (u32 i = 0; i < b->n; i += 3) b->in[0][i] *= 1.0e-13f;  // (Zero as a half: one below the normal ones would cost the processor a hundred cycles.)
    b->out[0] = PUSH(&b->arena, f32, b->n);
    b->a32 = PUSH(&b->arena, u32, b->n / 2);
}
NOINLINE static void halves_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        for (u32 i = 0; i < b->n; i += 4) {
            __m128i bits = _mm_castps_si128(_mm_loadu_ps(b->in[0] + i));
            __m128i sign = _mm_and_si128(bits, _mm_set1_epi32((i32)0x80000000u));
            __m128i size = _mm_xor_si128(bits, sign);
            __m128i normal = _mm_srli_epi32(_mm_add_epi32(size, _mm_set1_epi32((i32)0xC8000FFFu)), 13);
            __m128i small = _mm_sub_epi32(_mm_castps_si128(_mm_add_ps(_mm_castsi128_ps(size), _mm_set1_ps(0.5f))), _mm_castps_si128(_mm_set1_ps(0.5f)));
            __m128i is_small = _mm_cmplt_epi32(size, _mm_set1_epi32(113 << 23));
            __m128i is_large = _mm_cmpgt_epi32(size, _mm_set1_epi32((143 << 23) - 1));
            __m128i half = _mm_blendv_epi8(normal, small, is_small);
            half = _mm_blendv_epi8(half, _mm_set1_epi32(0x7C00), is_large);
            half = _mm_or_si128(half, _mm_srai_epi32(sign, 16));
            half = _mm_packs_epi32(half, half);
            _mm_storel_epi64((__m128i*)((u16*)b->a32 + i), half);
        }
        for (u32 i = 0; i < b->n; i += 4) {
            __m128i half = _mm_cvtepu16_epi32(_mm_loadl_epi64((const __m128i*)((const u16*)b->a32 + i)));
            __m128i size = _mm_and_si128(half, _mm_set1_epi32(0x7FFF));
            __m128i sign = _mm_slli_epi32(_mm_xor_si128(half, size), 16);
            V4f scaled_up = _mm_mul_ps(_mm_castsi128_ps(_mm_slli_epi32(size, 13)), _mm_castsi128_ps(_mm_set1_epi32(239 << 23)));
            __m128i infinite = _mm_and_si128(_mm_cmpgt_epi32(size, _mm_set1_epi32(0x7BFF)), _mm_set1_epi32(255 << 23));
            _mm_storeu_ps(b->out[0] + i, _mm_or_ps(scaled_up, _mm_castsi128_ps(_mm_or_si128(sign, infinite))));
        }
    }
}
static u64 halves_check(Bench* b) { return fold_f32s(fold_u32s(0, b->a32, b->n / 2), b->out[0], b->n); }

// ---- narrow: matrices of doubles made relative to a point and given as floats (doubles to floats) ----

static void narrow_setup(Bench* b) {
    b->n = 128;
    b->steps = passes(b, 630000);
    b->din[0] = random_f64s(b, b->n * 16, -1000, 1000);
    b->din[1] = random_f64s(b, 4, -1000, 1000);
    b->out[0] = PUSH(&b->arena, f32, b->n * 12);
}
NOINLINE static void narrow_run(Bench* b) {
    for (u32 s = 0; s < b->steps; s++) {
        V4d center = v4d(_mm_loadu_pd(b->din[1]), _mm_load_sd(b->din[1] + 2));
        for (u32 i = 0; i < b->n; i++) {
            const f64* m = b->din[0] + i * 16;
            V4d last = sub(load4d(m + 12), center);
            V4d row[4] = {load4d(m), load4d(m + 4), load4d(m + 8), last};
            V4f r[4] = {};
            for (u32 k = 0; k < 4; k++) r[k] = _mm_movelh_ps(_mm_cvtpd_ps(row[k].xy), _mm_cvtpd_ps(row[k].zw));
            _MM_TRANSPOSE4_PS(r[0], r[1], r[2], r[3]);
            for (u32 k = 0; k < 3; k++) _mm_storeu_ps(b->out[0] + i * 12 + k * 4, r[k]);
        }
    }
}
static u64 narrow_check(Bench* b) { return fold_f32s(0, b->out[0], b->n * 12); }

// ---- moves: characters that fall and slide, on vectors of three doubles that are worked on by member, as most game code is ----

struct Vector3 {
    f64 x, y, z;
};
INLINE Vector3 make3(f64 x, f64 y, f64 z) {
    Vector3 r = {};
    r.x = x;
    r.y = y;
    r.z = z;
    return r;
}
INLINE Vector3 operator+(const Vector3& a, const Vector3& b) { return make3(a.x + b.x, a.y + b.y, a.z + b.z); }
INLINE Vector3 operator-(const Vector3& a, const Vector3& b) { return make3(a.x - b.x, a.y - b.y, a.z - b.z); }
INLINE Vector3 operator*(const Vector3& a, f64 s) { return make3(a.x * s, a.y * s, a.z * s); }
INLINE f64 dot(const Vector3& a, const Vector3& b) { return a.x * b.x + a.y * b.y + a.z * b.z; }
INLINE Vector3 cross(const Vector3& a, const Vector3& b) { return make3(a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x); }

struct Character {
    Vector3 location, velocity, acceleration, floor;
    f64 friction, longest;
};

static void moves_setup(Bench* b) {
    b->n = 64;
    b->steps = passes(b, 520000);
    b->din[0] = random_f64s(b, b->n * 14, -1, 1);
    b->dout[0] = PUSH(&b->arena, f64, b->n * 14);
    b->dout[1] = PUSH(&b->arena, f64, 8);
}
NOINLINE static Vector3 slide(const Vector3& delta, const Vector3& normal, f64 left) { return (delta - normal * dot(delta, normal)) * left; }
NOINLINE static void move(Character* c, const Vector3& gravity, f64 seconds) {
    const Vector3 old = c->velocity;
    Vector3 velocity = old - old * (c->friction * seconds) + (c->acceleration + gravity) * seconds;
    const f64 squared = dot(velocity, velocity);
    if (squared > c->longest) velocity = velocity * (c->longest / squared);
    Vector3 delta = (old + velocity) * (0.5 * seconds);
    if (dot(delta, c->floor) < 0) {
        delta = slide(delta, c->floor, 0.75);
        velocity = velocity - c->floor * dot(velocity, c->floor);
    }
    c->velocity = velocity;
    c->location = c->location + delta;
}
NOINLINE static void moves_run(Bench* b) {
    const Vector3 gravity = make3(0, 0, -0.98);
    Character* all = (Character*)b->dout[0];
    memcpy(all, b->din[0], b->n * sizeof(Character));
    for (u32 s = 0; s < b->steps; s++) {
        Vector3 middle = make3(0, 0, 0), turned = make3(0, 0, 0);
        for (u32 i = 0; i < b->n; i++) {
            move(&all[i], gravity, 0.0166);
            middle = middle + all[i].location;
            turned = turned + cross(all[i].velocity, all[i].floor);
        }
        middle = middle * (1.0 / b->n);
        *(Vector3*)b->dout[1] = middle;
        *(Vector3*)(b->dout[1] + 3) = turned;
        // (Those that went far come back.)
        for (u32 i = 0; i < b->n; i++) all[i].location = all[i].location - middle * 0.01 - all[i].location * 0.001;
    }
}
static u64 moves_check(Bench* b) { return fold_f64s(fold_f64s(0, b->dout[0], b->n * 14), b->dout[1], 6); }

// ---- The kernels ----

static const Kernel KERNELS[] = {
    {"quats", 0x2001, 4, 1, quats_setup, quats_run, quats_check},
    {"rotate", 0x2002, 4, 1, rotate_setup, rotate_run, rotate_check},
    {"compose", 0x2003, 4, 1, compose_setup, compose_run, compose_check},
    {"inverse", 0x2004, 4, 1, inverse_setup, inverse_run, inverse_check},
    {"skin", 0x2005, 4, 1, skin_setup, skin_run, skin_check},
    {"boxes", 0x2006, 4, 1, boxes_setup, boxes_run, boxes_check},
    {"angles", 0x2007, 4, 1, angles_setup, angles_run, angles_check},
    {"colors", 0x2008, 4, 1, colors_setup, colors_run, colors_check},
    {"text", 0x2009, 4, 1, text_setup, text_run, text_check},
    {"groups", 0x200A, 4, 1, groups_setup, groups_run, groups_check},
    {"halves", 0x200B, 4, 1, halves_setup, halves_run, halves_check},
    {"narrow", 0x200C, 4, 1, narrow_setup, narrow_run, narrow_check},
    {"moves", 0x200D, 4, 1, moves_setup, moves_run, moves_check},
};
static const u32 KERNEL_COUNT = sizeof(KERNELS) / sizeof(KERNELS[0]);

#if defined(__clang__)
#pragma clang attribute pop
#endif

int main(int argc, char** argv) { return bench_main("vector", KERNELS, KERNEL_COUNT, argc, argv); }
