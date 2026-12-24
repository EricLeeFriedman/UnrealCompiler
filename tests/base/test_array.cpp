#include "base/array.h"
#include "base/os.h"
#include "test.h"

using namespace uct;

TEST(array_push_index_pop) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    Array<u32> a = {};
    a.init(&arena);
    CHECK_EQ(a.count, 0);
    CHECK_EQ(arena.pos, 0);  // init without a capacity allocates nothing

    for (u32 i = 0; i < 1000; ++i) CHECK_EQ(a.push(i * 3), i);
    CHECK_EQ(a.count, 1000);
    CHECK(a.capacity >= 1000);
    u64 sum = 0;
    for (u32 v : a) sum += v;
    CHECK_EQ(sum, 3ull * 999 * 1000 / 2);
    CHECK_EQ(a[0], 0);
    CHECK_EQ(a[999], 2997);
    CHECK_EQ(a.last(), 2997);
    CHECK_EQ(a.slice().count, 1000);
    CHECK(a.slice().data == a.data);

    CHECK_EQ(a.pop(), 2997);
    CHECK_EQ(a.count, 999);
    a.truncate(10);
    CHECK_EQ(a.count, 10);
    CHECK_EQ(a.last(), 27);
    CHECK_FATAL(a.truncate(11));
    a.clear();
    CHECK_EQ(a.count, 0);
    CHECK_FATAL(a.pop());
#if UC_DEBUG
    CHECK_FATAL((void)a[0]);
#endif
    arena_destroy(&arena);
}

TEST(array_in_dedicated_arena_never_moves_or_wastes) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));
    Array<u64> a = {};
    a.init(&arena, 4);
    u64* first = a.data;
    CHECK(a.is_last_in_arena());
    for (u32 i = 0; i < 1000000; ++i) {
        a.push(u64{i} * 7);
        if (a.data != first) {
            CHECK(a.data == first);
            break;
        }
        // Growth in place is by a quarter, never a doubling: checked at every size on the way.
        if (a.capacity > a.count + a.count / 4 + 1024) {
            CHECK_EQ(a.capacity, a.count);
            break;
        }
    }
    CHECK_EQ(a.count, 1000000);
    // The arena holds exactly the array's capacity: nothing was left behind by growth.
    CHECK_EQ(arena.pos, u64{a.capacity} * sizeof(u64));
    // Capacity overshoot stays modest (in-place growth is by a quarter).
    CHECK(a.capacity <= a.count + a.count / 4 + 512);
    bool ok = true;
    for (u32 i = 0; i < a.count; ++i) ok = ok && a[i] == u64{i} * 7;
    CHECK(ok);
    arena_destroy(&arena);
}

TEST(array_in_shared_arena_grows_by_copy) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));
    Array<u32> a = {};
    Array<u32> b = {};
    a.init(&arena);
    b.init(&arena);
    // Interleaved growth: neither array stays last in the arena.
    for (u32 i = 0; i < 50000; ++i) {
        a.push(i);
        b.push(~i);
    }
    bool ok = true;
    for (u32 i = 0; i < 50000; ++i) ok = ok && a[i] == i && b[i] == ~i;
    CHECK(ok);
    CHECK(a.data != b.data);
    // Doubling bounds the total footprint: live capacity plus dead blocks is under 4x the data.
    CHECK(arena.pos < 4ull * 2 * 50000 * sizeof(u32));
    arena_destroy(&arena);
}

TEST(array_push_handles_aliasing_argument) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    Array<u64> a = {};
    a.init(&arena);
    a.push(0xABCDEF);
    arena_push(&arena, 1, 1);  // force growth by copy from now on
    for (u32 i = 0; i < 5000; ++i) a.push(a[0]);  // the argument points into the array
    bool ok = true;
    for (u32 i = 0; i < a.count; ++i) ok = ok && a[i] == 0xABCDEF;
    CHECK(ok);
    arena_destroy(&arena);
}

TEST(array_init_zero) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    std::memset(arena_push(&arena, 6000, 1), 0xEE, 6000);
    arena_reset(&arena);
    Array<u32> a = {};
    a.init_zero(&arena, 5000);
    CHECK_EQ(a.count, 5000);
    u32 nonzero = 0;
    for (u32 x : a) nonzero += x != 0;
    CHECK_EQ(nonzero, 0);
    CHECK_EQ(a.push(7), 5000);
    CHECK_EQ(a[5000], 7);
    arena_destroy(&arena);
}

TEST(array_push_n_append_reserve) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    struct Pair {
        u32 a;
        u32 b;
    };
    Array<Pair> a = {};
    a.init(&arena);
    a.reserve(100);
    CHECK(a.capacity >= 100);
    Pair* stable = a.data;
    for (u32 i = 0; i < 100; ++i) a.push(Pair{i, i * 2});
    CHECK(a.data == stable);  // reserve made the pushes growth-free

    Pair* block = a.push_n(50);
    CHECK(block == a.data + 100);
    for (u32 i = 0; i < 50; ++i) block[i] = Pair{100 + i, 0};
    CHECK_EQ(a.count, 150);
    CHECK(a.push_n(0) == a.data + 150);

    Pair extra[3] = {{1, 2}, {3, 4}, {5, 6}};
    a.append(extra, 3);
    a.append(nullptr, 0);
    CHECK_EQ(a.count, 153);
    CHECK_EQ(a[152].b, 6);
    CHECK_EQ(a[149].a, 149);
    CHECK_EQ(a[99].b, 198);

    a.reserve(10);  // never shrinks
    CHECK(a.capacity >= 153);

    // reserve is about total capacity, independent of how many elements are in use.
    Array<u32> sparse = {};
    sparse.init(&arena, 50);
    sparse.push(1);
    sparse.push(2);
    arena_push(&arena, 1, 1);  // not last in the arena: growth is by copy, to exactly what is asked
    sparse.reserve(200);
    CHECK(sparse.capacity >= 200);
    CHECK_EQ(sparse.count, 2);
    CHECK_EQ(sparse[1], 2);

    // push_n right up to and one past capacity, with a neighbour directly after the storage.
    Array<u32> tight = {};
    tight.init(&arena, 8);
    u32* guard = push_array<u32>(&arena, 4);
    for (u32 i = 0; i < 4; ++i) guard[i] = 0xC0FFEE00 + i;
    std::memset(tight.push_n(8), 0x77, 8 * sizeof(u32));  // exactly fills the capacity
    CHECK_EQ(tight.capacity, 8);
    std::memset(tight.push_n(1), 0x77, sizeof(u32));      // one more must grow, not spill
    CHECK(tight.count <= tight.capacity);
    for (u32 i = 0; i < 4; ++i) CHECK_EQ(guard[i], 0xC0FFEE00 + i);
    u32 spill = tight.capacity - tight.count + 1;
    std::memset(tight.push_n(spill), 0x77, spill * sizeof(u32));
    CHECK(tight.count <= tight.capacity);
    for (u32 i = 0; i < 4; ++i) CHECK_EQ(guard[i], 0xC0FFEE00 + i);
    arena_destroy(&arena);
}

TEST(array_respects_element_alignment) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    struct alignas(64) Wide {
        u8 bytes[64];
    };
    arena_push(&arena, 3, 1);
    Array<Wide> a = {};
    a.init(&arena);
    for (u32 i = 0; i < 300; ++i) {
        Wide w = {};
        std::memset(w.bytes, static_cast<int>(i), sizeof(w.bytes));
        a.push(w);
        CHECK_EQ(reinterpret_cast<u64>(a.data) % 64, 0);
    }
    CHECK_EQ(a[299].bytes[63], 299 & 0xFF);
    arena_destroy(&arena);
}

TEST(array_exhaustion_is_fatal_not_silent) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = kilobytes(64), .commit_chunk = kilobytes(64)}));
    u32 limit = static_cast<u32>(arena.reserved / sizeof(u64));
    for (u32 initial = 0; initial < 40; ++initial) {
        arena_reset(&arena);
        Array<u64> a = {};
        a.init(&arena, initial);
        // In place, so the whole reservation is usable down to the last element, whatever
        // sizes the growth steps happened to land on.
        for (u32 i = 0; i < limit; ++i) a.push(i);
        CHECK_EQ(a.count, limit);
        CHECK_EQ(a.capacity, limit);
        CHECK_FATAL(a.push(1));
        CHECK_EQ(a.count, limit);
        CHECK_EQ(a[limit - 1], limit - 1);
    }
    arena_destroy(&arena);
}

// Random operations checked against a plain fixed array.
TEST(array_model_based_random_operations) {
    constexpr u32 kMax = 200000;
    Arena meta = {};
    REQUIRE(arena_init(&meta, {.reserve_size = megabytes(16)}));
    u32* model = push_array<u32>(&meta, kMax);

    for (u64 seed = 1; seed <= 4; ++seed) {
        Arena arena = {};
        REQUIRE(arena_init(&arena, {.reserve_size = megabytes(256)}));
        Array<u32> a = {};
        a.init(&arena);
        u32 model_count = 0;
        Rng rng = {seed};
        bool shared = (seed & 1) == 0;  // even seeds also allocate other things in the arena

        for (u32 step = 0; step < 100000; ++step) {
            u64 op = rng.below(100);
            if (op < 55 && model_count < kMax) {
                u32 v = static_cast<u32>(rng.next());
                CHECK_EQ(a.push(v), model_count);
                model[model_count++] = v;
            } else if (op < 70 && model_count + 64 < kMax) {
                u32 n = static_cast<u32>(rng.below(64));
                u32* dst = a.push_n(n);
                for (u32 i = 0; i < n; ++i) {
                    u32 v = static_cast<u32>(rng.next());
                    dst[i] = v;
                    model[model_count++] = v;
                }
            } else if (op < 85 && model_count > 0) {
                CHECK_EQ(a.pop(), model[--model_count]);
            } else if (op < 88) {
                u32 keep = static_cast<u32>(rng.below(model_count + 1));
                a.truncate(keep);
                model_count = keep;
            } else if (op < 92 && shared) {
                arena_push(&arena, rng.below(100), 1);
            } else if (model_count > 0) {
                u32 i = static_cast<u32>(rng.below(model_count));
                CHECK_EQ(a[i], model[i]);
            }
            CHECK_EQ(a.count, model_count);
            CHECK(a.count <= a.capacity);
            if (failure_count() > 20) break;
        }
        CHECK(std::memcmp(a.data, model, u64{model_count} * sizeof(u32)) == 0);
        arena_destroy(&arena);
    }
    arena_destroy(&meta);
}
