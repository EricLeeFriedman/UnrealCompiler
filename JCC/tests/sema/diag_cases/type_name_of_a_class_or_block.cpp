// A type of the global namespace whose name only a class or a function declares.
struct S { struct u {}; };
u x;                                                      // error
void f() { struct v {}; }
v y;                                                      // error
S::u z;
struct T { struct w* p; };
w* q;
struct R { using r = int; void m(); };
void R::m() { r n; }
