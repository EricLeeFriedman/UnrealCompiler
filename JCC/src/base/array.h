// Array<T>: a growable array whose storage lives in an arena. Elements are addressed by
// 32-bit index.
//
// Growth has two modes, chosen automatically on each grow:
//   - In place. If the array's storage is the last thing in its arena, it just pushes more
//     bytes. Nothing moves and no memory is wasted. A table that gets big (tokens, AST
//     nodes, IR) should therefore own a dedicated arena: its element pointers then stay
//     valid for the life of the array.
//   - By copy. Otherwise it pushes a block twice the size and copies. The old block stays
//     allocated until the arena is reset, which is fine for small lists in a TU or scratch
//     arena. Pointers to elements are invalidated; indices are not.
//
// T must be trivially copyable. Array itself is plain data: all-zero is an unbound array,
// init binds it to an arena, copying it copies the handle, not the elements, and only one copy
// may be grown.
#pragma once

#include "base/arena.h"

namespace uc {

template <class T>
struct Array {
    static_assert(std::is_trivially_copyable_v<T> && std::is_trivially_destructible_v<T>);

    T* data;
    u32 count;
    u32 capacity;
    Arena* arena;

    // Binds the array to `arena` and optionally allocates room for `initial_capacity`.
    void init(Arena* backing, u32 initial_capacity = 0) {
        data = nullptr;
        count = 0;
        capacity = 0;
        arena = backing;
        if (initial_capacity != 0) reserve(initial_capacity);
    }

    // The same with `n` elements in it, all zero.
    void init_zero(Arena* backing, u32 n) {
        data = push_array_zero<T>(backing, n);
        count = n;
        capacity = n;
        arena = backing;
    }

    T& operator[](u32 i) const {
        UC_ASSERT(i < count);
        return data[i];
    }

    // Appends a copy of `value`; returns its index. `value` may refer to an element of this
    // array: growth never overwrites the old storage, so the reference stays readable.
    u32 push(const T& value) {
        assert_storage_held();
        if (count == capacity) [[unlikely]] grow_to_fit(1);
        data[count] = value;
        return count++;
    }

    // Appends `n` uninitialised elements; returns a pointer to the first.
    T* push_n(u32 n) {
        assert_storage_held();
        if (n > capacity - count) [[unlikely]] grow_to_fit(n);
        T* first = data + count;
        count += n;
        return first;
    }

    // Appends `n` copies from `src`, which must not point into this array.
    void append(const T* src, u32 n) {
        T* dst = push_n(n);
        if (n != 0) std::memcpy(static_cast<void*>(dst), src, u64{n} * sizeof(T));
    }

    T pop() {
        UC_CHECK(count != 0);
        return data[--count];
    }

    T& last() const {
        UC_ASSERT(count != 0);
        return data[count - 1];
    }

    // Drops elements from the end. Capacity (and arena memory) is kept.
    void truncate(u32 new_count) {
        UC_CHECK(new_count <= count);
        count = new_count;
    }
    void clear() { count = 0; }

    // Ensures capacity for at least `min_capacity` elements in total.
    void reserve(u32 min_capacity) {
        if (min_capacity > capacity) grow_to_fit(min_capacity - count);
    }

    Slice<T> slice() const { return Slice<T>{data, count}; }
    T* begin() const { return data; }
    T* end() const { return data + count; }

    // True if the next grow can extend the storage in place.
    bool is_last_in_arena() const {
        return data != nullptr &&
               reinterpret_cast<const u8*>(data) + u64{capacity} * sizeof(T) == arena->base + arena->pos;
    }

   private:
    // Debug builds stop where the array is added to after its storage went back to the arena: it grew
    // between a temp_begin and temp_end that are inside its own life.
    void assert_storage_held() const {
        UC_ASSERT(capacity == 0 || arena == nullptr || reinterpret_cast<const u8*>(data + capacity) <= arena->base + arena->pos);
    }

    void grow_to_fit(u32 extra) {
        UC_CHECK(arena != nullptr);
        u64 needed = u64{count} + extra;
        if (needed > 0xFFFFFFFFull) [[unlikely]] UC_FATAL("Array: more than 2^32-1 elements");

        if (is_last_in_arena()) {
            // No copy happens, so there is no need to double. Grow by a quarter (at least
            // about a page) to keep slow-path calls rare without over-committing.
            u64 step = max_of<u64>(capacity / 4, max_of<u64>(4096 / sizeof(T), 8));
            u64 new_capacity = min_of<u64>(max_of<u64>(needed, capacity + step), 0xFFFFFFFFull);
            if (arena_try_push(arena, (new_capacity - capacity) * sizeof(T), 1) == nullptr) {
                // The generous step does not fit; take exactly what is needed (fatal if even
                // that does not fit), so the whole reservation is usable.
                new_capacity = needed;
                arena_push(arena, (new_capacity - capacity) * sizeof(T), 1);
            }
            capacity = static_cast<u32>(new_capacity);
            return;
        }

        u64 new_capacity = min_of<u64>(max_of<u64>(needed, max_of<u64>(u64{capacity} * 2, 8)), 0xFFFFFFFFull);
        T* new_data = push_array<T>(arena, new_capacity);
        if (count != 0) std::memcpy(static_cast<void*>(new_data), data, u64{count} * sizeof(T));
        data = new_data;
        capacity = static_cast<u32>(new_capacity);
    }
};

UC_ASSERT_PLAIN_DATA(Array<u32>);

}  // namespace uc
