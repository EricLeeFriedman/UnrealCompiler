// HashMap<K, V>: maps integer keys or Id<Tag> handles to small values. Never keyed by pointer.
//
// Open addressing with linear probing, keys and values in separate arrays (probing touches
// only keys), at most 3/4 full, backward-shift deletion (no tombstones).
//
//   - K is u32, u64 or Id<Tag>. The all-ones key (0xFFFFFFFF / ~0ull) marks an empty slot
//     and cannot be stored.
//   - V must be trivially copyable.
//   - Pointers returned by find/put are valid until the next put, find_or_add or remove.
//   - Growing pushes new key and value blocks on the arena and leaves the old ones behind
//     until the arena is reset; the dead space is always smaller than the live table. Pass
//     `expected_count` to init when the size is known.
#pragma once

#include "base/arena.h"
#include "base/hash.h"

namespace uc {

namespace detail {
template <class K> struct HashKey;  // only the specialisations below exist
template <> struct HashKey<u32> {
    static constexpr u64 bits(u32 k) { return k; }
    static constexpr u64 kEmpty = 0xFFFFFFFFull;
};
template <> struct HashKey<u64> {
    static constexpr u64 bits(u64 k) { return k; }
    static constexpr u64 kEmpty = ~0ull;
};
template <class Tag> struct HashKey<Id<Tag>> {
    static constexpr u64 bits(Id<Tag> k) { return k.value; }
    static constexpr u64 kEmpty = 0xFFFFFFFFull;
};
}  // namespace detail

template <class K, class V>
struct HashMap {
    static_assert(std::is_trivially_copyable_v<K>);
    static_assert(std::is_trivially_copyable_v<V> && std::is_trivially_destructible_v<V>);

    K* keys;
    V* values;
    u32 capacity;  // power of two, or 0 before the first insert
    u32 count;
    Arena* arena;

    void init(Arena* backing, u32 expected_count = 0) {
        keys = nullptr;
        values = nullptr;
        capacity = 0;
        count = 0;
        arena = backing;
        if (expected_count != 0) rebuild(capacity_for(expected_count));
    }

    // Returns the value stored for `key`, or null.
    V* find(K key) const {
        if (capacity == 0) return nullptr;
        u32 i = probe(key);
        return is_empty(i) ? nullptr : &values[i];
    }

    bool contains(K key) const { return find(key) != nullptr; }

    // Inserts or overwrites. `value` may refer to a value in this map: growth never overwrites
    // the old table, so the reference stays readable.
    V* put(K key, const V& value) {
        bool added;
        V* slot = find_or_add_slot(key, &added);
        *slot = value;
        return slot;
    }

    // Returns the existing value, or inserts `initial` and returns that. `*added` reports which.
    V* find_or_add(K key, const V& initial, bool* added = nullptr) {
        bool was_added;
        V* slot = find_or_add_slot(key, &was_added);
        if (was_added) *slot = initial;
        if (added) *added = was_added;
        return slot;
    }

    // Removes `key`. Returns false if it was not present.
    bool remove(K key) {
        if (capacity == 0) return false;
        u32 mask = capacity - 1;
        u32 hole = probe(key);
        if (is_empty(hole)) return false;
        // Shift later members of the probe run back so no lookup stops early at the hole.
        for (u32 j = (hole + 1) & mask; !is_empty(j); j = (j + 1) & mask) {
            u32 home = home_of(keys[j]);
            // Slot j may move to the hole only if its home is not in (hole, j] cyclically.
            if (((j - home) & mask) >= ((j - hole) & mask)) {
                keys[hole] = keys[j];
                values[hole] = values[j];
                hole = j;
            }
        }
        set_empty(hole);
        --count;
        return true;
    }

    // Empties the map, keeping its capacity.
    void clear() {
        if (capacity != 0) std::memset(static_cast<void*>(keys), 0xFF, u64{capacity} * sizeof(K));
        count = 0;
    }

    // Ensures `expected_count` entries fit without growing.
    void reserve(u32 expected_count) {
        u32 needed = capacity_for(expected_count);
        if (needed > capacity) rebuild(needed);
    }

    // Calls f(K key, V& value) for every entry, in unspecified order. Do not insert or remove
    // from inside `f`.
    template <class F>
    void for_each(F&& f) const {
        for (u32 i = 0; i < capacity; ++i) {
            if (!is_empty(i)) f(keys[i], values[i]);
        }
    }

   private:
    using Key = detail::HashKey<K>;
    static constexpr u32 kMinCapacity = 16;
    static constexpr u32 kMaxCapacity = 0x80000000u;

    bool is_empty(u32 i) const { return Key::bits(keys[i]) == Key::kEmpty; }
    void set_empty(u32 i) { std::memset(static_cast<void*>(&keys[i]), 0xFF, sizeof(K)); }
    u32 home_of(K key) const {
        return static_cast<u32>(hash_u64(Key::bits(key)) >> 32) & (capacity - 1);
    }

    // Index of the slot holding `key`, or of the empty slot where it would be inserted.
    u32 probe(K key) const {
        u64 bits = Key::bits(key);
        u32 mask = capacity - 1;
        u32 i = home_of(key);
        while (!is_empty(i) && Key::bits(keys[i]) != bits) i = (i + 1) & mask;
        return i;
    }

    static u32 capacity_for(u64 expected_count) {
        u64 needed = next_pow2(expected_count + expected_count / 3 + 1);
        if (needed < kMinCapacity) needed = kMinCapacity;
        if (needed > kMaxCapacity) UC_FATAL("HashMap: too many entries");
        return static_cast<u32>(needed);
    }

    V* find_or_add_slot(K key, bool* added) {
        if (Key::bits(key) == Key::kEmpty) [[unlikely]] UC_FATAL("HashMap: the all-ones key is reserved");
        if (capacity != 0) {
            u32 i = probe(key);
            if (!is_empty(i)) {
                *added = false;
                return &values[i];
            }
            if (u64{count} + 1 <= u64{capacity} / 4 * 3) {
                keys[i] = key;
                ++count;
                *added = true;
                return &values[i];
            }
        }
        if (capacity >= kMaxCapacity) UC_FATAL("HashMap: too many entries");
        rebuild(capacity == 0 ? kMinCapacity : capacity * 2);
        u32 i = probe(key);
        keys[i] = key;
        ++count;
        *added = true;
        return &values[i];
    }

    void rebuild(u32 new_capacity) {
        UC_CHECK(arena != nullptr);
        K* old_keys = keys;
        V* old_values = values;
        u32 old_capacity = capacity;

        keys = push_array<K>(arena, new_capacity);
        values = push_array<V>(arena, new_capacity);
        capacity = new_capacity;
        std::memset(static_cast<void*>(keys), 0xFF, u64{new_capacity} * sizeof(K));

        for (u32 i = 0; i < old_capacity; ++i) {
            if (Key::bits(old_keys[i]) != Key::kEmpty) {
                u32 slot = probe(old_keys[i]);
                keys[slot] = old_keys[i];
                values[slot] = old_values[i];
            }
        }
    }
};

UC_ASSERT_PLAIN_DATA(HashMap<u32, u32>);

}  // namespace uc
