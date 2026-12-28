// A function whose body calls the next instance.
template <int I> void f() { f<I + 1>(); } // error
void g() { f<0>(); }
