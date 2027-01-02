// flags: -Winvalid-pp-token -Wbackslash-newline-escape
// Two warnings of the preprocessor's that are on in clang: a quote its line does not close, in a directive, and white space
// after the backslash that splices two lines. Not in "#error"'s words, in a raw string or in what is skipped.
#define OPEN "foo  // error
#define CHARACTER 'x  // error
#ifdef NOT_DEFINED
don't
skipped words \ 
here
#error can't
#pragma mark Mike's
#pragma region don't
#pragma endregion
#endif
const char* raw = R"(a \ 
)";
int first = 1; // error: a comment that goes on \ 
int swallowed;
int two = 1 + /* // error */ \ 
    1;
/* Nor in a block comment: "\ 
   */ int three; /* x */ // error: but in this one \ 
int swallowed_too;
