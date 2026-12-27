struct V { double X; int N; int* P; void (*F)(); enum E { A } K; };
struct S { int a; int b; S(); S(int); };
S::S() : a(0), a(1) {}  // error
S::S(int n) : a(n), b(n) {}
void Call(V v, V* p) {
    v.F();
    v.X();  // error
    p->N();  // error
    v.K();  // error
}
void List(int i) {
    auto a = {1, 2.0};  // error
    auto b{i, 'c'};  // error
}
void Assign(V v, S s) { v.operator=({}); s.operator=({}); s.S::operator=({}); }
