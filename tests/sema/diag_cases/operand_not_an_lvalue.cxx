// "=", the other assignments, "++" and "--" need an lvalue that is not const and is no array; "&" needs an lvalue.
struct A {
  int v; int arr[3]; mutable int free; static int shared; int& r; const int* pointee;
  void change() const {
    v = 1;  // error
    this->v++;  // error
    arr[0] = 1;  // error
    pointee = 0;  // error
    free = 1;
    shared = 1;
    r = 1;
  }
};
struct WithProperty { int get(); void put(int); __declspec(property(get = get, put = put)) int prop; int bits : 3; };
enum E { e1 };
E& operator|=(E& a, E b);
enum class Scoped { s1 };
int number();
int& reference();
int* pointer();
A object();
const A& constant();
E enumeration();
WithProperty with_property();
int global;
void values() {
  1 = 2;  // error
  number() = 2;  // error
  number() += 2;  // error
  ++number();  // error
  global++ = 2;  // error
  (int)global = 2;  // error
  static_cast<int&&>(global) = 2;  // error
  e1 = e1;  // error
  Scoped::s1 = Scoped::s1;  // error
  enumeration() = e1;  // error
  nullptr = 0;  // error
  object().v = 2;  // error
  object().arr[0] = 2;  // error
  (global ? global : 1) = 2;  // error
  &1;  // error
  &number();  // error
  &(global + 1);  // error
  with_property().bits = 1;  // error
}
void changed() {
  reference() = 2;
  *pointer() = 2;
  ++reference();
  (global = 1) = 2;
  ++global = 2;
  (global, global) += 2;
  (global ? global : global) += 2;
  (int&)global = 2;
  const_cast<int&>(constant().v) = 1;
  object().r = 2;
  object().shared = 2;
  constant().free = 2;
  E e = e1;
  e = e1;
  e |= e1;
  int A::*member = &A::v;
  member = nullptr;
  (&object().r)[0] = 1;
  &reference();
  &"text";
  &changed;
  &A::change;
  with_property().prop = 1;
}
void arrays(int parameter[2]) {
  int a[2], b[2];
  a = b;  // error
  a++;  // error
  parameter = a;
  parameter++;
  &a;
  *a = 1;
}
void constants(const A& a, const int* const p, int* const q) {
  a.v = 1;  // error
  constant().arr[1] = 1;  // error
  p = 0;  // error
  *p = 0;  // error
  ++q;  // error
  *q = 0;
  int A::*member = &A::v;
  a.*member = 1;  // error
}
void captured(int x, int y) {
  auto copy = [x] { x = 1; };  // error
  auto mutable_copy = [x]() mutable { x = 1; };
  auto by_reference = [&x] { x = 1; };
  auto any_copy = [=] { y = 1; };  // error
  auto global_too = [=] { global = 1; };
  auto in_two = [x] { auto inner = [&] { x = 1; }; };  // error
}
template <class T> void in_template(T t) { t.get() = 1; }
