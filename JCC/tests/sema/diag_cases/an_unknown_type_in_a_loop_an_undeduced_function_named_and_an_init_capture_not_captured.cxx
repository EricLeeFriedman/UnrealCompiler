// Three everyday mistakes: a type name that is the variable's own, an "auto" function's name used before it says what it
// returns, and a capture with an initializer used by a lambda inside that does not capture it.
struct R { bool b; };
template<class F> void run(F f);
struct S { bool x; void m(int k); };

void loop(int n) {
    for (Index Index = 0; Index < n; ++Index) {}  // error
    for (int Count = 0; Count < n; ++Count) {}
}
struct Name {};
void same_name() {
    Name Name;
}
void named() {
    auto It();
    for (; It && true; ) {}  // error
}
void S::m(int k) {
    run([rc = this, n = k]() {
        run([] { return rc->x; });  // error
        run([] { return n; });  // error
        run([rc, n] { return rc->x && n; });
        run([&] { return rc->x && n; });
    });
}
