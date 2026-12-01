# uc_base: arenas, arena-backed containers and the heap guard API. No dependencies.
add_library(uc_base STATIC
    arena.cpp
    arena.h
    array.h
    atomic.h
    core.cpp
    core.h
    hash.h
    hash_index.cpp
    hash_index.h
    hash_map.h
    heap_guard.cpp
    heap_guard.h
    os.cpp
    os.h
    string_table.cpp
    string_table.h
    thread_arenas.cpp
    thread_arenas.h
)
target_link_libraries(uc_base PUBLIC uc_build_flags)

# uc_heap_guard: the operator new / malloc hooks. An object library so the replacements are
# always part of the executable that links it. Link it into every executable.
add_library(uc_heap_guard OBJECT heap_hooks.cpp)
target_link_libraries(uc_heap_guard PUBLIC uc_base)
