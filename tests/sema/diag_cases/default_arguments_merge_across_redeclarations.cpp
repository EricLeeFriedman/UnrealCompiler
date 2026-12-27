void f() {
  void g4(int a, int b = 7);
  void g4(int a = 5, int b);
  g4();
}

// The parameters of a function that is returned a pointer or a reference to are not the function's own.
int (*h1(int a = 1))(int);
int (&h2(int (*p)(int) = 0))(int, int b);
struct H { int (*h3(int a = 1, int b = 2))(int); };
int (*h4(int a = 1, int b))(int);  // error
