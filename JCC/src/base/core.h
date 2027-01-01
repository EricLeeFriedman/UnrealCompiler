// Core types, assertions and small helpers shared by everything in the compiler.
//
// Rules for code under src/ (enforced by tools/lint/check_no_heap.py and by heap_guard at runtime):
//   - no malloc/new/std containers; memory comes from uc::Arena (base/arena.h)
//   - no exceptions, no RTTI
//   - refer to data by 32-bit index or uc::Id<Tag>, not by pointer, so tables stay relocatable
//   - types are plain data: no constructors, destructors, default member initializers or
//     virtuals. All-zero is the valid empty state; declare locals as `T x = {};` and set things
//     up and tear them down with explicit init/destroy functions (see docs/coding-standards.md,
//     enforced by tools/lint/check_plain_data.py and UC_ASSERT_PLAIN_DATA)
#pragma once

#include <cstddef>
#include <cstdint>
#include <cstring>
#include <type_traits>

#if !defined(UC_DEBUG)
#  if defined(NDEBUG)
#    define UC_DEBUG 0
#  else
#    define UC_DEBUG 1
#  endif
#endif

#if defined(__SANITIZE_ADDRESS__)
#  define UC_ASAN 1
#elif defined(__has_feature)
#  if __has_feature(address_sanitizer)
#    define UC_ASAN 1
#  endif
#endif
#if !defined(UC_ASAN)
#  define UC_ASAN 0
#endif

#if defined(__SANITIZE_THREAD__)
#  define UC_TSAN 1
#elif defined(__has_feature)
#  if __has_feature(thread_sanitizer)
#    define UC_TSAN 1
#  endif
#endif
#if !defined(UC_TSAN)
#  define UC_TSAN 0
#endif

namespace uc {

using u8 = std::uint8_t;
using u16 = std::uint16_t;
using u32 = std::uint32_t;
using u64 = std::uint64_t;
using i8 = std::int8_t;
using i16 = std::int16_t;
using i32 = std::int32_t;
using i64 = std::int64_t;
using usize = std::size_t;

constexpr u64 kilobytes(u64 n) { return n << 10; }
constexpr u64 megabytes(u64 n) { return n << 20; }
constexpr u64 gigabytes(u64 n) { return n << 30; }

// ---- fatal errors ---------------------------------------------------------------------------

// Called for unrecoverable errors (arena exhausted, failed UC_CHECK). Prints "file:line: message"
// to stderr and terminates the process. Never allocates.
// With an `exit_code` the process ends with it, else as one that crashed does.
[[noreturn]] void fatal(const char* file, int line, const char* message, int exit_code = 0);

// A handler runs before the default print-and-abort. It may not return normally if it wants to
// keep the process alive (tests longjmp out of it). Process-wide. Returns the previous handler.
using FatalHandler = void (*)(const char* file, int line, const char* message);
FatalHandler set_fatal_handler(FatalHandler handler);

// Writes the decimal form of `value` to `out` (at least 20 bytes), returns the number of chars.
// No terminator is written.
u32 format_u64(char* out, u64 value);

// UC_CHECK is always on. UC_ASSERT compiles out when UC_DEBUG is 0.
#define UC_CHECK(cond)                                                          \
    do {                                                                        \
        if (!(cond)) [[unlikely]] {                                             \
            ::uc::fatal(__FILE__, __LINE__, "check failed: " #cond);            \
        }                                                                       \
    } while (0)

#define UC_FATAL(message) ::uc::fatal(__FILE__, __LINE__, message)

#if UC_DEBUG
#  define UC_ASSERT(cond) UC_CHECK(cond)
#else
#  define UC_ASSERT(cond) ((void)sizeof(!(cond)))
#endif

// ---- plain data -----------------------------------------------------------------------------

// States, and makes the compiler check, that T has no constructor, destructor, default member
// initializer, virtual or user-written copy: zero-filled bytes are a live T, memcpy copies it,
// and dropping it needs no call. Put one after every type other code builds on.
#define UC_ASSERT_PLAIN_DATA(...)                                                         \
    static_assert(std::is_trivially_default_constructible_v<__VA_ARGS__>,                \
                  #__VA_ARGS__ " must have no constructor and no default member initializers"); \
    static_assert(std::is_trivially_destructible_v<__VA_ARGS__>,                         \
                  #__VA_ARGS__ " must have no destructor");                              \
    static_assert(std::is_trivially_copyable_v<__VA_ARGS__>, #__VA_ARGS__ " must be copyable with memcpy")

// ---- small helpers --------------------------------------------------------------------------

constexpr bool is_pow2(u64 x) { return x != 0 && (x & (x - 1)) == 0; }

// `align` must be a power of two. Wraps to a small value on overflow; callers that take
// untrusted sizes check for that (see arena.cpp).
constexpr u64 align_up(u64 x, u64 align) { return (x + (align - 1)) & ~(align - 1); }

template <class T> constexpr T min_of(T a, T b) { return b < a ? b : a; }
template <class T> constexpr T max_of(T a, T b) { return a < b ? b : a; }

// Smallest power of two >= x (x <= 2^63). next_pow2(0) == 1.
constexpr u64 next_pow2(u64 x) {
    u64 p = 1;
    while (p < x) p <<= 1;
    return p;
}

// ---- typed 32-bit handle ---------------------------------------------------------------------

// A 32-bit index into some table, made distinct per table by Tag. Value 0 is "none", so
// zero-filled memory holds no dangling handles; tables keep element 0 as a sentinel.
template <class Tag>
struct Id {
    u32 value;
    constexpr explicit operator bool() const { return value != 0; }
    friend constexpr bool operator==(Id a, Id b) { return a.value == b.value; }
    friend constexpr bool operator!=(Id a, Id b) { return a.value != b.value; }
};

// ---- views -----------------------------------------------------------------------------------

// A byte string view. Not NUL-terminated unless the producer says so.
struct Str {
    const char* data;
    u64 len;
};
UC_ASSERT_PLAIN_DATA(Str);

template <usize N>
constexpr Str str_lit(const char (&literal)[N]) { return Str{literal, N - 1}; }

inline Str str_from_cstr(const char* cstr) { return Str{cstr, cstr ? std::strlen(cstr) : 0}; }

inline bool str_eq(Str a, Str b) {
    return a.len == b.len && (a.len == 0 || std::memcmp(a.data, b.data, a.len) == 0);
}

// The lengths of the names in a table of structs with a `name` (each under 256), worked out when this is compiled: what a search of the table compares first.
template <u32 N>
struct NameLengths {
    u8 of[N];
};

template <class T, u32 N>
constexpr NameLengths<N> name_lengths(const T (&table)[N]) {
    NameLengths<N> lengths = {};
    for (u32 i = 0; i < N; ++i) {
        u32 len = 0;
        while (table[i].name[len] != 0) ++len;
        lengths.of[i] = static_cast<u8>(len);
    }
    return lengths;
}

template <class T>
struct Slice {
    T* data;
    u64 count;

    T& operator[](u64 i) const {
        UC_ASSERT(i < count);
        return data[i];
    }
    T* begin() const { return data; }
    T* end() const { return data + count; }
};

}  // namespace uc
