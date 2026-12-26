// flags: -Wparentheses -Wreorder-init-list -Wpointer-bool-conversion -Wundefined-bool-conversion -Wfor-loop-analysis
struct R{int v;R operator<<(int)const;int operator==(int)const;bool operator&&(R)const;};
struct Out{Out&operator<<(int);bool operator==(int)const;int operator>>(int);};
struct S{int a,b,c;};struct D:S{};struct Un{int a;int b;};
int f();extern int w __attribute__((weak));int arr[3];extern int ea[];struct M{int m[2];int x;void g();static void sg();int&r;bool t(){if(this){}if(m){}if(&x){}if(&r){}return &x;}}; // error
void p1(int a,int b,int c){if(a||b&&c){}} // error
void p2(int a,int b,int c){if(a&&b||c){}} // error
void p3(int a,int b){if(a&&b||"x"){}if(a||b&&"x"){}if("x"&&a||b){}if((a&&b)||b){}} // error
void p4(int a,int b,int c){if(a||b&&"x"||c){}} // error
void p5(int x){int y=x&1==0;(void)y;} // error
void p6(int x){int y=x==0|x==1;(void)y;int z=(x&1)==0;(void)z;int u=x&(1==0);(void)u;int q=x&1|x==1;(void)q;} // error
void p7(int x){if((x==1)){}} // error
void p8(int x){while((x==1)){}} // error
void p9(const int x,int y){if((x==1)){}if((1==y)){}if(((y==1))){}if((y!=1)){}if((y=1)){}} // error
#define EQ(a) if((a==1)){}
void p10(int x){EQ(x);for(;(x==2);){}do{}while((x==3));int z=(x==1)?2:3;(void)z;} // error
void p11(Out o){if(o<<1==2){}} // error
void p12(Out o){if(o>>1<2){}if((o<<1)==2){}int n=1;if(n<<1==2){}} // error
void p13(){S s={.b=1,.a=2};(void)s;} // error
void p14(){S s={.a=1,.c=2};(void)s;S t={.c=1,.a=2,.b=3};(void)t;} // error
S p15(){return {.c=1,.b=2};} // error
void p16(S);void p17(){p16({.b=1,.a=2});p16(S{.b=1,.a=2});} // error
void p18(){if(f){}} // error
void p19(){if(&f){}if(f()){}if(arr){}} // error
void p20(){if((arr)){}if(ea){}if(&w){}if(&arr[0]){}} // error
void p21(int x,int&r,int*p){if(&x){}if(&r){}if(p){}if(&*p){}if(&p[0]){}} // error
void p22(){bool b=arr;bool c=!f;bool d=f&&true;(void)b;(void)c;(void)d;} // error
bool p23(int x){bool b;b=&x;return arr;} // error
void p24(M&m){if(m.m){}if(&m.x){}if(M::sg){}if(&m){}} // error
void p25(){for(int i=0;i<3;){}} // error
void p26(int n){for(int i=0;i<n;){f();}} // error
void p27(int n){for(int i=0;i<n;){i++;}for(int j=0;j<n;){j+=1;}for(int k=0;k<n;){int*q=&k;(void)q;}for(int l=0;l<n;){break;}for(int m=0;m<n;){return;}}
void rf(int&);void vf(int);
int g;void p29(){for(g=0;g<3;){}static int s;for(;s<3;){}volatile int v=0;for(;v<3;){}}
void p30(){for(int i=0,j=0;i<3;++j){}} // error
void p31(int n){for(int i=0;i<n;++i){i++;}for(int i=n;i>0;--i){--i;}for(int i=0;i<n;++i){if(n)continue;++i;}for(int i=0;i<n;++i){i--;}} // error
struct It{bool operator!=(It)const;It&operator++();};void p32(It a,It b){for(;a!=b;){}}
void p33(int*p,int*e){for(;p!=e;){*p=0;}} // error
void p34(){for(int i=0;i<3;){int j=i;(void)j;}for(int k=0;k<3;){int&r=k;(void)r;}for(int l=0;l<3;){auto z=[&]{l++;};z();}} // error
void p35(bool b){if(b){}for(int i=0;i<3&&b;){i=i+1;}}
void p37(int x){
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wparentheses"
if((x==1)){}if(x&1==0){}
#pragma clang diagnostic pop
if((x==1)){} // error
}
struct Mp { int k; int m() { return &Mp::k ? 1 : 2; } };
void lp_asm() { for (int i = 0; i < 3;) { __asm { inc i } } }
