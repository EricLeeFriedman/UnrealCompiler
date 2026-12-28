// Atomic operations on plain integers and pointers.
//
// Shared counters and flags are declared as ordinary fields (`u64 compiles;`) and every access
// to them goes through these functions. That keeps the struct plain data: it can be zero-filled,
// memcpy'd and static_assert'ed trivial. std::atomic<T> members cannot, because std::atomic has
// a constructor and no copy, which is what forced placement new on anything that held one.
//
// All operations are sequentially consistent. A field touched by these functions must only be
// touched by these functions while more than one thread can see it.
#pragma once

#include <atomic>
#include <type_traits>

#include "base/core.h"

namespace uc {

template <class T>
inline T atomic_load(const T* p) {
    return std::atomic_ref<T>(*const_cast<T*>(p)).load();
}

template <class T>
inline void atomic_store(T* p, std::type_identity_t<T> value) {
    std::atomic_ref<T>(*p).store(value);
}

// Returns the previous value.
template <class T>
inline T atomic_exchange(T* p, std::type_identity_t<T> value) {
    return std::atomic_ref<T>(*p).exchange(value);
}

// Add and subtract return the previous value.
template <class T>
inline T atomic_add(T* p, std::type_identity_t<T> value) {
    return std::atomic_ref<T>(*p).fetch_add(value);
}

template <class T>
inline T atomic_sub(T* p, std::type_identity_t<T> value) {
    return std::atomic_ref<T>(*p).fetch_sub(value);
}

// Blocks while *p equals `old`. It can return early, so callers loop on the condition.
template <class T>
inline void atomic_wait(const T* p, std::type_identity_t<T> old) {
    std::atomic_ref<T>(*const_cast<T*>(p)).wait(old);
}

// Wakes every thread blocked in atomic_wait on p.
template <class T>
inline void atomic_notify_all(T* p) {
    std::atomic_ref<T>(*p).notify_all();
}

// Raises *p to `value` if it is lower.
template <class T>
inline void atomic_max(T* p, std::type_identity_t<T> value) {
    std::atomic_ref<T> ref(*p);
    T seen = ref.load();
    while (value > seen && !ref.compare_exchange_weak(seen, value)) {}
}

}  // namespace uc
