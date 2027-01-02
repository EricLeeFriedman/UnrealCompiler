void g(int n) { goto a; int v[n]; a: ; } // error
void h(int n) { goto a; { int v[n]; v[0] = 0; } a: ; }
void i(int n) { int v[n]; a: v[0] = 0; goto a; }
void j(int n) { goto a; int v[4]; int x = 1; a: ; }
