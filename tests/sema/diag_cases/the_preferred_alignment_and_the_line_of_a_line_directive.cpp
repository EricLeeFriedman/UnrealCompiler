// "__alignof" of a pointer to a data member is a pointer's, "alignof" an int's; "__builtin_LINE()" is of the "#line" above it.
struct S;
static_assert(__alignof(int S::*) == 8);
static_assert(__alignof__(int S::*[2]) == 8);
static_assert(alignof(int S::*) == 4);
#line 300
constexpr int first = __builtin_LINE();
#line 900
static_assert(first == 300);
#line 11
static_assert(alignof(int S::*) == 8); // error
