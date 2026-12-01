add_executable(uc_base_tests
    test.h
    test_main.cpp
    test_arena.cpp
    test_array.cpp
    test_hash.cpp
    test_hash_map.cpp
    test_heap_guard.cpp
    test_os.cpp
    test_steady_state.cpp
    test_string_table.cpp
    test_thread_arenas.cpp
)
target_link_libraries(uc_base_tests PRIVATE uc_base uc_heap_guard Threads::Threads)
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    # CHECK_FATAL uses setjmp on purpose; gcc's clobber analysis is too coarse for it.
    target_compile_options(uc_base_tests PRIVATE -Wno-clobbered)
endif()
add_test(NAME base.unit COMMAND uc_base_tests)
set_tests_properties(base.unit PROPERTIES TIMEOUT 600)

# Death tests: the default handlers must stop the process with a clear message.
add_executable(uc_abort_test abort_main.cpp)
target_link_libraries(uc_abort_test PRIVATE uc_base uc_heap_guard)

function(uc_add_abort_test name arg expect)
    add_test(NAME ${name}
        COMMAND "${CMAKE_COMMAND}"
            "-DPROGRAM=$<TARGET_FILE:uc_abort_test>" "-DARG=${arg}" "-DEXPECT=${expect}"
            -P "${CMAKE_CURRENT_SOURCE_DIR}/expect_abort.cmake")
endfunction()
uc_add_abort_test(base.abort.sealed_heap heap "heap allocation of 48 bytes while the heap is sealed")
uc_add_abort_test(base.abort.arena_exhausted arena "arena exhausted.*death-test-arena")
uc_add_abort_test(base.abort.check_failed check "check failed: zero == 1")

# Link-level proof: no object in uc_base references the heap.
if(Python3_FOUND)
    add_test(NAME base.no_heap_symbols
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_no_heap_symbols.py"
                "$<TARGET_FILE:uc_base>" "--nm=${CMAKE_NM}")
    set_tests_properties(base.no_heap_symbols PROPERTIES SKIP_RETURN_CODE 77)
endif()
