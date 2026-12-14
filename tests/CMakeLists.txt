add_subdirectory(base)
add_subdirectory(lex)
add_subdirectory(pp)
add_subdirectory(parse)
add_subdirectory(sema)

# The package a project puts in ThirdParty (tools/package): its layout against what UccBuildExecutor.cs checks.
if(Python3_FOUND)
    add_test(NAME package.layout
        COMMAND "${Python3_EXECUTABLE}" -m unittest discover -s "${PROJECT_SOURCE_DIR}/tools/package" -v)
    # The UBT edits for Compiler=Ucc and the UBT executor hook (tools/engine/install_ucc.py).
    add_test(NAME engine.install
        COMMAND "${Python3_EXECUTABLE}" -m unittest discover -s "${PROJECT_SOURCE_DIR}/tools/engine" -p "test_*.py" -v)
endif()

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
