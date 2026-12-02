# Unit tests for the lexer, on the same heap-sealing runner as the base tests.
add_executable(uc_lex_tests
    ../base/test.h
    ../base/test_main.cpp
    test_lexer.cpp
)
target_include_directories(uc_lex_tests PRIVATE ../base)
target_link_libraries(uc_lex_tests PRIVATE uc_lex uc_heap_guard Threads::Threads)
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(uc_lex_tests PRIVATE -Wno-clobbered)
endif()
add_test(NAME lex.unit COMMAND uc_lex_tests)
set_tests_properties(lex.unit PROPERTIES TIMEOUT 120)

# Writes our tokens as text for tools/lex/compare_with_clang.py, and times the lexer. A test
# tool that reads files through stdio, so it does not link the heap guard.
add_executable(lex_dump lex_dump.cpp)
target_link_libraries(lex_dump PRIVATE uc_lex)
