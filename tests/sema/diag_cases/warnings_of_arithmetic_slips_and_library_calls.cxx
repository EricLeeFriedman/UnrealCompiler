// flags: -Wnull-dereference -Wunsequenced -Wxor-used-as-pow -Wcall-to-pure-virtual-from-ctor-dtor -Wshift-count-negative -Wmemset-transposed-args -Wabsolute-value
struct S{int a;virtual void f()=0; S(){f();} virtual ~S(){f();} void g(){f();}};  // error
struct B{virtual void v()=0; B(){this->v(); B::v(); }};  // error
typedef unsigned long long size_t; extern "C" void* memset(void*,int,size_t); extern "C" { int abs(int); long long llabs(long long); double fabs(double); float fabsf(float); }
void n(){ *(int*)nullptr=1; *(int*)0=2; int x=*(int*)0; int* p=nullptr; *p=1; *(volatile int*)0=1; } // error
void s(){ int i=0; i=i++; i++ + i++; i = i + i++; int a[3]; a[i]=i++; } // error
void x(){ int a=2^8; int b=10^6; const int x2=3; int c=2^x2; int d=0x2^8; int e=2 xor 8; int f=3^4; } // error
void sh(){ int a=1<<-1; int b=1>>-2; } // error
void m(char* p){ memset(p,sizeof(p),0); memset(p,32,0); memset(p,0,4); } // error
void sp(){ const char* s="ab"+'c'; const char* t="ab"+1; }
void av(unsigned u,long long ll,float f,double d){ abs(u); abs(ll); abs(f); abs(d); fabsf(d); abs(-1); } // error
struct T{virtual void f(); virtual void h()=0; int n=0; T(){ f(); } void g(){ h(); } ~T(){ T* other=this; other->h(); auto l=[this]{h();}; } };
struct U{virtual void v()=0; static void w(); U(){ w(); U::w(); }};
void fine(int* p, int i){ int& r=*(int*)0; int* q=&*(int*)0; unsigned long long z=sizeof(*(int*)0); } // error
void seq(int i,int j,int* p){ i = ++j; i = j++ + p[0]; i = (i++, 0); bool b = i++ && i; int a = i++ << i; j = i++ + j; *p++ = *p; p[i] = i; }
void pw(){ int a=0x2^8; int b=2^0x8; int c=3^8; int d=2 xor 8; int e=16^2; }
namespace N { int abs(int); } void av2(int i, long l, float f, double d, short s){ abs(i); abs(l); abs(s); fabs(f); fabs(d); fabsf(f); llabs(i); N::abs(3); }
void dead(int i){ if (0) *(int*)0=1; i = false ? i << -1 : 1; if (false) i = i++ + i; }
#define NONE 0
void meant(char* p){ memset(p,1,NONE); memset(p,1,(0)); memset(p,'\0',0); }
namespace N { double fabs(double); double fabs(unsigned); int labs(long); double own(unsigned u, double d){ return fabs(u) + labs(u) + labs(d); } }
void filled_with_false(char* p){ memset(p,false,0); } // error
