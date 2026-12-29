// A macro whose invocation ends inside the argument of another that is being expanded.
#define R(...) __VA_ARGS__
#define BODY \
    R(BODY)  // error
R(BODY)
