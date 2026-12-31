// "this void" says nothing is taken: an explicit object parameter cannot be void.
struct S {
    void f(this void); // error
    void g(this S);
    void h(void);
};
