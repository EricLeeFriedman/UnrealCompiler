void g(); int vararg(...); 
struct R1 { void i() &; void i() const; };  // error
void f4() { vararg(g()); }  // error
template<class Value> unsigned g1() { return sizeof...(Value); }  // error
static_assert(requires(const void) { 1; });  // error
void f2() { auto p = [p6({4, 5, 6})] {}; }  // error
struct Valid { void i() &; void i() &&; void j() const; void j(); };
template<class... A> unsigned n(A... a) { return sizeof...(A) + sizeof...(a); }
auto gl = [](auto... x) { return sizeof...(x); };
void v(auto... y) { static_assert(sizeof...(y) < 100); vararg((void*)0); }
