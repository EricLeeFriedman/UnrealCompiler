// flags: -Werror -Wunused-variable
void f1() { int a = 1; int a = 2; }  // error
void f2() { int b = 1; }  // error
