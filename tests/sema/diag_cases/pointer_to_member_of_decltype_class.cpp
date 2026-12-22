struct S { int a; };
S s;
int decltype(s)::*q = &S::a;
int use() { return s.*q; }
