# uc_parse: the parser (declarations and scopes; statements and expressions recognised).
# Depends on uc_pp.
add_library(uc_parse STATIC
    keywords.h
    parse.h
    parse_core.cpp
    parse_decl.cpp
    parse_print.cpp
    parse_expr.cpp
    parse_internal.h
    parse_stmt.cpp
    pch.cpp
    pch.h
)
target_link_libraries(uc_parse PUBLIC uc_pp)
