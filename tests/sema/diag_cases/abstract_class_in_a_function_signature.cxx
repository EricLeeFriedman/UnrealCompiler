// A function defined with a parameter or a result of an abstract class type, and a handler for one, are errors; references, pointers and declarations alone are not.
struct A { virtual void f() = 0; };
struct C : A { void f(); };
void declared(A);
void by_reference(A&, const A&, A*, A&&) {}
void concrete(C c) { (void)c; }
A& result_reference(A& a) { return a; }
A* result_pointer(A* a) { return a; }
template <class T> void templated(T) {}
void handler_valid() { try {} catch (const A&) {} catch (C) {} }

void parameter(A a) {} // error
void unnamed_parameter(A) {} // error
A result() { while (1) {} } // error
struct S { void member(A a) {} }; // error
void handler() { try {} catch (A) {} } // error
