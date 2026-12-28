// "*[]{...}": a lambda that captures nothing converts to a pointer to its function, and the
// indirection of that is the function.
template <class F> void call(F f) { f(); }

void use() {
    call(*[]() { return 1; });
    (*[]() { return 2; })();
    auto& r = *[]() { return 3; };
    r();
}
