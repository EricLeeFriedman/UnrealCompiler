# uc_ir: code generation, LLVM IR as text from what semantic analysis typed. Depends on uc_sema.
add_library(uc_ir STATIC
    ir.h
    ir_emit.cpp
)
target_link_libraries(uc_ir PUBLIC uc_sema)
