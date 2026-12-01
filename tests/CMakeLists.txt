add_subdirectory(base)

# Static check: nothing under src/ may name the heap or a heap-backed std type.
if(Python3_FOUND)
    add_test(NAME lint.no_heap
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_no_heap.py"
                "${PROJECT_SOURCE_DIR}/src")
    add_test(NAME lint.no_heap.self_test
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_no_heap.py" --self-test)
endif()
