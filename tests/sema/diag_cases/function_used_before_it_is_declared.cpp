// A name used before the declaration that gives it a meaning is not found: it must be declared first, except inside a member function, where all of the class is.
void early() { g(1); }  // error
int g(int);
int use_g() { return g(2); }

struct S {
  int member() { return later_member; }
  int later_member;
};
int S_later() { S s; return s.member(); }

void early_variable() { int x = global_late; (void)x; }  // error
int global_late = 3;
int after() { return global_late; }
