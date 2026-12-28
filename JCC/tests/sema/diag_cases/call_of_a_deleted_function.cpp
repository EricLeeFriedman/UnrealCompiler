// A call whose best function is deleted is an error; the other overloads are fine.
void f(int);
void f(double) = delete;
struct S {};
void by_class(S) = delete;
void by_class(int);
template <class T> void tpl(T) = delete;
void tpl(int);

void valid() {
    f(1);
    by_class(1);
    tpl(1);
    (void) &f;
}

void wrong() {
    f(1.5);          // error
    by_class(S());   // error
}

template <class T>
void in_template(T t) {
    f(1.5);  // a template pattern is not checked
    f(t);
}

void fp(void() noexcept);
void fp(void()) = delete;
void plain_fn();
void noexcept_fn() noexcept;
void function_pointers() {
    fp(noexcept_fn);  // the noexcept one is better
}
