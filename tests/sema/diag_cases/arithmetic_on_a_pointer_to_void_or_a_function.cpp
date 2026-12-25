typedef int (*Function)();
void add(void* p) { p + 1; } // error
void subtract(void* p) { p - p; } // error
void step(void* p) { ++p; } // error
void step_after(const void* p) { p--; } // error
void add_assign(void* p) { p += 1; } // error
void index(void* p) { p[1]; } // error
void add_function(Function f) { f + 1; } // error
void subtract_functions(Function f) { f - f; } // error
void step_function(Function f) { f++; } // error
void index_function(Function f) { f[1]; } // error
bool fine(void* p, void* q, Function f, void** all) {
    all++;
    return p == q && p < q && f != nullptr && all[1] == *(all + 1);
}
