// Hash functions. Not stable across versions: never write these values to disk.
#pragma once

#include "base/core.h"

#if defined(_MSC_VER)
#  include <intrin.h>
#endif

namespace uc {

namespace detail {
// 64x64 -> 128 multiply, folded to 64 bits. (_umul128 with every MSVC-compatible compiler,
// clang-cl included, so that ours, which has no 128-bit integers yet, builds the same code.)
inline u64 hash_mum(u64 a, u64 b) {
#if !defined(_MSC_VER)
    unsigned __int128 r = static_cast<unsigned __int128>(a) * b;
    return static_cast<u64>(r) ^ static_cast<u64>(r >> 64);
#else
    u64 hi;
    u64 lo = _umul128(a, b, &hi);
    return lo ^ hi;
#endif
}
inline u64 hash_read64(const u8* p) {
    u64 v;
    std::memcpy(&v, p, 8);
    return v;
}
inline u64 hash_read32(const u8* p) {
    u32 v;
    std::memcpy(&v, p, 4);
    return v;
}
}  // namespace detail

// Hashes `len` bytes. Reads only [data, data+len). All 64 output bits are well mixed.
inline u64 hash_bytes(const void* data, u64 len, u64 seed = 0) {
    constexpr u64 k0 = 0xA0761D6478BD642Full;
    constexpr u64 k1 = 0xE7037ED1A0B428DBull;
    constexpr u64 k2 = 0x8EBC6AF09C88C6E3ull;
    const u8* p = static_cast<const u8*>(data);
    u64 h = seed ^ detail::hash_mum(seed ^ k0, k1);
    u64 a = 0;
    u64 b = 0;
    if (len <= 16) {
        if (len >= 8) {
            a = detail::hash_read64(p);
            b = detail::hash_read64(p + len - 8);
        } else if (len >= 4) {
            a = detail::hash_read32(p);
            b = detail::hash_read32(p + len - 4);
        } else if (len > 0) {
            a = (u64{p[0]} << 16) | (u64{p[len >> 1]} << 8) | p[len - 1];
        }
    } else {
        u64 remaining = len;
        do {
            h = detail::hash_mum(detail::hash_read64(p) ^ k1, detail::hash_read64(p + 8) ^ h);
            p += 16;
            remaining -= 16;
        } while (remaining > 16);
        // The last 16 bytes, overlapping what was already read when len is not a multiple.
        a = detail::hash_read64(p + remaining - 16);
        b = detail::hash_read64(p + remaining - 8);
    }
    a ^= k1;
    b ^= h;
    return detail::hash_mum(k2 ^ len, detail::hash_mum(a, b) ^ k0);
}

inline u64 hash_str(Str s, u64 seed = 0) { return hash_bytes(s.data, s.len, seed); }

// Full-avalanche mix for integer keys (the splitmix64 finaliser). A bijection.
constexpr u64 hash_u64(u64 x) {
    x ^= x >> 30;
    x *= 0xBF58476D1CE4E5B9ull;
    x ^= x >> 27;
    x *= 0x94D049BB133111EBull;
    x ^= x >> 31;
    return x;
}

}  // namespace uc
