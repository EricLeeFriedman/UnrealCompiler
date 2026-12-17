// A union cannot have a virtual function; a class can.
struct Fine {
    virtual void f();  // plain-data-ok: the case is about virtual
};
union Plain {
    int a;
    void g();
    static void h();
};
union Bad {
    int a;
    virtual void f();   // plain-data-ok: the case is about virtual // error
};
union {
    int anonymous;
} instance = {};
