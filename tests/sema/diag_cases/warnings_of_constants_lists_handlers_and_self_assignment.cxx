// flags: -Wconstant-conversion -Wliteral-conversion -Wconstant-logical-operand -Wmissing-field-initializers -Wmissing-braces -Wself-assign-overloaded -Wshadow -Wexceptions
struct S{int a,b;};struct D{int a;int b=2;};struct V{V();V&operator=(const V&);int x;};struct T{int a;int b;int c;};struct W{V v;int k;};struct B{};struct C:B{};struct E:C{};enum K{k0,k5=5};
void v(char);void u(unsigned char);void g(int);constexpr int big=300;constexpr double half=0.5;
void p1(){char a=300;signed char b=200;unsigned char c=256;short d=65536;} // error
void p2(){char a=127;signed char b=-128;unsigned char c=-1;unsigned char d=255;char e=0xFF;int f=0xFFFFFFFF;char h=char(300);unsigned i=-1;bool j=300;}
void p3(){char a;a=300;a=1;v(300);v(1);u(256);u(255);} // error
char p4(){return 300;} // error
char p5(){return 'a';}
void p6(){char a(300);char b=big;char c=sizeof(S)+300;char d='a'+200;short e=40000;int f=2147483648u;} // error
void p7(){int a=3.7;int b=3.0;int c=-3.5;char d=1e3;int e=half;float f=3.7;bool g=1.5;int h=1e30;unsigned i=-1.0;long long j=1e10;double k=3.7;} // error
void p8(int x){g(2.5);x=2.5;x=2.0;} // error
int p9(){return 2.5;} // error
void q1(int x,bool y){if(x&&5){}if(x||0){}if(x&&true){}if(y&&5){}if(5&&x){}if(x&&sizeof(S)){}if(x&&k5){}} // error
#define FIVE 5
#define ONE 1
void q2(int x){if(x&&FIVE){}if(x&&ONE){}if(x&&(1==1)){}} // error
void m1(){S a={1};S b={};S c{};S d={1,2};D e={1};T f={1,2};W w={};T h={0};S i={.a=1};} // error
S m2(){return {1};} // error
void n1(){int a[2][2]={1,2,3,4};int b[2][2]={0};int c[2][2]={{1,2},{3,4}};int d[2][2]={};int e[4]={1,2};char f[2][4]={"ab","cd"};} // error
void s1(){V a;a=a;S s{};s=s;V*p=&a;*p=*p;a.x=a.x;} // error
struct F{int x;F(int x){x=1;}};struct G{int x;G(int x){this->x=x;}};struct H{int x;H(int x){x++;}};struct I{int y;I(int x){x=1;}};struct J{int x;J(int&x){x=1;}};struct L{int x;void set(int x){x=1;}}; // error
void h1(){try{}catch(B&){}catch(C&){}} // error
void h2(){try{}catch(C&){}catch(B&){}}
void h3(){try{}catch(B){}catch(E){}catch(...){}} // error
void h4(){try{}catch(B*){}catch(C&){}}
void t1()noexcept{throw 1;} // error
void t2()noexcept{try{throw 1;}catch(...){}}
void t3(){throw 1;}
void t4()noexcept(false){throw 1;}
void t5()noexcept{if(0)throw 1;}
void t6(int x)noexcept{if(x)throw 1;} // error
void t7()noexcept{auto l=[]{throw 1;};}
struct Q1:private B{};struct Q2:B{};struct Q3:Q2,C{};void y1(){try{}catch(B&){}catch(Q1&){}catch(Q3&){}}
void y2(){try{}catch(B*const&){}catch(C*){}}
void y3()noexcept{try{t3();}catch(...){throw;}}
void y4()noexcept{try{t3();}catch(C&){throw 1;}}
void y5(){try{}catch(B*){}catch(C*){}} // error
