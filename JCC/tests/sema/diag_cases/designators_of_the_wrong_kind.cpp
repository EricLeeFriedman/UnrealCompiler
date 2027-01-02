// ".name" for an array, "[n]" for a class, and either for a number.
struct D { int x; int y; };
int a1[5] = { .foo = 7 };  // error
D d1 = { [0] = 1 };  // error
int s1 = { [0] = 1 };  // error
int s2 = { .a = 1 };  // error
D d3 = { .x = 1, .y = 2 };
int a3[3] = { [1] = 2 };
int a4[] = { [2] = 1, [0] = 3 };
void f() { int a5[2]{ .x = 1 }; (void)a5; }  // error
