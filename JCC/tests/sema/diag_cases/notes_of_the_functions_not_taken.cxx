// flags: --messages
// A call that no function of the name takes: each one that was looked at, with why not.
struct S {};
void f(int);  // considered
void f(int, int);  // considered
struct M { void g(S, int); };  // considered
void t() {
    f(S{});  // error
    M m;
    m.g(S{});  // error
}
