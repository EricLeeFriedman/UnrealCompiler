# The frontend's precompiled headers, end to end (tests/sema/pch.h): ucc-frontend precompiles
# prefix.h, then compiles main.cpp from it, and the module must be the one it makes without it.
# With --pch-obj, the prefix's exported function is defined in the precompiled prefix's own
# module and only declared in main.cpp's. A shared image (--prefix-includes 1: only the first
# forced include, as a UBT shared PCH) made by one module's job serves another module's, with
# its own definitions and include directories, and the same module as without it.
# With --pch-types (no image: the frontend route, when the PCH's object describes its types), the
# prefix's classes are only declared for the debugger, and everything else is as without it.
#
#   cmake -DFRONTEND=<ucc-frontend> -DSOURCE=<this folder> -DWORK=<scratch folder> -P pch_test.cmake
file(REMOVE_RECURSE "${WORK}")
file(MAKE_DIRECTORY "${WORK}")
file(WRITE "${WORK}/t.job" "cwd ${SOURCE}\nmain main.cpp\npredefines ${SOURCE}/predefines.h\npack 8\nFI ${SOURCE}/prefix.h\n")
file(WRITE "${WORK}/a.job" "cwd ${SOURCE}\nmain main.cpp\npredefines ${SOURCE}/predefines.h\npack 8\nFI ${SOURCE}/prefix.h\nFI shared/definitions_a.h\n")
file(WRITE "${WORK}/b.job" "cwd ${SOURCE}\nmain shared/main_b.cpp\npredefines ${SOURCE}/predefines.h\npack 8\nI shared/inc_b\nFI ${SOURCE}/prefix.h\nFI shared/definitions_b.h\n")
file(WRITE "${WORK}/c.job" "cwd ${SOURCE}\nmain shared/main_b.cpp\npredefines ${SOURCE}/predefines.h\npack 4\nI shared/inc_b\nFI ${SOURCE}/prefix.h\nFI shared/definitions_b.h\n")
file(WRITE "${WORK}/a.txt" "${WORK}/a.job\t${WORK}/a\n")
foreach(name b_plain b_pch)
    file(WRITE "${WORK}/${name}.txt" "${WORK}/b.job\t${WORK}/${name}\n")
endforeach()
file(WRITE "${WORK}/c.txt" "${WORK}/c.job\t${WORK}/c\n")
foreach(name plain pch obj types)
    file(WRITE "${WORK}/${name}.txt" "${WORK}/t.job\t${WORK}/${name}\n")
endforeach()

function(run)
    execute_process(COMMAND "${FRONTEND}" ${ARGN} RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error)
    if(NOT result STREQUAL "0" OR output MATCHES "not for this job")
        message(FATAL_ERROR "ucc-frontend ${ARGN} failed (${result}):\n${output}${error}")
    endif()
endfunction()

run(--jobs "${WORK}/plain.txt" --ir)

# --pch-types: Exported is declared, Box<int> (an instance) and Forward (the main file's) are
# described, and the code is the same: Exported::get is still defined here.
run(--jobs "${WORK}/types.txt" --ir --pch-types)
file(READ "${WORK}/plain.ll" plain)
file(READ "${WORK}/types.ll" types)
if(NOT types MATCHES "DICompositeType[^\n]*name: \"Exported\"[^\n]*DIFlagFwdDecl, identifier: \"\\.\\?AUExported@@\"")
    message(FATAL_ERROR "${WORK}/types.ll should only declare Exported")
endif()
if(NOT types MATCHES "DICompositeType[^\n]*name: \"Forward\"[^\n]*elements:" OR NOT types MATCHES "DICompositeType[^\n]*name: \"Box<int>\"[^\n]*elements:")
    message(FATAL_ERROR "${WORK}/types.ll does not describe Forward and Box<int>")
endif()
if(NOT plain MATCHES "DICompositeType[^\n]*name: \"Exported\"[^\n]*elements:")
    message(FATAL_ERROR "${WORK}/plain.ll does not describe Exported")
endif()
string(REGEX REPLACE "(, )?!dbg ![0-9]+" "" plain_code "${plain}")
string(REGEX REPLACE "\n![^\n]*" "" plain_code "${plain_code}")
string(REGEX REPLACE "(, )?!dbg ![0-9]+" "" types_code "${types}")
string(REGEX REPLACE "\n![^\n]*" "" types_code "${types_code}")
if(NOT plain_code STREQUAL types_code)
    message(FATAL_ERROR "--pch-types changed the code, not only the debug descriptions: compare ${WORK}/plain.ll and ${WORK}/types.ll")
endif()
# (Where a sanitizer keeps its own memory at the image's addresses there is no image.)
execute_process(COMMAND "${FRONTEND}" --jobs "${WORK}/plain.txt" --ir --pch-obj --pch-out "${WORK}/t.pch"
                RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error)
if(error MATCHES "cannot place the arenas")
    message("SKIPPED: ${error}")
    return()
endif()
if(NOT result STREQUAL "0")
    message(FATAL_ERROR "ucc-frontend --pch-out failed (${result}):\n${output}${error}")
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
# An unmade instance named by a class of the prefix is described there; the instances only such
# an instance names are declared, or Chain<Chain<...>> would go on without end.
if(NOT object MATCHES "DICompositeType[^\n]*name: \"Chain<int>\"[^\n]*elements:")
    message(FATAL_ERROR "${WORK}/t.pch.ll does not describe Chain<int>")
endif()
if(NOT object MATCHES "DICompositeType[^\n]*name: \"Chain<struct Chain<int> >\"[^\n]*DIFlagFwdDecl")
    message(FATAL_ERROR "${WORK}/t.pch.ll should only declare Chain<Chain<int>>")
endif()
# The shared image: made by a's job, read by b's; refused (and the headers read) for c's, whose
# packing differs.
run(--jobs "${WORK}/a.txt" --pch-out "${WORK}/shared.pch" --prefix-includes 1)
run(--jobs "${WORK}/b_plain.txt" --ir)
run(--jobs "${WORK}/b_pch.txt" --ir --pch "${WORK}/shared.pch")
file(READ "${WORK}/b_plain.ll" plain)
file(READ "${WORK}/b_pch.ll" pch)
if(NOT plain STREQUAL pch)
    message(FATAL_ERROR "the module made from the shared image differs: compare ${WORK}/b_plain.ll and ${WORK}/b_pch.ll")
endif()
if(NOT pch MATCHES "ret i32 7" OR NOT pch MATCHES "use_b")
    message(FATAL_ERROR "${WORK}/b_pch.ll does not have module_value() and use_b()")
endif()
execute_process(COMMAND "${FRONTEND}" --jobs "${WORK}/c.txt" --ir --pch "${WORK}/shared.pch" RESULT_VARIABLE result OUTPUT_VARIABLE output ERROR_VARIABLE error)
if(NOT result STREQUAL "0" OR NOT output MATCHES "not for this job")
    message(FATAL_ERROR "the shared image should be refused for c's job (${result}):\n${output}${error}")
endif()
message(STATUS "precompiled prefix: same module; Exported::get and Exported's description in the prefix's object")
