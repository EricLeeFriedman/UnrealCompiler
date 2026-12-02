# uc_lex: the lexer (source text to tokens). Depends on uc_base only.
add_library(uc_lex STATIC
    lexer.cpp
    lexer.h
    token.h
)
target_link_libraries(uc_lex PUBLIC uc_base)
