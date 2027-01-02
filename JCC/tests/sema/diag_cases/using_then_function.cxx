namespace M {
void Baz(int);
int I;
}
using M::Baz;
using M::I;
void Baz(long);
void Baz(int); // error
extern int I; // error

template<class T>
struct Base {
    void f();
    void f(int);
};
struct Two : Base<int>, Base<char> {
    using Base<int>::f;
    using Base<char>::f;
};
struct Twice : Base<int> {
    using Base<int>::f;
    using Base<int>::f; // error
};

class Made {
public:
    ~Made();
};
struct Friends {
    friend Made::~Made();
};
void local() {
    void seen();
    struct L {
        friend void seen();
    };
}
void own() {
    struct A {
        void m() {}
        friend void m();
    };
}
extern "C" {
namespace M {
void c_function(int);
}
}
using M::c_function;
extern "C" {
void c_function(int);
}
