// flags: -Wmissing-field-initializers -Wpointer-to-int-cast -Wxor-used-as-pow
struct B { unsigned char : 1, a1 : 1, a2 : 2, : 1, a3 : 3; };
void a(){ B b{1, 2, 3}; }
struct S { int x; int y; };
void c(){ S s{1, 2}; using R = S&; R r = R{s}; }
void d(int id){ unsigned long l = (unsigned long&)id; }
void e(){ int r = 2 ^ 65; }
