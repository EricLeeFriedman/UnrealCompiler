# uc_sema: semantic analysis (types, constant expressions, record layout). Depends on uc_parse.
add_library(uc_sema STATIC
    sema.h
    sema_c_init.cpp
    sema_const.cpp
    sema_print.cpp
    sema_internal.h
    sema_layout.cpp
    sema_mangle.cpp
    sema_resolve.cpp
    sema_template.cpp
    sema_expr.cpp
    sema_overload.cpp
    sema_traits.cpp
    sema_types.cpp
)
target_link_libraries(uc_sema PUBLIC uc_parse)
