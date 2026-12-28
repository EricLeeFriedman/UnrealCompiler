// Two parameters of one name, and a handler's parameter named like a parameter of a function-try-block, are errors.
void valid(int a, int b) { int c = a + b; (void)c; }
void unnamed(int, int) {}
void shadowed(int a) { { int a = 1; (void)a; } }
void handler(int a) try { (void)a; } catch (int b) { (void)b; }
void declared_twice(int a);
void declared_twice(int a) { (void)a; }
template <typename T, typename U> void templated(T a, U b) { (void)a; (void)b; }

void same_name(int x, int x) {} // error
void try_block(int i) try {} catch (int i) {} // error
void try_block_all(int i) try {} catch (...) { int i = 0; (void)i; } // error
