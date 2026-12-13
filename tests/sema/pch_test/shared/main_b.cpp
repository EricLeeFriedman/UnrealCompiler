// The second module's main file (pch_test.cmake): it uses the shared prefix, its own
// definitions and a header from its own include directory.
#include "module.h"
int use_b(const Exported& e, Box<short> b) { return e.get() + b.take() + MODULE_VALUE + module_value(); }
