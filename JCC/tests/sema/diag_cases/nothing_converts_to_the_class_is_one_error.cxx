// flags: --messages
// One mistake, one error. And of a long chain of templates, a note names the line the reader wrote.
struct P { P(char*); };
void f() { P p = 5; }  // error
template <class T> void a(T t) { t.none(); }  // error
template <class T> void b(T t) { a(t); }  // asked
template <class T> void c(T t) { b(t); }  // asked
template <class T> void d(T t) { c(t); }
void g() { d(1); }  // asked
