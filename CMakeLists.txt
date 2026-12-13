cmake_minimum_required(VERSION 3.24)

project(UnrealCompiler LANGUAGES CXX)

# ---- global settings ------------------------------------------------------------------------

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Static CRT everywhere: the driver shim is spawned once per compile and should load no CRT DLLs,
# and every target must agree on the runtime.
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

get_property(uc_multi_config GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
if(NOT uc_multi_config AND NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE RelWithDebInfo CACHE STRING "Build type" FORCE)
endif()

option(UC_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" ON)
set(UC_SANITIZE "" CACHE STRING "Sanitizer for clang/gcc builds: empty, 'address' (with UBSan) or 'thread'")
set_property(CACHE UC_SANITIZE PROPERTY STRINGS "" address thread)

# Link-time optimization of the Release config, for the shipping build that compile times are
# measured with (the "shipping" presets).
option(UC_LTO "Link-time optimization (/GL + /LTCG, -flto) of the Release config" OFF)
if(UC_LTO)
    include(CheckIPOSupported)
    check_ipo_supported(RESULT uc_ipo_ok OUTPUT uc_ipo_why LANGUAGES CXX)
    if(uc_ipo_ok)
        set(CMAKE_INTERPROCEDURAL_OPTIMIZATION_RELEASE ON)
    else()
        message(WARNING "UC_LTO: link-time optimization is not supported here: ${uc_ipo_why}")
    endif()
endif()

# Profile-guided optimization of the Release config, on top of UC_LTO (tools/bench/pgo.py runs the
# whole sequence): "generate" builds the instrumented compiler that writes a profile while it
# compiles the training files; "use" builds the shipping one from that profile.
# - clang and clang-cl: UC_PGO_PROFILE is the merged .profdata (llvm-profdata merge).
# - MSVC: the profile is the .pgd and .pgc files beside each executable, as /GENPROFILE writes
#   them; "use" relinks in the same build directory, so the compiled code matches the .pgd.
# - gcc: the .gcda files beside the objects; "use" rebuilds in the same build directory.
set(UC_PGO "" CACHE STRING "Profile-guided optimization of the Release config: empty, 'generate' or 'use'")
set_property(CACHE UC_PGO PROPERTY STRINGS "" generate use)
set(UC_PGO_PROFILE "" CACHE FILEPATH "clang/clang-cl: the merged .profdata UC_PGO=use reads (MSVC and gcc: not used)")
if(NOT UC_PGO STREQUAL "" AND NOT UC_PGO STREQUAL "generate" AND NOT UC_PGO STREQUAL "use")
    message(FATAL_ERROR "UC_PGO must be empty, 'generate' or 'use'")
endif()
if(NOT UC_PGO STREQUAL "" AND NOT UC_LTO)
    message(FATAL_ERROR "UC_PGO needs UC_LTO=ON (MSVC's profile-guided optimization is part of /LTCG)")
endif()
if(UC_PGO STREQUAL "use" AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang" AND NOT EXISTS "${UC_PGO_PROFILE}")
    message(FATAL_ERROR "UC_PGO=use: UC_PGO_PROFILE '${UC_PGO_PROFILE}' does not exist")
endif()

# ---- uc_build_flags: compile options every target in this repo links -----------------------

add_library(uc_build_flags INTERFACE)
target_include_directories(uc_build_flags INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/src")

if(CMAKE_CXX_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC")
    # cl.exe and clang-cl. CMake adds /EHsc (and /GR on old versions) by default; we build
    # without exceptions and RTTI.
    string(REGEX REPLACE "/EH[a-z]+-?" "" CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")
    string(REGEX REPLACE "/GR-?" "" CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")
    # /wd4577: 'noexcept' used with no exception handling mode. Expected: exceptions are off.
    target_compile_options(uc_build_flags INTERFACE /W4 /permissive- /utf-8 /GR- /EHs-c- /wd4577)
    target_compile_definitions(uc_build_flags INTERFACE
        _HAS_EXCEPTIONS=0 NOMINMAX WIN32_LEAN_AND_MEAN _CRT_SECURE_NO_WARNINGS)
    if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
        # clang-cl: see the note on the same flag below.
        target_compile_options(uc_build_flags INTERFACE -Wno-missing-field-initializers)
    endif()
    if(UC_WARNINGS_AS_ERRORS)
        target_compile_options(uc_build_flags INTERFACE /WX)
    endif()
else()
    # -Wno-missing-field-initializers: types are plain data whose zero value is the default, so
    # `{.reserve_size = n}` leaving the other fields zero is the intended way to fill one in.
    target_compile_options(uc_build_flags INTERFACE
        -Wall -Wextra -Wno-missing-field-initializers -fno-exceptions -fno-rtti)
    if(UC_WARNINGS_AS_ERRORS)
        target_compile_options(uc_build_flags INTERFACE -Werror)
    endif()
    if(UC_SANITIZE STREQUAL "address")
        target_compile_options(uc_build_flags INTERFACE
            -fsanitize=address,undefined -fno-sanitize-recover=all -fno-omit-frame-pointer)
        target_link_options(uc_build_flags INTERFACE -fsanitize=address,undefined)
    elseif(UC_SANITIZE STREQUAL "thread")
        target_compile_options(uc_build_flags INTERFACE -fsanitize=thread -fno-omit-frame-pointer)
        target_link_options(uc_build_flags INTERFACE -fsanitize=thread)
    elseif(NOT UC_SANITIZE STREQUAL "")
        message(FATAL_ERROR "UC_SANITIZE must be empty, 'address' or 'thread'")
    endif()
endif()

set(uc_release "$<CONFIG:Release>")
if(UC_PGO STREQUAL "generate" AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
    target_compile_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-instr-generate>")
    if(CMAKE_CXX_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC")
        # clang-cl compiles, link.exe or lld-link links: the profile runtime by name, from
        # clang's own library directory.
        execute_process(COMMAND "${CMAKE_CXX_COMPILER}" /clang:-print-resource-dir
                        OUTPUT_VARIABLE uc_clang_resource_dir OUTPUT_STRIP_TRAILING_WHITESPACE)
        target_link_directories(uc_build_flags INTERFACE "${uc_clang_resource_dir}/lib/windows")
        target_link_libraries(uc_build_flags INTERFACE "$<${uc_release}:clang_rt.profile-x86_64.lib>")
    else()
        target_link_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-instr-generate>")
    endif()
elseif(UC_PGO STREQUAL "use" AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
    # (Code the training never ran, and code changed since, is optimized as without a profile.)
    target_compile_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-instr-use=${UC_PGO_PROFILE}>"
        "$<${uc_release}:-Wno-profile-instr-unprofiled>" "$<${uc_release}:-Wno-profile-instr-out-of-date>"
        "$<${uc_release}:-Wno-profile-instr-missing>" "$<${uc_release}:-Wno-backend-plugin>")
elseif(UC_PGO STREQUAL "generate" AND MSVC)
    target_link_options(uc_build_flags INTERFACE "$<${uc_release}:/GENPROFILE>")
elseif(UC_PGO STREQUAL "use" AND MSVC)
    target_link_options(uc_build_flags INTERFACE "$<${uc_release}:/USEPROFILE>")
elseif(UC_PGO STREQUAL "generate" AND CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-generate>" "$<${uc_release}:-fprofile-update=atomic>")
    target_link_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-generate>")
elseif(UC_PGO STREQUAL "use" AND CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-use>" "$<${uc_release}:-fprofile-partial-training>"
        "$<${uc_release}:-Wno-missing-profile>" "$<${uc_release}:-Wno-coverage-mismatch>")
    target_link_options(uc_build_flags INTERFACE "$<${uc_release}:-fprofile-use>")
elseif(NOT UC_PGO STREQUAL "")
    message(FATAL_ERROR "UC_PGO: profile-guided optimization is set up for clang, clang-cl, MSVC and gcc only")
endif()

find_package(Threads REQUIRED)
find_package(Python3 COMPONENTS Interpreter)

# enable_testing() must come before any add_test in a subdirectory.
enable_testing()

# ---- components -----------------------------------------------------------------------------

add_subdirectory(src/base)

# Components owned by other work streams add themselves by dropping in a CMakeLists.txt.
foreach(component lex pp parse sema ir server exec driver)
    if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/src/${component}/CMakeLists.txt")
        add_subdirectory(src/${component})
    endif()
endforeach()

add_subdirectory(tests)
