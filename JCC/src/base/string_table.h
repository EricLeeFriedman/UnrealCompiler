// StringTable: interns byte strings to dense 32-bit ids, so equality is an integer compare.
//
//   StringTable names = {};
//   strtab_init(&names);
//   StrId a = strtab_intern(&names, str_lit("TArray"));
//   StrId b = strtab_intern(&names, str_lit("TArray"));   // a == b
//   Str text = strtab_get(&names, a);                      // NUL-terminated copy owned by the table
//
// Guarantees:
//   - Ids are dense and handed out in first-seen order: 0 is always the empty string (which is
//     also the "none" Id), the first new string is 1, the next 2, and so on.
//   - The bytes returned by strtab_get never move and stay valid until strtab_reset/destroy.
//   - Strings may contain any bytes, including NUL.
//   - Not thread-safe for writes. Any number of threads may call strtab_get/strtab_find while
//     no thread is interning.
//
// The table owns three arenas (string bytes, entries, hash index) so that each grows in place.
// Limits: 4 GiB of string bytes and the reserve sizes below; hitting one is fatal.
#pragma once

#include "base/arena.h"
#include "base/array.h"
#include "base/hash_index.h"

namespace uc {

struct StrTag;
using StrId = Id<StrTag>;

struct StringTableDesc {
    // 0 picks the default for any field.
    u64 bytes_reserve_size;    // default 4 GiB, which is also the cap set by the 32-bit offsets
    u64 entries_reserve_size;  // default 1 GiB; 8 bytes per string
    u64 index_reserve_size;    // default 4 GiB; up to ~32 bytes per string while growing
    u64 commit_chunk;          // default: the Arena default
};
UC_ASSERT_PLAIN_DATA(StringTableDesc);

struct StringTable {
    struct Entry {
        u32 offset;  // into bytes
        u32 len;
    };

    Arena bytes;
    Arena entries_arena;
    Arena index_arena;
    Array<Entry> entries;
    HashIndex index;
};
UC_ASSERT_PLAIN_DATA(StringTable);

// Reserves the table's arenas and interns the empty string as id 0. Returns false if the OS
// refuses a reservation. The table must be all-zero. Call at startup.
bool strtab_init(StringTable* table, const StringTableDesc& desc = {});
void strtab_destroy(StringTable* table);

// Forgets every string except the empty one. Memory stays committed, so refilling the table
// makes no system calls.
void strtab_reset(StringTable* table);

// Returns the id for `s`, adding it if it is new. The table keeps its own copy of the bytes.
StrId strtab_intern(StringTable* table, Str s);

// Looks `s` up without adding it. Returns false if it has never been interned.
bool strtab_find(const StringTable* table, Str s, StrId* out_id);

// The same two operations for callers that already hold `hash` == hash_str(s), so a string
// probed in several tables (a snapshot's table, then the TU's own) is hashed once. Passing any
// other value is a contract violation: lookups stay correct but may miss strings interned
// under their real hash.
StrId strtab_intern_hashed(StringTable* table, Str s, u64 hash);
bool strtab_find_hashed(const StringTable* table, Str s, u64 hash, StrId* out_id);

// The bytes for `id`. Always NUL-terminated (the NUL is not counted in len).
Str strtab_get(const StringTable* table, StrId id);

// Number of distinct strings, including the empty string. Valid ids are [0, count).
inline u32 strtab_count(const StringTable* table) { return table->entries.count; }

}  // namespace uc
