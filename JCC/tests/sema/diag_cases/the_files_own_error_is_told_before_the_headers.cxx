// flags: --messages
// The file's own error is told first, then the one in the header's instance that the same line asks for, as clang tells them.
#include "the_files_own_error_is_told_before_the_headers.h"
struct Other { int x; };
void f() {
    Other* other = taken<NoGo>(nullptr);  // error
}
// first: the value cannot be converted
