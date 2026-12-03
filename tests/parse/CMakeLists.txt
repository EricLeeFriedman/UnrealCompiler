# Parses translation units and writes their declarations as text for
# tools/parse/compare_with_clang.py, and times the parser. A test tool that uses stdio, so it
# does not link the heap guard.
add_executable(parse_dump parse_dump.cpp)
target_include_directories(parse_dump PRIVATE ../pp)
target_link_libraries(parse_dump PRIVATE uc_parse)

# Unit tests for the parser, on the same heap-sealing runner as the base tests.
add_executable(uc_parse_tests
    ../base/test.h
    ../base/test_main.cpp
    test_parse.cpp
)
target_include_directories(uc_parse_tests PRIVATE ../base)
target_link_libraries(uc_parse_tests PRIVATE uc_parse uc_heap_guard Threads::Threads)
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(uc_parse_tests PRIVATE -Wno-clobbered)
endif()
add_test(NAME parse.unit COMMAND uc_parse_tests)
set_tests_properties(parse.unit PROPERTIES TIMEOUT 120)
