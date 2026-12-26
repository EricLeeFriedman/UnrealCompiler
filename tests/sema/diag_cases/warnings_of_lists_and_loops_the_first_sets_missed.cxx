// flags: -Wreorder-init-list -Wfor-loop-analysis -Wmissing-field-initializers
struct S{int a,b;}; struct A{union{int x;int y;};int z;}; struct B{struct{int p;int q;};int r;};
void g(){ A a{.z=1,.x=2}; } // error
void g2(){ B b{.r=1,.p=2}; } // error
void g3(){ A d{.x=1,.z=2}; B b{.p=1,.q=2,.r=3}; }
void gf(int); void gr(int&); void gp_(int*);
void h(){ for(int i=0;i<3;){gf(i);} } // error
void h2(){ for(int i=0;i<3;){ auto l=[i]{return i;}; l(); } } // error
void h3(){ for(int i=0;i<3;){gr(i);} for(int i=0;i<3;){ auto l=[&i]{}; l(); } for(int i=0;i<3;){gp_(&i);} }
struct P{int a,b;};
P file_scope={1}; // error
P ret(){return {1};} // error
P ret_full(){return {1,2};}
P empty = {}; P full = {1,2};
