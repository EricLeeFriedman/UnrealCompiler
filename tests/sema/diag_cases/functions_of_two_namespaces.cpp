// A call of a function that two namespaces brought in by using-directives have, with and without arguments.
namespace A { int none(); int one(int); int apart(int); int same(); }
namespace B { int none(); int one(int); int apart(char*); }
namespace B { using A::same; }
extern "C" int c_function();
extern "C" int c_takes(int);
namespace A { extern "C" int c_function(); extern "C" int c_takes(int); }
namespace B { extern "C" int c_function(); extern "C" int c_takes(int); }
int calls() {
  using namespace A;
  using namespace B;
  int n = none();  // error
  n += one(1);  // error
  n += A::none() + B::none();
  n += apart(1);
  n += same();
  n += c_function();
  n += c_takes(1);
  return n;
}
