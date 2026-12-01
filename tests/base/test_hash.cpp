#include "base/arena.h"
#include "base/hash.h"
#include "base/hash_index.h"
#include "base/os.h"
#include "test.h"

using namespace uct;

static u32 popcount64(u64 x) {
    u32 n = 0;
    while (x) {
        x &= x - 1;
        ++n;
    }
    return n;
}

TEST(hash_bytes_is_deterministic_and_seeded) {
    const char text[] = "the quick brown fox jumps over the lazy dog";
    u64 a = hash_bytes(text, sizeof(text) - 1);
    CHECK_EQ(a, hash_bytes(text, sizeof(text) - 1));
    CHECK(a != hash_bytes(text, sizeof(text) - 2));
    CHECK(a != hash_bytes(text, sizeof(text) - 1, 1));
    CHECK(hash_bytes(text, 0) == hash_bytes(nullptr, 0));
    CHECK(hash_bytes(nullptr, 0) != hash_bytes(nullptr, 0, 1));
    CHECK_EQ(hash_str(str_lit("abc")), hash_bytes("abc", 3));
}

TEST(hash_bytes_depends_only_on_content) {
    // The same bytes at different addresses and alignments hash the same.
    alignas(16) u8 buffer[256 + 16];
    Rng rng(3);
    u8 content[256];
    for (u8& b : content) b = static_cast<u8>(rng.next());
    for (u32 len = 0; len <= 256; ++len) {
        u64 expected = hash_bytes(content, len);
        for (u32 shift = 1; shift < 16; shift += 3) {
            std::memset(buffer, 0xFF, sizeof(buffer));
            std::memcpy(buffer + shift, content, len);
            if (hash_bytes(buffer + shift, len) != expected) {
                CHECK_EQ(len, ~0u);  // report the failing length
                return;
            }
        }
    }
}

TEST(hash_bytes_never_reads_outside_the_buffer) {
    // Put each input flush against uncommitted pages on both sides; an out-of-bounds read
    // of even one byte faults.
    u64 page = os_page_size();
    u8* region = static_cast<u8*>(os_reserve(page * 3));
    REQUIRE(region != nullptr);
    REQUIRE(os_commit(region + page, page));
    u8* lo = region + page;
    u8* hi = region + page * 2;
    for (u64 i = 0; i < page; ++i) lo[i] = static_cast<u8>(i * 131);

    u64 acc = 0;
    for (u32 len = 0; len <= 300; ++len) {
        acc ^= hash_bytes(hi - len, len);  // ends at the last committed byte
        acc ^= hash_bytes(lo, len);        // starts at the first committed byte
    }
    acc ^= hash_bytes(lo, page);
    CHECK(acc != 0);
    os_release(region, page * 3);
}

TEST(hash_bytes_every_input_bit_matters) {
    // Flipping any single input bit must change the hash, and on average about half of the
    // output bits (avalanche), for every length that takes a different code path.
    Rng rng(4);
    for (u32 len = 1; len <= 80; ++len) {
        u8 data[80];
        for (u32 i = 0; i < len; ++i) data[i] = static_cast<u8>(rng.next());
        u64 base = hash_bytes(data, len);
        u64 flipped_bits = 0;
        for (u32 bit = 0; bit < len * 8; ++bit) {
            data[bit / 8] ^= static_cast<u8>(1u << (bit % 8));
            u64 h = hash_bytes(data, len);
            data[bit / 8] ^= static_cast<u8>(1u << (bit % 8));
            if (h == base) {
                CHECK_EQ(len * 1000 + bit, ~0u);  // this bit is ignored
                return;
            }
            flipped_bits += popcount64(h ^ base);
        }
        u64 average_x100 = flipped_bits * 100 / (u64{len} * 8);
        if (average_x100 < 2600 || average_x100 > 3800) {
            CHECK_EQ(average_x100, 3200);  // expected about 32 of 64 bits
            return;
        }
    }
}

TEST(hash_bytes_distinguishes_lengths_of_zeros_and_prefixes) {
    // All-zero inputs of every length, and every prefix of one string, are classic weak spots.
    u8 zeros[512] = {};
    u64 seen[1026];
    u32 n = 0;
    for (u32 len = 0; len <= 512; ++len) seen[n++] = hash_bytes(zeros, len);
    u8 text[512];
    for (u32 i = 0; i < 512; ++i) text[i] = static_cast<u8>('a' + i % 26);
    for (u32 len = 1; len <= 512; ++len) seen[n++] = hash_bytes(text, len);
    u32 duplicates = 0;
    for (u32 i = 0; i < n; ++i) {
        for (u32 j = 0; j < i; ++j) duplicates += seen[i] == seen[j];
    }
    CHECK_EQ(duplicates, 0);
}

// Hash a realistic key set and check both halves of the output spread evenly over buckets.
// HashIndex uses the top 32 bits, so those are the ones that matter most.
TEST(hash_bytes_distributes_identifier_like_keys) {
    constexpr u32 kKeys = 1u << 18;
    constexpr u32 kBuckets = 1u << 12;
    Arena arena;
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(4)}));
    u32* high = push_array_zero<u32>(&arena, kBuckets);
    u32* low = push_array_zero<u32>(&arena, kBuckets);

    char key[32] = "Member_";
    for (u32 i = 0; i < kKeys; ++i) {
        u32 len = 7 + format_u64(key + 7, i);
        u64 h = hash_bytes(key, len);
        ++high[(h >> 32) & (kBuckets - 1)];
        ++low[h & (kBuckets - 1)];
    }
    // Chi-square against a uniform distribution: expected value is kBuckets-1 = 4095 with a
    // standard deviation of about 90. Anything under 4600 is far inside random variation;
    // a weak hash scores in the tens of thousands.
    double expected = static_cast<double>(kKeys) / kBuckets;
    double chi_high = 0;
    double chi_low = 0;
    for (u32 b = 0; b < kBuckets; ++b) {
        chi_high += (high[b] - expected) * (high[b] - expected) / expected;
        chi_low += (low[b] - expected) * (low[b] - expected) / expected;
    }
    CHECK(chi_high < 4600);
    CHECK(chi_low < 4600);
    CHECK(chi_high > 3600);  // suspiciously perfect would also mean a broken test
    CHECK(chi_low > 3600);
    arena_destroy(&arena);
}

TEST(hash_u64_is_a_bijection_with_avalanche) {
    // Distinct inputs give distinct outputs (spot check on a dense and a sparse range).
    Arena arena;
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    constexpr u32 kBuckets = 1u << 12;
    u32* high = push_array_zero<u32>(&arena, kBuckets);
    for (u64 i = 0; i < (1u << 18); ++i) ++high[(hash_u64(i) >> 32) & (kBuckets - 1)];
    double expected = 64.0;
    double chi = 0;
    for (u32 b = 0; b < kBuckets; ++b) chi += (high[b] - expected) * (high[b] - expected) / expected;
    CHECK(chi < 4600);

    u64 flipped = 0;
    Rng rng(5);
    for (u32 i = 0; i < 1000; ++i) {
        u64 x = rng.next();
        for (u32 bit = 0; bit < 64; ++bit) {
            u64 d = hash_u64(x) ^ hash_u64(x ^ (1ull << bit));
            CHECK(d != 0);
            flipped += popcount64(d);
        }
    }
    u64 average_x100 = flipped * 100 / (1000 * 64);
    CHECK(average_x100 > 3100 && average_x100 < 3300);
    arena_destroy(&arena);
}

// ---- HashIndex --------------------------------------------------------------------------------

TEST(hash_index_find_add_and_growth) {
    Arena arena;
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(256)}));
    Arena keys_arena;
    REQUIRE(arena_init(&keys_arena, {.reserve_size = megabytes(64)}));

    constexpr u32 kCount = 300000;
    u64* keys = push_array<u64>(&keys_arena, kCount);
    HashIndex index;
    index.init(&arena);
    CHECK_EQ(arena.pos, 0);
    auto never = [](u32) { return true; };
    CHECK_EQ(index.find(123, never), HashIndex::kNone);  // empty index

    Rng rng(6);
    for (u32 i = 0; i < kCount; ++i) {
        keys[i] = rng.next() | 1;  // odd, so "even" keys below are guaranteed absent
        u64 h = hash_u64(keys[i]);
        index.add(h, i);
        if ((i & 0xFFF) == 0) {
            // Everything added so far is still found across every growth step.
            for (u32 j = 0; j <= i; j += 97) {
                u64 key = keys[j];
                u32 found = index.find(hash_u64(key), [&](u32 id) { return keys[id] == key; });
                if (found != j) {
                    CHECK_EQ(found, j);
                    break;
                }
            }
        }
    }
    CHECK_EQ(index.count, kCount);
    CHECK(is_pow2(index.capacity));
    CHECK(u64{index.count} * 4 <= u64{index.capacity} * 3);  // load factor bound

    u32 wrong = 0;
    for (u32 i = 0; i < kCount; ++i) {
        u64 key = keys[i];
        wrong += index.find(hash_u64(key), [&](u32 id) { return keys[id] == key; }) != i;
        u64 absent = key & ~1ull;
        wrong += index.find(hash_u64(absent), [&](u32 id) { return keys[id] == absent; }) != HashIndex::kNone;
    }
    CHECK_EQ(wrong, 0);

    // Dead blocks from growth are bounded by the live table.
    CHECK(arena.pos <= 2ull * index.capacity * sizeof(HashIndex::Slot));

    index.clear();
    CHECK_EQ(index.count, 0);
    CHECK_EQ(index.find(hash_u64(keys[0]), never), HashIndex::kNone);
    CHECK_FATAL(index.add(1, HashIndex::kNone));

    arena_destroy(&keys_arena);
    arena_destroy(&arena);
}

TEST(hash_index_survives_identical_hashes) {
    // Worst case: every key has the same hash. Lookups degrade to a scan but stay correct.
    Arena arena;
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));
    HashIndex index;
    index.init(&arena, 2000);
    Slice<HashIndex::Slot> before{index.slots, index.capacity};
    for (u32 i = 0; i < 2000; ++i) index.add(0xDEADBEEF00000000ull, i);
    CHECK(index.slots == before.data);  // pre-sized: no growth for the expected count
    u32 wrong = 0;
    for (u32 i = 0; i < 2000; ++i) {
        wrong += index.find(0xDEADBEEF00000000ull, [&](u32 id) { return id == i; }) != i;
    }
    CHECK_EQ(wrong, 0);
    CHECK_EQ(index.find(0xDEADBEEF00000000ull, [](u32) { return false; }), HashIndex::kNone);
    arena_destroy(&arena);
}
