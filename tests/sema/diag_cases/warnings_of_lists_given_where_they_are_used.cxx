// flags: -Wmissing-field-initializers -Wmissing-braces -Wshadow-field-in-constructor-modified
struct S{int a,b;}; struct T{int c[2]; int d;}; void u(S); struct V{ void Add(const S&); template<class... A> void Emplace(A&&...); };
void a1(){ u({1}); } // error
void a2(V& v){ v.Add({1}); } // error
void a3(V& v){ v.Add(S{1}); v.Emplace(S{1}); } // error
S a4(){ return S{1}; } // error
void a5(S& s){ s = {1}; } // error
void a6(){ S s; s = {0}; } // error
void a7(V& v, int k){ u({k}); u(S{k,k}); u({}); u(S{}); } // error
S g1 = {1}; static S g2{1}; S g3[] = {{1},{2,3}}; namespace N { S g4 = S{1}; const T g5 = {{1,2}}; int g6[2][2] = {1,2,3,4}; int g7[2][2] = {0}; } // error
struct P{int x; P(int x){ x=1; x=2; }};
void a9(){ S s = {
  1
}; } // error
