// A call of a virtual member function declared "= delete" is an error too.
struct S {
    virtual void f() = delete;
    void g() { f(); }  // error
};
