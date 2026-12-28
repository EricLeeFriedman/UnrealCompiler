#include "base/hash.h"
#include "base/string_table.h"
#include "test.h"

using namespace uct;

namespace {
// The i-th generated identifier: realistic lengths, many shared prefixes.
u32 make_name(char* out, u32 i) {
    static const char* const kPrefixes[] = {"F", "U", "T", "A", "Get", "Set", "On", "b", "In", "Out_Param_"};
    const char* prefix = kPrefixes[i % 10];
    u32 n = 0;
    while (prefix[n]) {
        out[n] = prefix[n];
        ++n;
    }
    n += format_u64(out + n, i);
    if (i % 7 == 0) {
        std::memcpy(out + n, "_SomeLongerSuffixForVariety", 27);
        n += 27;
    }
    return n;
}
}  // namespace

TEST(strtab_empty_string_is_id_zero) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    CHECK_EQ(strtab_count(&table), 1);
    CHECK_EQ(strtab_intern(&table, Str{}).value, 0);
    CHECK_EQ(strtab_intern(&table, str_lit("")).value, 0);
    CHECK(!strtab_intern(&table, Str{}));  // the empty string is also the "none" id
    Str empty = strtab_get(&table, StrId{});
    CHECK_EQ(empty.len, 0);
    REQUIRE(empty.data != nullptr);
    CHECK_EQ(empty.data[0], 0);
    StrId found{99};
    CHECK(strtab_find(&table, Str{}, &found));
    CHECK_EQ(found.value, 0);
    CHECK_EQ(strtab_count(&table), 1);
    strtab_destroy(&table);
    CHECK(table.bytes.base == nullptr);
}

TEST(strtab_interning_gives_one_dense_id_per_distinct_string) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    StrId a = strtab_intern(&table, str_lit("TArray"));
    StrId b = strtab_intern(&table, str_lit("FString"));
    StrId c = strtab_intern(&table, str_lit("TArray"));
    CHECK_EQ(a.value, 1);  // ids are handed out in first-seen order
    CHECK_EQ(b.value, 2);
    CHECK(a == c);
    CHECK(a != b);
    CHECK_EQ(strtab_count(&table), 3);

    // Near-misses are different strings.
    CHECK_EQ(strtab_intern(&table, str_lit("TArra")).value, 3);
    CHECK_EQ(strtab_intern(&table, str_lit("TArray ")).value, 4);
    CHECK_EQ(strtab_intern(&table, str_lit("tArray")).value, 5);
    CHECK_EQ(strtab_intern(&table, str_lit("TArray\0")).value, 6);  // embedded NUL counts
    CHECK_EQ(strtab_count(&table), 7);

    Str text = strtab_get(&table, a);
    CHECK(str_eq(text, str_lit("TArray")));
    CHECK_EQ(text.data[text.len], 0);
    Str with_nul = strtab_get(&table, StrId{6});
    CHECK_EQ(with_nul.len, 7);
    CHECK(std::memcmp(with_nul.data, "TArray\0", 8) == 0);

    CHECK_FATAL(strtab_get(&table, StrId{7}));  // out of range is checked in every build
    strtab_destroy(&table);
}

TEST(strtab_keeps_its_own_copy) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    char buffer[] = "Mutable";
    StrId id = strtab_intern(&table, str_from_cstr(buffer));
    buffer[0] = 'X';
    CHECK(str_eq(strtab_get(&table, id), str_lit("Mutable")));
    CHECK(strtab_get(&table, id).data != buffer);
    // The modified buffer is now a different string.
    CHECK(strtab_intern(&table, str_from_cstr(buffer)) != id);
    // Interning a string that points into the table's own storage works too.
    Str own = strtab_get(&table, id);
    CHECK(strtab_intern(&table, own) == id);
    CHECK(strtab_intern(&table, Str{own.data + 1, own.len - 1}) != id);
    CHECK(str_eq(strtab_get(&table, id), str_lit("Mutable")));
    strtab_destroy(&table);
}

TEST(strtab_find_does_not_insert) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    StrId out{77};
    CHECK(!strtab_find(&table, str_lit("missing"), &out));
    CHECK_EQ(out.value, 77);  // untouched on a miss
    CHECK_EQ(strtab_count(&table), 1);
    u64 bytes_before = table.bytes.pos;
    StrId id = strtab_intern(&table, str_lit("present"));
    CHECK(strtab_find(&table, str_lit("present"), &out));
    CHECK(out == id);
    CHECK(strtab_find(&table, str_lit("present"), nullptr));
    CHECK(!strtab_find(&table, str_lit("presen"), nullptr));
    CHECK_EQ(strtab_count(&table), 2);
    CHECK_EQ(table.bytes.pos, bytes_before + 8);  // exactly len + NUL per new string
    strtab_destroy(&table);
}

TEST(strtab_all_byte_values_and_long_strings) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(16)}));

    // Every single byte value is its own string.
    StrId singles[256] = {};
    for (u32 b = 0; b < 256; ++b) {
        char ch = static_cast<char>(b);
        singles[b] = strtab_intern(&table, Str{&ch, 1});
    }
    for (u32 b = 0; b < 256; ++b) {
        CHECK_EQ(singles[b].value, b + 1);
        Str s = strtab_get(&table, singles[b]);
        CHECK_EQ(s.len, 1);
        CHECK_EQ(static_cast<u8>(s.data[0]), b);
    }

    // Strings from 0 to 4 MiB, differing only in the last byte or only in length.
    u64 big_len = megabytes(4);
    char* big = push_array<char>(&arena, big_len);
    Rng rng = {21};
    for (u64 i = 0; i < big_len; ++i) big[i] = static_cast<char>(rng.next());
    StrId full = strtab_intern(&table, Str{big, big_len});
    StrId shorter = strtab_intern(&table, Str{big, big_len - 1});
    big[big_len - 1] ^= 1;
    StrId changed = strtab_intern(&table, Str{big, big_len});
    big[big_len - 1] ^= 1;
    CHECK(full != shorter && full != changed && shorter != changed);
    CHECK(strtab_intern(&table, Str{big, big_len}) == full);
    Str stored = strtab_get(&table, full);
    CHECK_EQ(stored.len, big_len);
    CHECK(std::memcmp(stored.data, big, big_len) == 0);
    CHECK_EQ(stored.data[big_len], 0);

    arena_destroy(&arena);
    strtab_destroy(&table);
}

TEST(strtab_one_million_strings_round_trip) {
    constexpr u32 kCount = 1000000;
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    char name[64];

    // Remember where an early string lives: it must never move while the table grows.
    StrId early = strtab_intern(&table, str_lit("EarlyBird"));
    const char* early_data = strtab_get(&table, early).data;

    u32 wrong = 0;
    for (u32 i = 0; i < kCount; ++i) {
        u32 len = make_name(name, i);
        StrId id = strtab_intern(&table, Str{name, len});
        wrong += id.value != i + 2;  // dense, in order (0 is "", 1 is EarlyBird)
    }
    CHECK_EQ(wrong, 0);
    CHECK_EQ(strtab_count(&table), kCount + 2);
    CHECK(strtab_get(&table, early).data == early_data);
    CHECK(str_eq(strtab_get(&table, early), str_lit("EarlyBird")));

    // Second pass: every string maps back to the same id and the same bytes; nothing is added.
    u64 bytes_before = table.bytes.pos;
    for (u32 i = 0; i < kCount; ++i) {
        u32 len = make_name(name, i);
        Str s{name, len};
        StrId id = strtab_intern(&table, s);
        StrId found = {};
        Str stored = strtab_get(&table, StrId{i + 2});
        wrong += id.value != i + 2;
        wrong += !strtab_find(&table, s, &found) || found != id;
        wrong += !str_eq(stored, s) || stored.data[stored.len] != 0;
    }
    CHECK_EQ(wrong, 0);
    CHECK_EQ(strtab_count(&table), kCount + 2);
    CHECK_EQ(table.bytes.pos, bytes_before);

    // Strings that were never interned are not found.
    for (u32 i = kCount; i < kCount + 1000; ++i) {
        u32 len = make_name(name, i);
        wrong += strtab_find(&table, Str{name, len}, nullptr);
    }
    CHECK_EQ(wrong, 0);

    // Entries grew in place: the entries arena holds exactly the entry array.
    CHECK_EQ(table.entries_arena.pos, u64{table.entries.capacity} * sizeof(StringTable::Entry));
    strtab_destroy(&table);
}

// With every string forced onto the same hash, the index cannot tell any two apart, so the
// result rests entirely on the byte comparison. This is what a real hash collision looks like.
TEST(strtab_is_correct_when_every_hash_collides) {
    constexpr u64 kSameHash = 0x1234567800000000ull;
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    // Pairs chosen to defeat a sloppy comparison: prefixes of each other, same length with only
    // the first, last or middle byte different, and differences after an embedded NUL.
    const Str cases[] = {
        str_lit("a"),        str_lit("ab"),        str_lit("abc"),      str_lit("abd"),
        str_lit("xbc"),      str_lit("aXc"),       str_lit("abcd"),     str_lit("abc\0"),
        str_lit("abc\0x"),  str_lit("abc\0y"),   str_lit("b"),        str_lit("ba"),
        str_lit("identifier_with_a_long_shared_prefix_1"),
        str_lit("identifier_with_a_long_shared_prefix_2"),
        str_lit("identifier_with_a_long_shared_prefix_"),
        str_lit("Identifier_with_a_long_shared_prefix_1"),
    };
    constexpr u32 kCases = sizeof(cases) / sizeof(cases[0]);
    StrId ids[kCases] = {};
    for (u32 i = 0; i < kCases; ++i) {
        StrId unused = {};
        CHECK(!strtab_find_hashed(&table, cases[i], kSameHash, &unused));  // not there yet
        ids[i] = strtab_intern_hashed(&table, cases[i], kSameHash);
        CHECK_EQ(ids[i].value, i + 1);  // each one is new
    }
    CHECK_EQ(strtab_count(&table), kCases + 1);
    for (u32 i = 0; i < kCases; ++i) {
        CHECK(strtab_intern_hashed(&table, cases[i], kSameHash) == ids[i]);  // and found again
        StrId found = {};
        CHECK(strtab_find_hashed(&table, cases[i], kSameHash, &found) && found == ids[i]);
        CHECK(str_eq(strtab_get(&table, ids[i]), cases[i]));
    }
    CHECK(!strtab_find_hashed(&table, str_lit("abx"), kSameHash, nullptr));
    CHECK(!strtab_find_hashed(&table, str_lit(""), kSameHash, nullptr));  // "" lives under its real hash
    CHECK_EQ(strtab_count(&table), kCases + 1);
    strtab_destroy(&table);
}

TEST(strtab_hashed_forms_agree_with_plain_forms) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    Str s = str_lit("UObject");
    StrId a = strtab_intern(&table, s);
    CHECK(strtab_intern_hashed(&table, s, hash_str(s)) == a);
    StrId found = {};
    CHECK(strtab_find_hashed(&table, s, hash_str(s), &found) && found == a);
    StrId b = strtab_intern_hashed(&table, str_lit("AActor"), hash_str(str_lit("AActor")));
    CHECK(strtab_find(&table, str_lit("AActor"), &found) && found == b);
    CHECK(strtab_intern(&table, str_lit("AActor")) == b);
    CHECK_EQ(strtab_count(&table), 3);
    strtab_destroy(&table);
}

TEST(strtab_reset_forgets_strings_and_reuses_memory) {
    StringTable table = {};
    REQUIRE(strtab_init(&table));
    char name[64];
    for (u32 i = 0; i < 50000; ++i) strtab_intern(&table, Str{name, make_name(name, i)});
    u64 committed = table.bytes.committed + table.entries_arena.committed + table.index_arena.committed;

    strtab_reset(&table);
    CHECK_EQ(strtab_count(&table), 1);
    CHECK_EQ(strtab_intern(&table, Str{}).value, 0);
    CHECK(!strtab_find(&table, Str{name, make_name(name, 5)}, nullptr));

    // Refill: ids start again from 1 and no new memory is committed.
    u32 wrong = 0;
    for (u32 i = 0; i < 50000; ++i) wrong += strtab_intern(&table, Str{name, make_name(name, i)}).value != i + 1;
    CHECK_EQ(wrong, 0);
    CHECK_EQ(table.bytes.committed + table.entries_arena.committed + table.index_arena.committed, committed);
    strtab_destroy(&table);
}

TEST(strtab_small_reservations_fail_loudly) {
    StringTable table = {};
    StringTableDesc desc = {};
    desc.bytes_reserve_size = kilobytes(64);
    desc.commit_chunk = kilobytes(64);
    REQUIRE(strtab_init(&table, desc));
    char name[64];
    u32 interned = 0;
    // Fill the byte arena; the string that does not fit must be a fatal error.
    bool hit_limit = false;
    for (u32 i = 0; i < 100000 && !hit_limit; ++i) {
        u32 len = make_name(name, i);
        if (table.bytes.pos + len + 1 > table.bytes.reserved) {
            CHECK_FATAL(strtab_intern(&table, Str{name, len}));
            hit_limit = true;
        } else {
            strtab_intern(&table, Str{name, len});
            ++interned;
        }
    }
    CHECK(hit_limit);
    // Everything interned before the limit is intact.
    u32 wrong = 0;
    for (u32 i = 0; i < interned; ++i) {
        u32 len = make_name(name, i);
        wrong += !str_eq(strtab_get(&table, StrId{i + 1}), Str{name, len});
    }
    CHECK_EQ(wrong, 0);
    strtab_destroy(&table);
}
