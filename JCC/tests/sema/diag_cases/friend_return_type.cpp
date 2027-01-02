// A friend declaration names the namespace's function, which cannot return another type.
int foo();
int bar(int);
struct X {
    friend char foo(); // error
    friend char bar(long);
    friend int bar(int);
};
typedef int I;
I same(const I);
struct Y { friend int same(int); };
namespace N { int baz(); }
struct Z { friend char baz(); };
int loc();
void f() { struct L { friend int loc(); }; }
