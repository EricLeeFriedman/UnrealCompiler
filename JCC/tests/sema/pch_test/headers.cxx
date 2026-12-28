// Compiled with --check-sources (pch_test.py): only what is written here is warned of, not what headers.h has.
#include "headers.h"
#include "included.cpp"
int source_parameter(int unused) { return 0; }
#include "asserts.h"
Small<int> small;
Small<double> not_small;
Pointer<Leaf> to_leaf; Pointer<Unknown> to_unknown; Pointer<Other> to_other;
