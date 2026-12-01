#include "base/hash_index.h"

namespace uc {

namespace {
constexpr u32 kMinCapacity = 16;
constexpr u32 kMaxCapacity = 0x80000000u;

// Smallest power-of-two capacity that holds `count` ids at <= 3/4 load.
u32 capacity_for(u64 count) {
    u64 needed = next_pow2(count + count / 3 + 1);
    if (needed < kMinCapacity) needed = kMinCapacity;
    if (needed > kMaxCapacity) UC_FATAL("HashIndex: too many entries");
    return static_cast<u32>(needed);
}

void place(HashIndex::Slot* slots, u32 mask, u32 tag, u32 id) {
    u32 i = tag & mask;
    while (slots[i].id != HashIndex::kNone) i = (i + 1) & mask;
    slots[i].tag = tag;
    slots[i].id = id;
}
}  // namespace

void HashIndex::init(Arena* backing, u32 expected_count) {
    slots = nullptr;
    capacity = 0;
    count = 0;
    arena = backing;
    if (expected_count != 0) rebuild(capacity_for(expected_count));
}

void HashIndex::rebuild(u32 new_capacity) {
    UC_CHECK(arena != nullptr);
    Slot* new_slots = push_array<Slot>(arena, new_capacity);
    std::memset(new_slots, 0xFF, u64{new_capacity} * sizeof(Slot));
    u32 mask = new_capacity - 1;
    for (u32 i = 0; i < capacity; ++i) {
        if (slots[i].id != kNone) place(new_slots, mask, slots[i].tag, slots[i].id);
    }
    slots = new_slots;
    capacity = new_capacity;
}

void HashIndex::add(u64 hash, u32 id) {
    UC_CHECK(id != kNone);
    if (u64{count} + 1 > u64{capacity} / 4 * 3) [[unlikely]] {
        if (capacity >= kMaxCapacity) UC_FATAL("HashIndex: too many entries");
        rebuild(capacity == 0 ? kMinCapacity : capacity * 2);
    }
    place(slots, capacity - 1, static_cast<u32>(hash >> 32), id);
    ++count;
}

void HashIndex::clear() {
    if (capacity != 0) std::memset(slots, 0xFF, u64{capacity} * sizeof(Slot));
    count = 0;
}

}  // namespace uc
