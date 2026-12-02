# uc_pp: the preprocessor (directives, includes, macro expansion). Depends on uc_lex.
add_library(uc_pp STATIC
    file_tree.cpp
    file_tree.h
    os_files.cpp
    os_files.h
    pp.cpp
    pp.h
    pp_expr.cpp
    pp_features.cpp
    pp_features.inc
    pp_internal.h
    pp_prepare.cpp
)
target_link_libraries(uc_pp PUBLIC uc_lex)
