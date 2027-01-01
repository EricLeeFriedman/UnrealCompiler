// A lambda's object is no pointer and has no "operator->".
int f() { auto m = [](){ return 1; }; return m->operator()(); } // error
int g() { auto m = [](auto x){ return x; }; return m->x; } // error
int h() { auto m = [](){ return 1; }; auto* p = &m; return p->operator()() + (+m)(); }
