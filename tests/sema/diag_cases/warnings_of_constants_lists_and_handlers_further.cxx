// flags: -Wconstant-conversion -Wliteral-conversion -Wmissing-field-initializers -Wmissing-braces -Wself-assign-overloaded -Wexceptions
struct B0 {}; struct S2 { int a; int b; }; struct S3 { int a; int b = 2; }; struct S4 { int a; S2 s; int c; }; struct S5 { int a[2]; int b; }; struct Cl { Cl& operator=(const Cl&); int v; }; enum En { e1 = 300 }; void thr();
void a1() { char c = e1; } // error
void a2() { bool b = 0.5; } // error
void a3() { bool b = 1.0; bool d = 0.0; }
void a4(bool b) { char c = b ? 300 : 1; } // error
void a5(bool b) { char c = b ? 1 : 2; }
void b1() { S2 s = {.a = 1}; } // error
void b2() { S2 s = {.a = 1, .b = 2}; S3 t = {.a = 1}; }
void b3() { S4 s = {1, {1, 2}}; } // error
void b4() { S4 s = {1, {1}, 2}; } // error
void b5() { S5 s = {{1, 2}}; } // error
void b6() { S4 s = {1, {1, 2}, 3}; S2 t[2] = {{1, 2}, {3, 4}}; }
void b7() { S2 t[2] = {{1}, {2, 3}}; } // error
void c1() { int m[2][2] = {0}; } // error
void d1(Cl& r) { r = r; } // error
void d2(Cl a) { a = (a); } // error
void d3(Cl& r, Cl q) { r = q; }
void e1x() { try { thr(); } catch (int) {} catch (int) {} } // error
void e2x() { try { thr(); } catch (B0&) {} catch (B0&) {} } // error
void e3x() { try { thr(); } catch (int) {} catch (char) {} catch (B0*) {} catch (B0&) {} catch (const char*) {} catch (char*) {} }
void arms_not_taken() { char a = true ? 1 : 300; char b = false ? 300 : 1; }
void const_after() { try { } catch (int) { } catch (const int&) { } }
