// flags: -Warray-bounds
struct T{int n;int d[1];};struct U{int d[4];};struct V{int d[4];int n;};struct W{int n;int d[0];};
int g[2];constexpr int k=7;
void f(int i,T*t,U*u,V*v,W*w){
int a[3];
a[3]=1; // error
a[-1]=2; // error
int*p=&a[3];
int*q=&a[4]; // error
g[5]=1; // error
g[k]=1; // error
t->d[3]=1;
u->d[4]=1;
v->d[4]=1; // error
w->d[2]=1;
if(0)a[9]=1;
if(false){a[9]=1;}
int x=false?a[9]:0;
if(i<3)a[9]=1; // error
(void)sizeof(a[9]);
int m[2][3];m[2][0]=1;m[0][3]=1;m[1][2]=1; // error
char s[]="ab";s[3]=0; // error
"ab"[5]; // error
int*r=a+5;
*(a+7)=1;
U l;l.d[5]=1;
const int c[2]={1,2};int y=c[2]; // error
if constexpr(sizeof(int)==8){a[9]=1;}
true||a[9];
for(;0;){a[9]=1;}
switch(1){case 2:a[9]=1;}
return;a[9]=1;
}
void g2(){int a[3];auto l=[&]{a[8]=1;};} // error
int gb[3]; enum Ix { i3 = 3, i1 = 1 };
void ix1() { gb[i3] = 0; } // error
void ix2() { gb[i1] = 0; }
void ix3() { 3[gb] = 0; } // error
void ix4() { int x = *&gb[3]; (void)x; } // error
void ix5() { int* p = &3[gb]; (void)p; }
void ix6() { int* p = &*&gb[3]; (void)p; (void)*&gb[3]; }
