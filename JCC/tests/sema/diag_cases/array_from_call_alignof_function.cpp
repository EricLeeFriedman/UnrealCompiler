int foo();
struct A { int x; };
int a[] = foo(); // error
int b[2] = foo(); // error
void f() { bool c[] = (int (A::*)())0; } // error
char d[] = "abc";
int e[] = { foo(), 2 };
void f2();
int i = __alignof(f2); // error
void g() { int j = alignof(f2); } // error
