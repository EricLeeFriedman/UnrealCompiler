add_subdirectory(base)
add_subdirectory(lex)
add_subdirectory(pp)
add_subdirectory(parse)
add_subdirectory(sema)

# Static check: nothing under src/ may name the heap or a heap-backed std type.
if(Python3_FOUND)
    add_test(NAME lint.no_heap
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_no_heap.py"
                "${PROJECT_SOURCE_DIR}/src")
    add_test(NAME lint.no_heap.self_test
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_no_heap.py" --self-test)

    # Static check: types are plain data (no constructors, destructors, default member
    # initializers, virtuals, placement new) and locals of them are initialised. Tests included.
    add_test(NAME lint.plain_data
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_plain_data.py"
                "${PROJECT_SOURCE_DIR}/src" "${PROJECT_SOURCE_DIR}/tests")
    add_test(NAME lint.plain_data.self_test
        COMMAND "${Python3_EXECUTABLE}" "${PROJECT_SOURCE_DIR}/tools/lint/check_plain_data.py" --self-test)
endif()
