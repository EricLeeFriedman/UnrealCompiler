// A value made in a lambda's captures chooses its constructor as anywhere else.
struct T { T(int, int); };
int h(int a) { auto f = [b = T{a}] { return 1; }; return f(); } // error
int h2(int a) { auto f = [b = T(a)] { return 1; }; return f(); } // error
int h3(int a) { auto f = [b = T{a, a}, c = a, d{a}] { return c + d; }; return f(); }
