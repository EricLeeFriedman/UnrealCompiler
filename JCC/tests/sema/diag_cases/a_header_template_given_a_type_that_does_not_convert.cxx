// flags: --ir --check-sources
// What a header template does with the caller's types is judged in a real compile too: a conversion that is not valid is not generated as if it were.
#include "a_header_template_given_a_type_that_does_not_convert.h"
void a() { returns_bool([] { return nullptr; }); }  // error
void b() { returns_pointer([] { return 5; }); }  // error
void c() { returns_number([] { return One::x; }); }  // error
void d() { assigns([] { return nullptr; }); }  // error
void e() { drops([] { return 1; }); }  // error
void valid() { widens([] { return 5; }); returns_bool([] { return 1; }); drops([] {}); }
bool deduced_return = Readable<int*>;
