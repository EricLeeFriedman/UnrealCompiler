// The allocation hooks behind base/heap_guard.h. Built as the object library `uc_heap_guard`
// and linked straight into executables, because replacing operator new only works reliably
// when the replacement is part of the executable itself.
//
// This is the one file under src/ that is allowed to name malloc and operator new.
#include <cstdlib>
#include <new>

#include "base/heap_guard.h"

#if defined(_WIN32)
#  include <malloc.h>
#  if defined(_DEBUG)
#    include <crtdbg.h>
#  endif
#endif

// ThreadSanitizer's runtime defines operator new itself and does not allow a replacement, so
// under TSan we leave it alone and observe its allocations through the sanitizer malloc hook.
#if defined(__SANITIZE_THREAD__)
#  define UC_TSAN 1
#elif defined(__has_feature)
#  if __has_feature(thread_sanitizer)
#    define UC_TSAN 1
#  endif
#endif
#if !defined(UC_TSAN)
#  define UC_TSAN 0
#endif

// Sanitizer runtimes own malloc and report each allocation through a hook instead.
#define UC_SANITIZER_HOOKS (UC_ASAN || UC_TSAN)

namespace {

// Non-zero while operator new is calling malloc, so one allocation is not counted twice.
// Volatile because compilers treat malloc as a builtin that cannot observe user variables,
// and would otherwise drop the increment/decrement pair around the call.
constinit thread_local volatile unsigned t_inside_new = 0;

[[maybe_unused]] void note_malloc(std::size_t size) {
    if (t_inside_new == 0) uc::heap_guard_note_allocation(size);
}

#if !UC_TSAN

void* allocate(std::size_t size, std::size_t align, bool nothrow) {
    uc::heap_guard_note_allocation(size);
    if (size == 0) size = 1;
    t_inside_new = t_inside_new + 1;
    void* p;
#if defined(_WIN32)
    p = align > __STDCPP_DEFAULT_NEW_ALIGNMENT__ ? _aligned_malloc(size, align) : std::malloc(size);
#else
    if (align > __STDCPP_DEFAULT_NEW_ALIGNMENT__) {
        if (posix_memalign(&p, align, size) != 0) p = nullptr;
    } else {
        p = std::malloc(size);
    }
#endif
    t_inside_new = t_inside_new - 1;
    if (p == nullptr && !nothrow) UC_FATAL("operator new: out of memory");
    return p;
}

void release(void* p) { std::free(p); }

void release_aligned(void* p) {
#if defined(_WIN32)
    _aligned_free(p);
#else
    std::free(p);
#endif
}

#endif  // !UC_TSAN

}  // namespace

// ---- operator new / delete, every replaceable form --------------------------------------------

#if !UC_TSAN

void* operator new(std::size_t size) { return allocate(size, 0, false); }
void* operator new[](std::size_t size) { return allocate(size, 0, false); }
void* operator new(std::size_t size, const std::nothrow_t&) noexcept { return allocate(size, 0, true); }
void* operator new[](std::size_t size, const std::nothrow_t&) noexcept { return allocate(size, 0, true); }
void* operator new(std::size_t size, std::align_val_t align) {
    return allocate(size, static_cast<std::size_t>(align), false);
}
void* operator new[](std::size_t size, std::align_val_t align) {
    return allocate(size, static_cast<std::size_t>(align), false);
}
void* operator new(std::size_t size, std::align_val_t align, const std::nothrow_t&) noexcept {
    return allocate(size, static_cast<std::size_t>(align), true);
}
void* operator new[](std::size_t size, std::align_val_t align, const std::nothrow_t&) noexcept {
    return allocate(size, static_cast<std::size_t>(align), true);
}

void operator delete(void* p) noexcept { release(p); }
void operator delete[](void* p) noexcept { release(p); }
void operator delete(void* p, std::size_t) noexcept { release(p); }
void operator delete[](void* p, std::size_t) noexcept { release(p); }
void operator delete(void* p, const std::nothrow_t&) noexcept { release(p); }
void operator delete[](void* p, const std::nothrow_t&) noexcept { release(p); }

// An aligned delete is only ever paired with an aligned new, but the aligned new above uses
// the plain allocator for small alignments. Match that here.
static void release_for_alignment(void* p, std::align_val_t align) {
    if (static_cast<std::size_t>(align) > __STDCPP_DEFAULT_NEW_ALIGNMENT__) {
        release_aligned(p);
    } else {
        release(p);
    }
}
void operator delete(void* p, std::align_val_t align) noexcept { release_for_alignment(p, align); }
void operator delete[](void* p, std::align_val_t align) noexcept { release_for_alignment(p, align); }
void operator delete(void* p, std::size_t, std::align_val_t align) noexcept { release_for_alignment(p, align); }
void operator delete[](void* p, std::size_t, std::align_val_t align) noexcept { release_for_alignment(p, align); }
void operator delete(void* p, std::align_val_t align, const std::nothrow_t&) noexcept {
    release_for_alignment(p, align);
}
void operator delete[](void* p, std::align_val_t align, const std::nothrow_t&) noexcept {
    release_for_alignment(p, align);
}

#endif  // !UC_TSAN

// ---- malloc family ------------------------------------------------------------------------------

#if UC_SANITIZER_HOOKS

// The sanitizer runtime owns malloc; it calls this for every allocation it serves.
extern "C" void __sanitizer_malloc_hook(const volatile void*, std::size_t size) { note_malloc(size); }

#elif defined(__GLIBC__)

// glibc lets an executable define the malloc family; the real implementation stays reachable
// under the __libc_ names. Everything forwards, so the heap itself is unchanged.
extern "C" {
void* __libc_malloc(std::size_t) noexcept;
void* __libc_calloc(std::size_t, std::size_t) noexcept;
void* __libc_realloc(void*, std::size_t) noexcept;
void* __libc_memalign(std::size_t, std::size_t) noexcept;
void __libc_free(void*) noexcept;

void* malloc(std::size_t size) noexcept {
    note_malloc(size);
    return __libc_malloc(size);
}
void* calloc(std::size_t count, std::size_t size) noexcept {
    note_malloc(count * size);
    return __libc_calloc(count, size);
}
void* realloc(void* p, std::size_t size) noexcept {
    if (size != 0) note_malloc(size);
    return __libc_realloc(p, size);
}
void* memalign(std::size_t align, std::size_t size) noexcept {
    note_malloc(size);
    return __libc_memalign(align, size);
}
void* aligned_alloc(std::size_t align, std::size_t size) noexcept {
    note_malloc(size);
    return __libc_memalign(align, size);
}
int posix_memalign(void** out, std::size_t align, std::size_t size) noexcept {
    note_malloc(size);
    if (align < sizeof(void*) || (align & (align - 1)) != 0) return 22;  // EINVAL
    void* p = __libc_memalign(align, size);
    if (p == nullptr) return 12;  // ENOMEM
    *out = p;
    return 0;
}
void free(void* p) noexcept { __libc_free(p); }
}  // extern "C"

#elif defined(_WIN32) && defined(_DEBUG)

// The debug CRT calls this hook for every malloc/calloc/realloc/free.
static int __cdecl crt_alloc_hook(int alloc_type, void*, std::size_t size, int block_type, long,
                                  const unsigned char*, int) {
    if (block_type != _CRT_BLOCK && (alloc_type == _HOOK_ALLOC || alloc_type == _HOOK_REALLOC)) {
        note_malloc(size);
    }
    return 1;  // let the allocation proceed
}

// Installed by a dynamic initializer: this object library has to arm itself in every executable
// that links it, before main and without a call from it.
static int install_crt_hook() {
    _CrtSetAllocHook(crt_alloc_hook);
    return 1;
}
[[maybe_unused]] static const int g_crt_hook_installed = install_crt_hook();

#endif
