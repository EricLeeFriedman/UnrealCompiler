# Analyses translation units and writes their record layouts as text for
# tools/sema/compare_layouts.py. A test tool that uses stdio, so it does not link the heap guard.
add_executable(ucc-frontend ucc_frontend.cpp)
target_include_directories(ucc-frontend PRIVATE ../pp)
target_link_libraries(ucc-frontend PRIVATE uc_sema uc_ir)
# Loaded at its preferred address, so that a precompiled prefix's pointers into the program (its
# string literals) are right in the process that reads it back (src/parse/pch.h).
# (And with a stack as large as clang's own: generating a deeply nested expression recurses.)
if(MSVC)
    target_link_options(ucc-frontend PRIVATE /DYNAMICBASE:NO /STACK:33554432)
else()
    target_link_options(ucc-frontend PRIVATE -no-pie)
endif()

# Precompiled headers, end to end.
add_test(NAME sema.pch
    COMMAND ${CMAKE_COMMAND} -DFRONTEND=$<TARGET_FILE:ucc-frontend> -DSOURCE=${CMAKE_CURRENT_SOURCE_DIR}/pch_test
            -DWORK=${CMAKE_CURRENT_BINARY_DIR}/pch_test_$<CONFIG> -P ${CMAKE_CURRENT_SOURCE_DIR}/pch_test/pch_test.cmake)
set_tests_properties(sema.pch PROPERTIES TIMEOUT 120 SKIP_REGULAR_EXPRESSION "SKIPPED:")

# Unit tests for semantic analysis, on the same heap-sealing runner as the base tests.
add_executable(uc_sema_tests
    ../base/test.h
    ../base/test_main.cpp
    test_sema.cpp
)
target_include_directories(uc_sema_tests PRIVATE ../base)
# The IR cases are a file each (tests/ir/cases/<name>.case and <name>.ll); the test reads them by
# the names listed here, gathered again whenever a case is added or removed.
file(GLOB uc_ir_case_files CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/../ir/cases/*.case")
set(uc_ir_case_names "")
foreach(file IN LISTS uc_ir_case_files)
    get_filename_component(name "${file}" NAME_WE)
    string(APPEND uc_ir_case_names "    \"${name}\",\n")
endforeach()
file(CONFIGURE OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/ir_case_names.inc" CONTENT "${uc_ir_case_names}")
target_include_directories(uc_sema_tests PRIVATE ${CMAKE_CURRENT_BINARY_DIR})
target_compile_definitions(uc_sema_tests PRIVATE UC_IR_CASES_DIR="${CMAKE_CURRENT_SOURCE_DIR}/../ir/cases")
target_link_libraries(uc_sema_tests PRIVATE uc_sema uc_ir uc_heap_guard Threads::Threads)
if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(uc_sema_tests PRIVATE -Wno-clobbered)
endif()
# (The IR cases are generated here as ucc-frontend generates them, so with its stack: a lambda's
# function is generated inside the one it is written in, each nested lambda a frame deeper.)
if(MSVC)
    target_link_options(uc_sema_tests PRIVATE /STACK:33554432)
endif()
add_test(NAME sema.unit COMMAND uc_sema_tests)
set_tests_properties(sema.unit PROPERTIES TIMEOUT 120)
