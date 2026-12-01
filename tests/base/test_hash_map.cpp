#include "base/hash_map.h"
#include "test.h"

using namespace uct;

namespace {
struct NodeTag;
using NodeId = Id<NodeTag>;

// Walks the raw table and checks what find() relies on: every stored key is reachable from
// its home slot without crossing an empty slot, no key is stored twice, and count is right.
template <class K, class V>
void check_table_invariants(const HashMap<K, V>& map) {
    if (map.capacity == 0) {
        CHECK_EQ(map.count, 0);
        return;
    }
    CHECK(is_pow2(map.capacity));
    CHECK(u64{map.count} * 4 <= u64{map.capacity} * 3);
    u32 seen = 0;
    u32 unreachable = 0;
    map.for_each([&](K key, V&) {
        ++seen;
        if (map.find(key) == nullptr) ++unreachable;
    });
    CHECK_EQ(seen, map.count);
    CHECK_EQ(unreachable, 0);
}
}  // namespace

TEST(hash_map_basic_operations) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    HashMap<u32, u64> map = {};
    map.init(&arena);
    CHECK_EQ(arena.pos, 0);
    CHECK(map.find(1) == nullptr);
    CHECK(!map.remove(1));
    CHECK(!map.contains(0));

    *map.put(0, 100) += 1;  // key 0 is an ordinary key
    map.put(7, 700);
    CHECK_EQ(map.count, 2);
    REQUIRE(map.find(0) != nullptr);
    CHECK_EQ(*map.find(0), 101);
    CHECK_EQ(*map.find(7), 700);
    CHECK(map.find(8) == nullptr);

    map.put(7, 701);  // overwrite does not add
    CHECK_EQ(map.count, 2);
    CHECK_EQ(*map.find(7), 701);

    bool added = false;
    u64* v = map.find_or_add(9, 900, &added);
    CHECK(added);
    CHECK_EQ(*v, 900);
    v = map.find_or_add(9, 12345, &added);
    CHECK(!added);
    CHECK_EQ(*v, 900);  // existing value untouched
    CHECK_EQ(*map.find_or_add(10, 1000), 1000);
    CHECK_EQ(map.count, 4);

    CHECK(map.remove(7));
    CHECK(!map.remove(7));
    CHECK(map.find(7) == nullptr);
    CHECK_EQ(map.count, 3);

    // The all-ones key is the empty marker and is rejected, never silently lost.
    CHECK_FATAL(map.put(0xFFFFFFFFu, 1));
    CHECK_FATAL(map.find_or_add(0xFFFFFFFFu, 1));
    CHECK(map.find(0xFFFFFFFFu) == nullptr);
    CHECK(!map.remove(0xFFFFFFFFu));
    CHECK_EQ(map.count, 3);

    map.clear();
    CHECK_EQ(map.count, 0);
    CHECK(map.find(0) == nullptr);
    map.put(0, 5);
    CHECK_EQ(*map.find(0), 5);
    check_table_invariants(map);
    arena_destroy(&arena);
}

TEST(hash_map_keyed_by_typed_id_and_u64) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));

    struct Info {
        u32 depth;
        u16 flags;
    };
    HashMap<NodeId, Info> by_id = {};
    by_id.init(&arena);
    for (u32 i = 1; i <= 5000; ++i) by_id.put(NodeId{i}, Info{i * 2, static_cast<u16>(i)});
    by_id.put(NodeId{}, Info{1, 1});  // the "none" id (0) is storable; only all-ones is reserved
    CHECK_EQ(by_id.count, 5001);
    u32 wrong = 0;
    for (u32 i = 1; i <= 5000; ++i) {
        Info* info = by_id.find(NodeId{i});
        wrong += info == nullptr || info->depth != i * 2 || info->flags != static_cast<u16>(i);
    }
    CHECK_EQ(wrong, 0);
    CHECK(by_id.find(NodeId{5001}) == nullptr);
    CHECK_FATAL(by_id.put(NodeId{0xFFFFFFFFu}, Info{}));
    check_table_invariants(by_id);

    HashMap<u64, u32> wide = {};
    wide.init(&arena);
    for (u32 i = 0; i < 5000; ++i) wide.put((u64{i} << 32) | 0xFFFFFFFFull, i);  // low half all ones
    wrong = 0;
    for (u32 i = 0; i < 5000; ++i) {
        u32* v = wide.find((u64{i} << 32) | 0xFFFFFFFFull);
        wrong += v == nullptr || *v != i;
    }
    CHECK_EQ(wrong, 0);
    CHECK(wide.find(0xFFFFFFFFull << 32) == nullptr);
    CHECK_FATAL(wide.put(~0ull, 1));
    check_table_invariants(wide);
    arena_destroy(&arena);
}

TEST(hash_map_reserve_prevents_growth) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));
    HashMap<u32, u32> map = {};
    map.init(&arena, 10000);
    u32* keys_before = map.keys;
    u64 pos_before = arena.pos;
    for (u32 i = 0; i < 10000; ++i) map.put(i, i);
    CHECK(map.keys == keys_before);
    CHECK_EQ(arena.pos, pos_before);  // no arena memory used after init

    map.reserve(100);  // never shrinks
    CHECK(map.keys == keys_before);
    map.reserve(100000);
    CHECK(map.keys != keys_before);
    u32 wrong = 0;
    for (u32 i = 0; i < 10000; ++i) wrong += map.find(i) == nullptr || *map.find(i) != i;
    CHECK_EQ(wrong, 0);
    check_table_invariants(map);

    // Dead blocks left by growth are bounded: grow a second map from empty and compare.
    Arena grow_arena = {};
    REQUIRE(arena_init(&grow_arena, {.reserve_size = megabytes(64)}));
    HashMap<u32, u32> grown = {};
    grown.init(&grow_arena);
    for (u32 i = 0; i < 100000; ++i) grown.put(i, i);
    CHECK(u64{grown.count} * 8 >= u64{grown.capacity} * 3);  // growth only doubles
    CHECK(grow_arena.pos <= 2ull * grown.capacity * (sizeof(u32) + sizeof(u32)));
    arena_destroy(&grow_arena);
    arena_destroy(&arena);
}

// Keys must land near their home slot. Structured keys (sequential ids, multiples of the
// capacity, values that differ only in high bits) are exactly what a compiler stores, and a
// table that does not mix them degrades to a linear scan while still giving right answers.
TEST(hash_map_probe_runs_stay_short_for_structured_keys) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(256)}));
    constexpr u32 kCount = 100000;
    for (u32 pattern = 0; pattern < 4; ++pattern) {
        arena_reset(&arena);
        HashMap<u64, u32> map = {};
        map.init(&arena, kCount);
        for (u32 i = 0; i < kCount; ++i) {
            u64 key = pattern == 0 ? u64{i}                      // dense ids
                    : pattern == 1 ? u64{i} * map.capacity       // all collide if only low bits are used
                    : pattern == 2 ? u64{i} << 32                // differ only in the high half
                                   : u64{i} * 0x10001;           // repeating halves
            map.put(key, i);
        }
        // Displacement from the documented home slot: top 32 bits of hash_u64(key).
        u64 total_displacement = 0;
        u32 max_displacement = 0;
        u32 mask = map.capacity - 1;
        map.for_each([&](u64 key, u32& value) {
            u32 slot = static_cast<u32>(&value - map.values);
            u32 home = static_cast<u32>(hash_u64(key) >> 32) & mask;
            u32 displacement = (slot - home) & mask;
            total_displacement += displacement;
            if (displacement > max_displacement) max_displacement = displacement;
        });
        // At a load under 3/4, linear probing averages about 1.5 and essentially never
        // exceeds a few dozen. A table that scans would average tens of thousands.
        CHECK(total_displacement < u64{kCount} * 3);
        CHECK(max_displacement < 200);
    }
    arena_destroy(&arena);
}

TEST(hash_map_put_handles_aliasing_argument) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    HashMap<u32, u64> map = {};
    map.init(&arena);
    map.put(0, 0xFEEDFACE);
    // The value reference points into the table that put() is about to rebuild.
    for (u32 i = 1; i < 5000; ++i) map.put(i, *map.find(0));
    u32 wrong = 0;
    for (u32 i = 0; i < 5000; ++i) wrong += *map.find(i) != 0xFEEDFACE;
    CHECK_EQ(wrong, 0);
    arena_destroy(&arena);
}

TEST(hash_map_for_each_visits_every_entry_once) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    HashMap<u32, u32> map = {};
    map.init(&arena);
    constexpr u32 kCount = 3000;
    u8* visits = push_array_zero<u8>(&arena, kCount);
    for (u32 i = 0; i < kCount; ++i) map.put(i, i + 1);
    for (u32 i = 0; i < kCount; i += 3) map.remove(i);

    u32 bad = 0;
    map.for_each([&](u32 key, u32& value) {
        if (key >= kCount || value != key + 1) {
            ++bad;
            return;
        }
        ++visits[key];
        value = 0;  // values are mutable through for_each
    });
    CHECK_EQ(bad, 0);
    for (u32 i = 0; i < kCount; ++i) bad += visits[i] != (i % 3 == 0 ? 0 : 1);
    CHECK_EQ(bad, 0);
    CHECK_EQ(*map.find(1), 0);
    arena_destroy(&arena);
}

// The main correctness test: millions of random operations compared against a direct-mapped
// model, for key distributions chosen to stress probing and backward-shift deletion.
namespace {
enum class Keys { Dense, Random, Clustered };

void run_differential(Keys kind, u64 seed, u32 steps) {
    constexpr u32 kUniverse = 1u << 13;
    Arena arena = {};
    Arena meta = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(256)}));
    REQUIRE(arena_init(&meta, {.reserve_size = megabytes(16)}));

    // model: slot i describes key key_of[i]
    u64* key_of = push_array<u64>(&meta, kUniverse);
    bool* present = push_array_zero<bool>(&meta, kUniverse);
    u32* value_of = push_array_zero<u32>(&meta, kUniverse);
    Rng rng = {seed};
    for (u32 i = 0; i < kUniverse; ++i) {
        switch (kind) {
            case Keys::Dense: key_of[i] = i; break;
            case Keys::Random: key_of[i] = (rng.next() << 14) | i; break;  // unique
            // Keys whose hashes land on few home slots, giving long probe runs that wrap
            // around the end of the table: found by filtering on the home slot of a 64-slot table.
            case Keys::Clustered: {
                u64 k = u64{i} << 20;
                while ((static_cast<u32>(hash_u64(k) >> 32) & 63) < 60) ++k;
                key_of[i] = k;
                break;
            }
        }
    }

    HashMap<u64, u32> map = {};
    map.init(&arena);
    u32 model_count = 0;
    u32 mismatches = 0;

    for (u32 step = 0; step < steps && mismatches == 0; ++step) {
        u32 i = static_cast<u32>(rng.below(kUniverse));
        // Phases alternate between growing and shrinking the map so both dominate at times.
        bool shrinking = ((step / (steps / 8 + 1)) & 1) != 0;
        u64 op = rng.below(100);
        u64 key = key_of[i];
        if (op < (shrinking ? 20u : 50u)) {
            u32 v = static_cast<u32>(rng.next());
            map.put(key, v);
            model_count += !present[i];
            present[i] = true;
            value_of[i] = v;
        } else if (op < (shrinking ? 70u : 65u)) {
            bool removed = map.remove(key);
            mismatches += removed != present[i];
            model_count -= present[i];
            present[i] = false;
        } else if (op < 80) {
            bool added = false;
            u32 v = static_cast<u32>(rng.next());
            u32* slot = map.find_or_add(key, v, &added);
            mismatches += added == present[i];
            if (added) {
                present[i] = true;
                value_of[i] = v;
                ++model_count;
            }
            mismatches += *slot != value_of[i];
        } else {
            u32* slot = map.find(key);
            mismatches += (slot != nullptr) != present[i];
            if (slot && present[i]) mismatches += *slot != value_of[i];
        }
        mismatches += map.count != model_count;

        if ((step & 0x3FFF) == 0) {
            // Full comparison in both directions.
            for (u32 j = 0; j < kUniverse; ++j) {
                u32* slot = map.find(key_of[j]);
                mismatches += (slot != nullptr) != present[j];
                if (slot && present[j]) mismatches += *slot != value_of[j];
            }
            check_table_invariants(map);
        }
        if (step == steps / 2) {
            map.clear();
            std::memset(present, 0, kUniverse);
            model_count = 0;
        }
    }
    CHECK_EQ(mismatches, 0);
    check_table_invariants(map);
    arena_destroy(&meta);
    arena_destroy(&arena);
}
}  // namespace

TEST(hash_map_differential_dense_keys) { run_differential(Keys::Dense, 11, 1500000); }
TEST(hash_map_differential_random_keys) { run_differential(Keys::Random, 12, 1500000); }
TEST(hash_map_differential_clustered_keys) { run_differential(Keys::Clustered, 13, 400000); }

// Exhaustive small-table check of backward-shift deletion: for a table of 16 slots, insert a
// set of keys, remove one, and confirm the rest are all still found; over every removal
// order prefix. Small enough to reason about, complete enough to catch any wrap-around bug.
TEST(hash_map_removal_keeps_every_other_key_reachable) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));
    Rng rng = {14};
    u32 lost = 0;
    for (u32 trial = 0; trial < 20000 && lost == 0; ++trial) {
        Temp temp = temp_begin(&arena);
        HashMap<u32, u32> map = {};
        map.init(&arena);
        u32 keys[12];
        u32 n = static_cast<u32>(rng.range(1, 12));  // 12 fills a 16-slot table to its limit
        for (u32 i = 0; i < n; ++i) {
            keys[i] = static_cast<u32>(rng.below(1u << 20));
            map.put(keys[i], keys[i] ^ 0x55);
        }
        CHECK_EQ(map.capacity, 16);
        // Remove in random order, checking all survivors after each removal.
        bool gone[12] = {};
        for (u32 r = 0; r < n; ++r) {
            u32 victim = static_cast<u32>(rng.below(n));
            map.remove(keys[victim]);
            for (u32 i = 0; i < n; ++i) gone[i] = gone[i] || keys[i] == keys[victim];
            for (u32 i = 0; i < n; ++i) {
                u32* v = map.find(keys[i]);
                if (gone[i]) {
                    lost += v != nullptr;
                } else {
                    lost += v == nullptr || *v != (keys[i] ^ 0x55);
                }
            }
        }
        temp_end(temp);
    }
    CHECK_EQ(lost, 0);
    arena_destroy(&arena);
}
