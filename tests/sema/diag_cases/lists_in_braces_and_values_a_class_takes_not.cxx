// Lists in braces given to the constructors of a class, and values returned as one, that it cannot be made from.
namespace n1 {
    struct Y{Y();Y(int);int a;}; struct Z{Z();Z(const Y&);Z(double);}; struct Cn{operator int()const;operator double()const;}; struct V:Y{V();};
    struct Ag{int a;int b;}; char gc; Y gy; const Y gcy; const int gci=2; long gl;
    struct X25{X25(Y&& p0);X25(short p0);int m;};void f25(X25);
    struct X3{X3(Y&& p0);};
    struct X21{X21(int* p0,Y&& p1);X21(int& p0);};
    struct X1{X1(int& p0);X1(Z p0);};
    struct X12{X12(const Y& p0,float p1);X12(Y&& p0);X12(Ag p0);int m;};
    struct X10{X10(bool p0);};
    struct X10b{X10b(bool p0);explicit X10b(Ag);};
    struct X19{X19(const Y& p0,const Y& p1,bool p2);template <class T>X19(T);int m;};
    struct X4{X4(int&& p0,double p1=0);X4(float);};
    void a() {
        f25({gy});  // error
        X25 a1({gy});  // error
        X25 a2{{gy}};  // error
        X3 a3({gy});  // error
        X21 x[2]={"abc","abc"};  // error
        X1 x1[2]={"abc","abc"};  // error
        X21 xx[1]={"abc"};  // error
        X21 x2={"abc"};  // error
        X12 b1{Y(),gc};  // error
        X12 b2={Y(),gc};  // error
        X12 b3{gy,gc};  // error
        X12 b4{gy,gl};  // error
        X10 c1{"abc"};  // error
        (void)new X10{"abc"};  // error
        (void)new X10b{"abc"};  // error
        X19 d1={gy,0L,gci};  // error
        X19 d2={gy,1,gci};  // error
        X19 d3{gy,1,gci};  // error
    }
    X4 r1(Y*p) { return {Cn(),p}; }  // error
    X4 r2(bool p) {
        return {Cn(),p}; }  // error
    X4 r3(bool p) {
        return {p}; }
    struct D:X1{D():
        X1({gy}){}};  // error
    void g(){struct D:X1{D():
            X1({gy}){}};  // error
        X1 q({gy});  // error
    }
}
namespace n2 {
    struct Y{Y();Y(int);int a;}; Y gy;const Y gcy;
    struct X3{X3(Y&& p0);};
    struct N3{N3(Y&& p0);N3(const N3&)=delete;};
    struct X5{X5(Y& p0);};
    void f(Y&&); void g(X3); void h(Y&); void k(X5);
    void a(){
        f({gy});  // error
        N3 a3({gy});  // error
        X3 a3b({gy});  // error
        X3 a4{gy};  // error
        X3 a5(gy);  // error
        g({gy});  // error
        g(gy);  // error
        f({gcy});  // error
        f({Y()});
        h({gy});
        h({gcy});  // error
        h({Y()});  // error
        k({gy});
        k({gcy});  // error
        k({Y()});  // error
        X5 a7({gcy});  // error
        Y&& y={gy};  // error
        X3 x({Y()});
    }
}
namespace n3 {
    struct S{S(const char*);}; struct C{char a[4];}; struct C2{char a[4];int b;}; struct P{const char*a;int b;}; struct I{I(int);}; struct W{const wchar_t* w;};
    struct D{D(S);}; struct E1{operator S()const;}; struct Q{S s;};struct Cp{Cp(const Cp&);Cp(const char*);};
    void a(){
        S a1[]={"a","b"};
        S a2[2]={("a"),"b"};
        C a3[]={"abc","ab"};
        C2 a4[]={"abc",1,"ab",2};
        P a5[]={"abc",1,"ab",2};
        P a6[]={("abc"),1};
        I a7[]={"a"};  // error
        I a8[]={("a")};  // error
        I a9[]={(1),"a"};  // error
        W a10[]={L"a"};
        W a11[]={"a"};  // error
        D a12[]={"a"};  // error
        S a13[]={E1()};
        Q a14[]={"a",{"b"}};
        C a15[1]={"abcdef"};  // error
        Cp a16[]={"abc"};
        S a17[1][2]={"a","b"};
        S a18[1]={"a","b"};  // error
        S a19[2][1]={{"a"},{("b")}};
        I a20[1][2]={{1,"b"}};  // error
    }
    struct M { S s[2]={"a","b"}; I i[2]={"a",2};  // error
        I j[1]={"a"}; };  // error
    S g[2]={"a","b"};
    I h[2]={"a",1};  // error
}
namespace n4 {
    struct Y{Y();Y(int);int a;}; struct V:Y{V();}; V gv; int gi; Y gy;
    struct X27{X27(int&& p0);int m;}; struct X13{X13(Y&& p0);}; struct XR{XR(int&);}; struct Xe{explicit Xe(int);}; struct XP{XP(int*);XP(X27);};
    struct Bo{operator bool()const;}; Bo gb; struct X2{X2(double);};
    X27 a1(){
        return gi; }  // error
    X27 x=gi;  // error
    void a2(X27);void a4(XR);
    void a3(int k){
        X27 x=gi;  // error
        a2(gi);  // error
        auto l=[]()->X27{return gi;};  // error
        auto l1=[]()->X13{return gv;};  // error
        auto l2=[]()->X13{return gy;};  // error
        auto l3=[]()->XR{return 1;};  // error
        auto l4=[]()->Xe{return 1;};  // error
        auto l5=[]()->XP{return gi;};  // error
        auto l6=[]()->XP{return 1.5;};  // error
        auto l7=[](int z)->X27{return z;};
        auto l8=[](int z)->XP{return z;};  // error
        auto l9=[]()->int*{return 1;};  // error
        X2 q{gb};  // error
        a4(1);  // error
    }
    X13 a5(){
        return gv; }  // error
    XP a6(){
        return 1.5; }  // error
    X27 a7(int z){
        return z; }
    X13 b1(Y&& y){ return y; }
    X13 b2(Y& y){ return y; }  // error
    X13 b3(){ Y y; return (y); }
    X13 b4(){ static Y y; return y; }  // error
    X13 b5(){ auto y = Y(); return y; }
    X13 b6(){ extern Y ye; return ye; }  // error
    X13 b7(){ thread_local Y y; return y; }  // error
    X13 b8(){ volatile Y y; return y; }  // error
    X13 b9(){ const Y y; return y; }  // error
    X13 c1(){ Y y[2]; return y[0]; }  // error
    X13 c2(V v){ return v; }
    template <class T> X13 c3(T v){ return v; } template X13 c3(Y);
    struct H{ Y m; X13 c4(){ return m; } X13 c5() { return static_cast<Y&&>(m); } };  // error
}
