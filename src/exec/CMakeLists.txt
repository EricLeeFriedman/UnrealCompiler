# The build scheduler (ucc-build): runs the whole action list of an Unreal Build Tool build.

add_library(uc_exec_core STATIC
  cmdline.cpp
  cmdline.h
  graph.cpp
  graph.h
  history.cpp
  history.h
  json.cpp
  json.h
  report.cpp
  report.h
  run.cpp
  run.h
  sys.h
  sys_posix.cpp
  sys_win32.cpp
  text.h
  uba.cpp
  uba.h
)
target_link_libraries(uc_exec_core PUBLIC uc_server_core uc_base uc_build_flags)

add_executable(ucc-build main.cpp)
target_link_libraries(ucc-build PRIVATE uc_exec_core uc_heap_guard)
uc_version_resource(ucc-build ucc-build "UnrealCompiler build scheduler (ucc-build)")

# ---------------------------------------------------------------- tests

# Test sources live in tests/exec, outside src/, like the server's.
set(UC_EXEC_TESTS ${PROJECT_SOURCE_DIR}/tests/exec)

add_executable(uc_exec_test ${UC_EXEC_TESTS}/exec_test.cpp)
target_link_libraries(uc_exec_test PRIVATE uc_exec_core uc_heap_guard)
add_test(NAME exec.unit COMMAND uc_exec_test)
set_tests_properties(exec.unit PROPERTIES TIMEOUT 120)

# Runs ucc-build on action files whose tools are small Python scripts.
if(Python3_FOUND)
  add_test(NAME exec.end_to_end
    COMMAND ${Python3_EXECUTABLE} ${UC_EXEC_TESTS}/end_to_end_test.py --ucc-build $<TARGET_FILE:ucc-build>
      --ucc-server $<TARGET_FILE:ucc-server>)
  set_tests_properties(exec.end_to_end PROPERTIES TIMEOUT 120)
endif()
