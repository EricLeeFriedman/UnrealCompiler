# The frontend's precompiled headers, end to end (tests/sema/pch.h): sema_dump precompiles
# prefix.h, then compiles main.cpp from it, and the module must be the one it makes without it.
# With --pch-obj, the prefix's exported function is defined in the precompiled prefix's own
# module and only declared in main.cpp's.
#
#   cmake -DSEMA_DUMP=<sema_dump> -DSOURCE=<this folder> -DWORK=<scratch folder> -P pch_test.cmake
file(REMOVE_RECURSE "${WORK}")
file(MAKE_DIRECTORY "${WORK}")
file(WRITE "${WORK}/t.job" "cwd ${SOURCE}\nmain main.cpp\npredefines ${SOURCE}/predefines.h\npack 8\nFI ${SOURCE}/prefix.h\n")
foreach(name plain pch obj)
    file(WRITE "${WORK}/${name}.txt" "${WORK}/t.job\t${WORK}/${name}\n")
endforeach()

function(run)
    execute_process(COMMAND "${SEMA_DUMP}" ${ARGN} RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error)
    if(NOT result STREQUAL "0" OR output MATCHES "not for this job")
        message(FATAL_ERROR "sema_dump ${ARGN} failed (${result}):\n${output}${error}")
    endif()
endfunction()

run(--jobs "${WORK}/plain.txt" --ir)
# (Where a sanitizer keeps its own memory at the image's addresses there is no image.)
execute_process(COMMAND "${SEMA_DUMP}" --jobs "${WORK}/plain.txt" --ir --pch-obj --pch-out "${WORK}/t.pch"
                RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error)
if(error MATCHES "cannot place the arenas")
    message("SKIPPED: ${error}")
    return()
endif()
if(NOT result STREQUAL "0")
    message(FATAL_ERROR "sema_dump --pch-out failed (${result}):\n${output}${error}")
endif()
run(--jobs "${WORK}/pch.txt" --ir --pch "${WORK}/t.pch")
run(--jobs "${WORK}/obj.txt" --ir --pch-obj --pch "${WORK}/t.pch")

file(READ "${WORK}/plain.ll" plain)
file(READ "${WORK}/pch.ll" pch)
if(NOT plain STREQUAL pch)
    message(FATAL_ERROR "the module made from the precompiled prefix differs: compare ${WORK}/plain.ll and ${WORK}/pch.ll")
endif()

# Exported::get, defined once: in the prefix's module, not in main.cpp's.
set(get "@\"\\?get@Exported@@QEBAHXZ\"")
file(READ "${WORK}/t.pch.ll" object)
file(READ "${WORK}/obj.ll" module)
if(NOT object MATCHES "define weak_odr dso_local dllexport [^\n]*${get}")
    message(FATAL_ERROR "${WORK}/t.pch.ll does not define Exported::get")
endif()
if(module MATCHES "define [^\n]*${get}" OR NOT module MATCHES "declare [^\n]*${get}")
    message(FATAL_ERROR "${WORK}/obj.ll should declare Exported::get, not define it")
endif()
if(NOT module MATCHES "define [^\n]*use@@")
    message(FATAL_ERROR "${WORK}/obj.ll does not define use()")
endif()
# Exported, described for the debugger once: in the prefix's module; declared in main.cpp's.
# Forward, which only main.cpp defines, is described in main.cpp's.
if(NOT object MATCHES "DICompositeType[^\n]*name: \"Exported\"[^\n]*elements:")
    message(FATAL_ERROR "${WORK}/t.pch.ll does not describe Exported")
endif()
if(NOT module MATCHES "DICompositeType[^\n]*name: \"Exported\"[^\n]*DIFlagFwdDecl, identifier: \"\\.\\?AUExported@@\"")
    message(FATAL_ERROR "${WORK}/obj.ll should only declare Exported")
endif()
if(NOT module MATCHES "DICompositeType[^\n]*name: \"Forward\"[^\n]*elements:")
    message(FATAL_ERROR "${WORK}/obj.ll does not describe Forward")
endif()
message(STATUS "precompiled prefix: same module; Exported::get and Exported's description in the prefix's object")
