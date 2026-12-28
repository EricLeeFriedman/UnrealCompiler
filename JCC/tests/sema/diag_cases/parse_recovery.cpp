// A parse error does not hide the ones after it: a missing ';' is taken as there, and a statement that
// does not parse is skipped to its ';'. A missing ';' is reported on the line of the token before it.
int x // error
int y;

void f() {
  int a = ; // error
  for (int i = 0; i < 3 i++) {} // error
  int b = 1;
  g(1, ); // error
  a = b;
}
