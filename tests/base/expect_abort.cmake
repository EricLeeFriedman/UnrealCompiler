# Runs PROGRAM with ARG and passes only if it dies (non-zero or signal) and its stderr matches
# EXPECT. ctest's own WILL_FAIL does not treat an abort as an expected failure.
execute_process(
    COMMAND "${PROGRAM}" "${ARG}"
    RESULT_VARIABLE result
    OUTPUT_VARIABLE output
    ERROR_VARIABLE error
)
if(result STREQUAL "0")
    message(FATAL_ERROR "expected '${PROGRAM} ${ARG}' to die, but it exited with 0. stderr: ${error}")
endif()
if(NOT error MATCHES "${EXPECT}")
    message(FATAL_ERROR "'${PROGRAM} ${ARG}' died (${result}) without the expected message '${EXPECT}'. stderr: ${error}")
endif()
message(STATUS "died as expected (${result}): ${error}")
