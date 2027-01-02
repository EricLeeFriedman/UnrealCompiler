// flags: --messages
#include "a_system_header_error_is_told_once_for_the_line_that_leads_to_it.h"
struct S {};  // error
// (The header's line 3 above and line 4 here are both wrong; the messages tell the first, with the notes that lead to this file.)  // error
void f() { outer(S{}); }  // asked
// says: there is no member named 'first'
// not said: there is no member named 'second'
