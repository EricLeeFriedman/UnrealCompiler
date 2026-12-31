// A macro whose invocation ends inside the argument of another that is being expanded.
#define R(...) __VA_ARGS__
#define BODY \
    R(BODY)
R(BODY)  // error, where the macro is used, as clang says
