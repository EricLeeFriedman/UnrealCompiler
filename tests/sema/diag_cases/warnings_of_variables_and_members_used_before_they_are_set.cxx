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
