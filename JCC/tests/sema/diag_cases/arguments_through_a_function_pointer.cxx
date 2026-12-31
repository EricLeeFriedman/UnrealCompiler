// The arguments of a call through a pointer or a reference to a function, in code as written and in
// a template's instance.
struct S {};
struct C { C(int); };
void take(S);
void number(int*);
void made(C);
void given(void (*f)(S), void (*g)(C), void (&h)(void*)) {
    int n = 0;
    g(1);
    h(&n);
    f(S{});
    f(1);  // error
}
template <class F>
void call(F f) {
    f(1);  // error
}
template <class F>
void call_right(F f) {
    f(1);
}
void use() {
    call(number);
    call_right(made);
}
