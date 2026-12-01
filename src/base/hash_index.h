// HashIndex: a hash set of 32-bit ids, for interning.
//
// The index does not store keys. It stores (hash tag, id) pairs and asks the caller whether
// a candidate id matches, so the key data can live in whatever table the ids point into:
//
//   u64 h = hash_bytes(...);
//   u32 id = index.find(h, [&](u32 candidate) { return table[candidate] equals the key; });
//   if (id == HashIndex::kNone) { id = table.push(key); index.add(h, id); }
//
// Open addressing with linear probing, at most 3/4 full. Growing pushes a new slot block on
// the arena and leaves the old one behind until the arena is reset; the dead space is always
// smaller than the live table.
#pragma once

#include "base/arena.h"

namespace uc {

struct HashIndex {
    static constexpr u32 kNone = 0xFFFFFFFFu;

    struct Slot {
        u32 tag;  // high 32 bits of the hash
        u32 id;   // kNone when empty
    };

    Slot* slots;
    u32 capacity;  // power of two, or 0 before the first add
    u32 count;
    Arena* arena;

    // `expected_count` pre-sizes the table so that many ids fit without growing.
    void init(Arena* backing, u32 expected_count = 0);

    // Returns the first id whose hash matches and for which `matches(id)` is true, else kNone.
    template <class Matches>
    u32 find(u64 hash, Matches&& matches) const {
        if (capacity == 0) return kNone;
        u32 tag = static_cast<u32>(hash >> 32);
        u32 mask = capacity - 1;
        for (u32 i = tag & mask;; i = (i + 1) & mask) {
            const Slot& slot = slots[i];
            if (slot.id == kNone) return kNone;
            if (slot.tag == tag && matches(slot.id)) return slot.id;
        }
    }

    // Adds `id` under `hash`. Does not check for duplicates: call find first. id != kNone.
    void add(u64 hash, u32 id);

    // Empties the index, keeping its capacity.
    void clear();

   private:
    void rebuild(u32 new_capacity);
};
UC_ASSERT_PLAIN_DATA(HashIndex);

}  // namespace uc
