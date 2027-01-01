// A delete of a class whose usual "operator delete" is deleted beside a placement one; "?:" of a class that converts to the
// number by two conversion functions; requires clauses where none may be; the virtual functions of an object that a default
// argument makes.
struct Placed {
    void operator delete(void*) = delete;
    void operator delete(void*, void*) {}
};
void drop(Placed* p) { delete p; }  // error

struct Usual {
    void operator delete(void*, void*) = delete;
    void operator delete(void*) {}
};
void drop(Usual* p) { delete p; }

struct Two {
    operator long long() const;
    operator double() const;
};
struct Exact {
    operator int() const;
    operator double() const;
};
int taken = true ? Two{} : 1;  // error
int matched = true ? Exact{} : 1;
double same = true ? Two{} : 1.0;

template <class T> struct Templated {
    virtual void bad() requires true {}  // error
    void fine() requires true {}
};
template <class T> void constrained(T) requires true {}

struct No {};
template <class T> struct Table {
    virtual void f() { T::nothing(); }  // error
};
void takes(Table<No> a = Table<No>());
