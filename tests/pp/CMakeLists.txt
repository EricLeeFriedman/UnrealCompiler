# Preprocesses translation units and writes their tokens as text for
# tools/pp/compare_with_clang.py, and times the preprocessor. A test tool that uses stdio, so it
# does not link the heap guard.
add_executable(ucc-preprocess ucc_preprocess.cpp)
target_link_libraries(ucc-preprocess PRIVATE uc_pp)

# Unit tests for the preprocessor, on the same heap-sealing runner as the base tests.
add_executable(uc_pp_tests
    ../base/test.h
    ../base/test_main.cpp
    test_pp.cpp
)
target_include_directories(uc_pp_tests PRIVATE ../base)
target_link_libraries(uc_pp_tests PRIVATE uc_pp uc_heap_guard Threads::Threads)
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(uc_pp_tests PRIVATE -Wno-clobbered)
endif()
add_test(NAME pp.unit COMMAND uc_pp_tests)
set_tests_properties(pp.unit PROPERTIES TIMEOUT 120)
