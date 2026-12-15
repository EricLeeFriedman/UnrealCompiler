# The compile server (ucc-server) and the driver shim UBT runs in place of clang-cl (ucc-shim).

# The clang-cl version the shim reports in its file version resource. UBT reads that resource to
# decide which Clang it has found, so it must match the real compiler the shim forwards to.
set(UCC_CLANG_VERSION "20.1.8" CACHE STRING "clang-cl version the driver shim stands in for")

add_library(uc_server_core STATIC
  args.cpp
  cc_args.cpp
  client.cpp
  config.cpp
  os_posix.cpp
  os_win32.cpp
  protocol.cpp
)
target_link_libraries(uc_server_core PUBLIC uc_base uc_build_flags)
if(NOT WIN32)
  target_link_libraries(uc_server_core PUBLIC Threads::Threads)
endif()

add_executable(ucc-server server_main.cpp)
target_link_libraries(ucc-server PRIVATE uc_server_core uc_heap_guard)

# The frontend route (cc_compile.h): our frontend, run inside the shim's second process.
add_library(uc_cc STATIC cc_compile.cpp cc_share.cpp)
target_link_libraries(uc_cc PUBLIC uc_server_core uc_sema uc_ir)

add_executable(ucc-shim shim_main.cpp)
target_link_libraries(ucc-shim PRIVATE uc_cc uc_heap_guard)
# (With a stack as large as ucc-frontend's: generating a deeply nested expression recurses.)
# Loaded at its preferred address, as ucc-frontend is, so that a precompiled header's image
# (src/parse/pch.h), whose pointers include some into the program, is right in every compile.
if(MSVC)
  target_link_options(ucc-shim PRIVATE /DYNAMICBASE:NO /STACK:33554432)
else()
  target_link_options(ucc-shim PRIVATE -no-pie)
endif()

# The name and version Windows shows for a program of ours (version.rc.in). `name` is the file
# the package installs it as.
function(uc_version_resource target name description)
  if(WIN32)
    enable_language(RC)
    string(REPLACE "." "," UCC_CLANG_VERSION_COMMAS "${UCC_CLANG_VERSION}")
    set(UC_RC_NAME "${name}")
    set(UC_RC_DESCRIPTION "${description}")
    configure_file(${PROJECT_SOURCE_DIR}/src/server/version.rc.in ${CMAKE_CURRENT_BINARY_DIR}/${target}_version.rc @ONLY)
    target_sources(${target} PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/${target}_version.rc)
  endif()
endfunction()

uc_version_resource(ucc-shim ucc "ucc.exe")
uc_version_resource(ucc-server ucc-server "ucc-server.exe")

# ---------------------------------------------------------------- tests

# Test sources live in tests/server, outside src/, where the no-heap lint does not apply to test tools.
set(UCC_TESTS ${PROJECT_SOURCE_DIR}/tests/server)

add_executable(ucc_protocol_test ${UCC_TESTS}/protocol_test.cpp)
target_link_libraries(ucc_protocol_test PRIVATE uc_server_core uc_heap_guard)
add_test(NAME ucc_protocol COMMAND ucc_protocol_test)

# Stands in for clang-cl in the end-to-end test: records how it was run and writes an "object".
# A test tool that uses the standard library, so it does not take the compiler's own build flags.
add_executable(ucc_fake_compiler ${UCC_TESTS}/fake_compiler.cpp)

if(Python3_FOUND)
  add_test(NAME ucc_end_to_end
    COMMAND ${Python3_EXECUTABLE} ${UCC_TESTS}/end_to_end_test.py
      --server $<TARGET_FILE:ucc-server>
      --shim $<TARGET_FILE:ucc-shim>
      --compiler $<TARGET_FILE:ucc_fake_compiler>)
  set_tests_properties(ucc_end_to_end PROPERTIES TIMEOUT 120)
endif()

# The identical-output and overhead checker, run here against the fake compiler, and the frontend
# route's check against full_build.py (frontend_check.py: needs a real clang-cl and clang, else skipped).
if(Python3_FOUND)
  add_test(NAME ucc_passthrough_check
    COMMAND ${Python3_EXECUTABLE} -m unittest discover -s ${CMAKE_SOURCE_DIR}/tools/ubt -v)
  set_tests_properties(ucc_passthrough_check PROPERTIES TIMEOUT 120 ENVIRONMENT
    "UCC_TEST_SERVER=$<TARGET_FILE:ucc-server>;UCC_TEST_SHIM=$<TARGET_FILE:ucc-shim>;UCC_TEST_COMPILER=$<TARGET_FILE:ucc_fake_compiler>;UCC_TEST_FRONTEND=$<TARGET_FILE:ucc-frontend>;UCC_TEST_BUILD=$<TARGET_FILE:ucc-build>")
endif()
