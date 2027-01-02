// flags: -Wno-everything
// "#pragma clang diagnostic ignored" of what is an error unless turned off, and a destructor called through parentheses.
struct E {};
struct A { ~A(); };
void more(int, ...);
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wregister"
void a(register int x);
#pragma clang diagnostic pop
void b(register int x);  // error
#pragma GCC diagnostic ignored "-Wdynamic-exception-spec"
void c() throw(E);
#pragma GCC diagnostic error "-Wdynamic-exception-spec"
void d() throw(E);  // error
void e(A a) { more(1, a); }  // error
#pragma clang diagnostic ignored "-Wnon-pod-varargs"
void f(A a) { more(1, a); }
struct S { static const float x = 1.0f; };  // error
#pragma clang diagnostic ignored "-Wstatic-float-init"
struct T { static const float x = 1.0f; };
void g(A* p) { (p->~A)(); ((p->~A))(); }
void h(A* p) { (p->~A); }  // error
