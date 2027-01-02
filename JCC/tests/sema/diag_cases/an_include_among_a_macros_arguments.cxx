// A ')' left out of a macro's use makes the lines after it its arguments: an #include among them is an error, and reads nothing.
#define TAKE(x) x
int before = TAKE(1
#include "an_include_among_a_macros_arguments.h"  // error
);
int after = before;
