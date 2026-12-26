// flags: -Wuninitialized
struct S{S();S(const S&);S(int);int n;int f()const;static int s;operator int()const;}; int g(int);void h(int*);void hr(int&);void hc(const int&);
void a(){ int x=x; }
void b(){ int x=x+1; } // error
void c(){ S x=x; } // error
void d(){ S x(x); } // error
void i(){ int x=g(x); } // error
void j(){ int&r=r; } // error
void k(){ int x={x}; } // error
void l(){ int x=sizeof(x); S y(y.s); }
void m(){ int *p=(int*)&p; h(p); void*q=&q; }
int gx=gx+1; // error
void o(){ auto l=[](){ int z=z+1; }; } // error
struct A{int a;int b;A():a(b),b(1){}}; // error
struct B{int a;B():a(a){}}; // error
struct C{int&r;int x;C():r(r),x(x+1){}}; // error
struct D{S a;S b;D():a(b),b(){}}; // error
struct H{int a;int*p;int b;H():p(&a),a(1),b(sizeof(a)){}};
struct I{int a;int b;I():a(g(b)),b(0){}}; // error
struct J{int a;int b;J():a((hr(b),0)),b(0){}};
struct K{int a;int b;K():a((hc(b),0)),b(0){}};
struct L{int a;int b;L():b(this->a),a(1){}};
struct N{int a;int b;N(int v):a(v),b(a){}};
struct T{int a;int b;T():a(true?0:b),b(0){}}; // error
struct U{int a;int b;U():a(b=1),b(a){}};
struct V{int a;int b;V():a([this]{return b;}()),b(0){}};
struct U1 { int a, b; U1() : b(a) {} }; // error
struct U2 { int a = b; int b = 1; U2() {} }; // error
struct U3 { int a; int b = a; U3() {} }; // error
struct U4 { int a; int b = a; U4() : a(1) {} };
struct U5 { int a, b; U5() : b(a) { a = 1; } }; // error
struct U6 { int a = 1, b = a; U6() {} };
struct U7 { int a, b; U7() : U7(1) {} U7(int x) : a(x), b(a) {} };
struct U8 { int a, b; U8() { a = 1; b = a; } };
union U9 { int a; int b; U9() : b(1) {} };
struct U10 { int a = b; int b; U10() : a(1) {} };
struct U11 { U10 s; int* p; int k = 0; int m; U11() : m(k) { p = &m; } };
