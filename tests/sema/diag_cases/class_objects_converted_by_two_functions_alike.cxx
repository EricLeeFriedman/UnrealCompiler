// A class object converted by two of its conversion functions, or by one and a constructor of the class made, that are equally good.
namespace n0 { struct Y{}; struct A{operator int(); operator long();}; void f(){ A a; double d = a; } }  // error
namespace n1 { struct A{operator int(); operator long();}; void g(double); void f(){ A a; g(a); } }  // error
namespace n2 { struct B; struct A{operator B();}; struct B{B(A); B(const B&);}; void f(){ A a; B b = a; } }  // error
namespace n3 { struct B; struct A{operator B();}; struct B{B(const A&); B(const B&);}; void g(B); void f(){ g(A()); } }
namespace n4 { struct A{operator int*(); operator const int*() const;}; void f(){ A a; delete a; } }  // error
namespace n5 { struct A{operator int*(); operator char*();}; void f(){ A a; delete a; } }  // error
namespace n6 { struct A{operator int(); operator char();}; void f(){ A a; switch(a){} } }  // error
namespace n7 { struct A{operator int(); operator char();}; void f(){ A a; long x = a; } }  // error
namespace n8 { struct A{operator int(); operator float();}; void f(){ A a; bool b = a; } }  // error
namespace n9 { struct A{operator int(); operator float();}; void f(){ A a; if(a){} } }  // error
namespace n10 { struct A{operator int*(); operator float*();}; void f(){ A a; if(a){} } }  // error
namespace n11 { struct A{operator int(); operator float();}; void f(){ A a; (long)a; } }  // error
namespace n12 { struct A{operator int(); operator float();}; void f(){ A a; static_cast<long>(a); } }  // error
namespace n13 { struct A{operator int(); operator float();}; long f(A a){ return a; } }  // error
namespace n14 { struct A{operator int(); operator float();}; void f(){ A a; a+1; } }  // error
namespace n15 { struct A{operator int(); operator float();}; void f(){ A a; !a; } }  // error
namespace n16 { struct A{operator int(); operator float();}; void f(){ A a; long z=0; z = a; } }  // error
namespace n17 { struct A{operator int(); operator float();}; void f(){ A a; long z=0; z += a; } }  // error
namespace n18 { struct B{}; struct C:B{}; struct D:B{}; struct E:C,D{}; void f(E*e){ B* b = e; } }  // error
namespace n19 { struct B{}; struct C:B{}; struct D:B{}; struct E:C,D{}; void f(E&e){ B& b = e; } }  // error
namespace n20 { struct B{}; struct C:B{}; struct D:B{}; struct E:C,D{}; void g(B*); void f(E*e){ g(e); } }  // error
namespace n21 { struct B; struct A{operator B();}; struct B{B(A); B(const B&);}; B f(A a){ return a; } }  // error
namespace n22 { struct B; struct A{operator B();}; struct B{B(A); B(const B&);}; void f(A a){ static_cast<B>(a); B b(a); (B)a; } }
namespace n23 { struct X{X(int);}; struct Y{Y(int);}; void h(X); void h(Y); void f(){ h(1); } }  // error
namespace n24 { struct A{operator int(); operator char();}; void f(){ A a; new int[a]; } }  // error
namespace n25 { struct A{operator int(); operator float();}; void f(){ A a; bool c=true; long x = c ? a : 1; } }
namespace n26 { struct A{operator int&(); operator const int&() const;}; void f(){ A a; const int& x = a; int& y = a; int z = a; } }
namespace n27 { struct A{operator int(); operator int&();}; void f(){ A a; int x = a; } }  // error
namespace n28 { struct A{operator int() const; operator long();}; void f(){ A a; double d = a; const A b; double e = b; } }
namespace n29 { struct A{operator int*(); operator int*() const;}; void f(){ A a; void* p = a; } }
namespace n30 { template<class T> struct A{operator T(); operator long();}; void f(){ A<int> a; double d = a; } }  // error
namespace n31 { struct A{operator int(); operator char();}; void f(){ A a; a+1; } }  // error
namespace n32 { struct A{operator int(); operator unsigned char();}; void f(){ A a; -a; } }  // error
namespace n33 { struct A{operator int(); operator float();}; void f(){ A a; a%2; } }  // error
namespace n34 { struct A{operator int(); operator float();}; void f(){ A a; a<<2; } }  // error
namespace n35 { struct A{operator int(); operator float();}; void f(){ A a; 2<<a; } }  // error
namespace n36 { struct A{operator int(); operator float();}; void f(){ A a; a==2; } }  // error
namespace n37 { struct A{operator int(); operator float();}; void f(){ A a; a<2.0; } }  // error
namespace n38 { struct A{operator int(); operator float();}; void f(){ A a; ~a; } }  // error
namespace n39 { struct A{operator int(); operator float();}; void f(){ A a; +a; } }  // error
namespace n40 { struct A{operator int(); operator char*();}; void f(){ A a; a+1; } }
namespace n41 { struct A{operator int(); operator char*();}; void f(){ A a; a==0; } }
namespace n42 { struct A{operator int(); operator char*();}; void f(){ A a; if(a){} } }
namespace n43 { struct A{operator int(); operator char*();}; void f(){ A a; switch(a){} } }
namespace n44 { struct A{operator int() const; operator long();}; void f(){ A a; a+1; } }
namespace n45 { struct A{operator int() const; operator long();}; void f(const A& a){ a+1; } }
namespace n46 { struct A{operator int(); explicit operator long();}; void f(){ A a; a+1; } }
namespace n47 { struct A{operator int(); explicit operator bool();}; void f(){ A a; if(a){} a&&a; !a; } }
namespace n48 { struct A{operator int(); operator bool();}; void f(){ A a; if(a){} while(a){} for(;a;){} do{}while(a); a?1:2; } }
namespace n49 { struct A{operator int(); operator bool();}; void f(){ A a; a+1; } }  // error
namespace n50 { struct A{operator int(); operator bool();}; int operator+(A,int); void f(){ A a; a+1; } }
namespace n51 { enum E{e}; struct A{operator int(); operator E();}; void f(){ A a; a+1; } }  // error
namespace n52 { enum class E{e}; struct A{operator int(); operator E();}; void f(){ A a; a+1; } }
namespace n53 { enum class E{e}; struct A{operator int(); operator E();}; void f(){ A a; switch(a){} } }  // error
namespace n54 { struct A{operator int(); operator int&();}; void f(){ A a; switch(a){} a+1; } }  // error
namespace n55 { struct A{operator int(); operator const int&() const;}; void f(){ A a; switch(a){} a+1; } }
namespace n56 { struct B{operator int();}; struct A{operator int(); operator float();}; void f(){ A a; B b; a+b; } }  // error
namespace n57 { struct A{operator int(); operator float();}; void f(){ A a; a+a; } }  // error
namespace n58 { struct A{operator int(); operator float();}; void f(){ A a; a&&a; a||true; } }  // error
namespace n59 { struct A{operator int(); operator float();}; void f(){ A a; int* p=0; p+a; p[a]; } }  // error
namespace n60 { struct A{operator int(); operator long long();}; void f(){ A a; int* p=0; p[a]; p+a; } }
namespace n61 { struct A{operator int(); operator long long();}; void f(){ A a; int p[4]; p[a]; a[p]; } }
namespace n62 { struct A{operator int(); operator float();}; void f(){ A a; int* p=0; p+=a; } }  // error
namespace n63 { struct A{operator int(); operator float();}; void f(){ A a; double z=0; z*=a; } }  // error
namespace n64 { struct A{operator int(); operator float();}; void f(){ A a; int z=0; z<<=a; } }  // error
namespace n65 { struct A{operator int(); operator float();}; void f(){ A a; (void)a; (int)a; (float)a; static_cast<int>(a); int(a); } }  // error
namespace n66 { struct A{operator int(); operator float();}; void f(){ A a; (bool)a; } }  // error
namespace n67 { struct A{operator int(); operator float();}; void f(){ A a; bool(a); } }  // error
namespace n68 { struct A{operator int(); operator E*();struct E{};}; void f(){} }  // error
namespace n69 { struct A{operator int(); operator float();}; void f(){ A a; a, 1; &a; } }
namespace n70 { struct A{operator int(); operator char*();}; void f(){ A a; char c = *a; a[1]; } }
namespace n71 { struct A{operator int*(); operator char*();}; void f(){ A a; *a; } }  // error
namespace n72 { struct A{operator int*(); operator char*();}; void f(){ A a; a+1; } }  // error
namespace n73 { struct A{operator int*(); operator const int*() const;}; void f(){ A a; a+1; a[1]; *a; } }
namespace n74 { struct A{template<class T> operator T();}; void f(){ A a; if(a){} int x=a; } }
namespace n75 { struct A{operator int(); operator float();}; void f(){ A a; if constexpr(true){ if(a){} } } }  // error
namespace n76 { struct A{operator int(); operator float();}; void f(){ if(A a = A()){} } }  // error
namespace n77 { struct A{operator int(); operator float();}; void f(){ A a; [&]{ if(a){} }; } }  // error
namespace n78 { struct A{operator int(); operator float();}; void f(){ A a; [&]{ a+1; }; } }  // error
namespace n79 { struct A{operator int(); operator float();}; struct C:A{}; void f(){ C a; a+1; } }  // error
namespace n80 { struct A{operator int();}; struct C:A{operator float();}; void f(){ C a; a+1; } }  // error
namespace n81 { struct A{operator int();}; struct C:A{operator int();}; void f(){ C a; a+1; if(a){} switch(a){} } }
namespace n82 { struct B; struct A{operator B() const;}; struct B{B(const A&); B(const B&);}; void f(){ A a; B b = a; } }  // error
namespace n83 { struct B; struct A{operator B() const;}; struct B{B(A); B(const B&);}; void f(){ const A a{}; B b = a; } }  // error
namespace n84 { struct B; struct A{operator B();}; struct B{B(A&&); B(const B&);}; void f(){ B b = A(); } }  // error
namespace n85 { struct B; struct A{operator B() const;}; struct B{B(A&&); B(const B&);}; void f(){ B b = A(); } }
namespace n86 { struct B; struct A{operator B();}; struct B{explicit B(A); B(const B&);}; void f(){ A a; B b = a; } }
namespace n87 { struct B; struct A{explicit operator B();}; struct B{B(A); B(const B&);}; void f(){ A a; B b = a; } }
namespace n88 { struct B; struct A{operator B();}; struct B{B(A); B(const B&);}; void g(B); void f(){ A a; g(a); } }  // error
namespace n89 { struct B; struct A{operator B&();}; struct B{B(A); B(const B&);}; void f(){ A a; B b = a; B& r = a; } }  // error
namespace n90 { struct B; struct A{operator B();}; struct B{template<class T> B(T); B(const B&);}; void f(){ A a; B b = a; } }
namespace n91 { struct B; struct A{operator B();}; struct B{B(A,int=0); B(const B&);}; void f(){ A a; B b = a; } }  // error
namespace n92 { struct B; struct A{operator B();}; struct B{B(A); B(const B&); B& operator=(const B&);}; void f(){ A a; B b(a); b = a; } }  // error
namespace n93 { struct B; struct A{operator B();}; struct B{B(A&); B(const B&);}; void f(){ A a; B b = a; } }  // error
namespace n94 { struct B{}; struct A:B{operator B();}; void g(B); B f(){ A a; B b = a; g(a); return a; } }
namespace n95 { struct B; struct A{operator B();}; struct B{B(const A&); B(const B&);}; void g(B); B f(){ A a; B b = a; g(a); return A(); } }
namespace n96 { struct B; struct A{operator B();}; struct B{template<class T> B(const T&); B(const B&);}; void g(B); B f(){ A a; B b = a; g(a); return A(); } }
namespace n97 { struct B; struct A{operator B();}; struct B{B(A)=delete; B(const B&);}; void g(B); void f(){ A a; g(a); } }  // error
namespace n98 { struct S; struct V{ V(S); V(const V&); }; struct S{ operator V() const; }; void g(V); void g(int); void f(S s){ g(s); } }  // error
namespace n99 { struct S; struct V{ V(const S&); V(const V&); }; struct S{ operator V() const; }; struct W{V v; W(S s):v(s){}}; }
namespace n100 { struct S; struct V{ V(const S&); V(const V&); }; struct S{ operator V() const; }; V f(S s){ return V(s); } }
namespace n101 { struct S; struct V{ V(const S&); V(const V&); }; struct S{ operator V() const; }; V f(S s){ return static_cast<V>(s); } }
namespace n102 { struct S; struct V{ V(const S&); V(const V&); }; struct S{ operator V() const; }; V f(S s){ return {s}; } }
namespace n103 { struct S; struct V{ V(const S&); V(V&&); }; struct S{ operator V() &&; }; V f(S s){ return s; } }
namespace n104 { template<class T> struct V; template<class T> struct S{ operator V<T>() const; }; template<class T> struct V{ V(const S<T>&); V(const V&); }; void f(S<int> s){ V<int> v = s; } }  // error
namespace n105 { template<class T> struct V; template<class T> struct S{ operator V<T>() const; }; template<class T> struct V{ V(const S<T>&); V(const V&); }; void f(S<char> s){ V<int> v = s; } }  // error
namespace n106 { struct S{ operator bool() const; operator int() const; }; void f(S s){ if(s) {} switch(+s){} } }  // error
namespace n107 { struct S{ operator bool() const; operator int() const; }; void f(S s){ sizeof(s+1); } }  // error
namespace n108 { struct S{ operator bool() const; operator int() const; }; template<class T> concept C = requires(T t){ t+1; }; static_assert(!C<S>); }
namespace n109 { struct S{ operator bool() const; operator void*() const; }; void f(S s){ if(s) {} s==nullptr; } }
namespace n110 { struct S{ operator char*() ; operator const char*() const; }; void f(S s, const S c){ if(s) {} s==nullptr; s+1; c+1; *s; *c; s-s; s[0]; } }
namespace n111 { struct S{ operator char*() const; operator const char*() const; }; void f(S s){ char* p = s; const char* q = s; } }
namespace n112 { struct S{ operator float&(); operator const float&() const; }; void f(S s){ s+1; s*2.0; -s; s+=1; s==s; if(s){} float x = s*s; } }
namespace n113 { struct S{ operator float() const; operator double() const; }; void f(S s){ s*2.0f; } }  // error
namespace n114 { struct S{ operator int&(); operator int() const; }; void f(S s){ s+1; switch(s){} int a[3]; a[s]; } }
namespace n115 { struct B; struct A{ A(B); }; struct B{ operator A(); }; A f(B x){ return x; } }  // error
namespace n116 { struct B; struct A{ A(B&); }; struct B{ operator A(); }; A f(B x){ return x; } }
namespace n117 { struct B; struct A{ A(B&&); }; struct B{ operator A(); }; A f(B x){ return x; } }
namespace n118 { struct B; struct A{ A(B&&); }; struct B{ operator A() const; }; A f(B x){ return x; } }
namespace n119 { struct B; struct A{ A(const B&); }; struct B{ operator A(); }; A f(B x){ return x; } }
namespace n120 { struct B; struct A{ A(const B&); }; struct B{ operator A() const; }; A f(B x){ return x; } }  // error
namespace n121 { struct B; struct A{ A(B&&); }; struct B{ operator A(); }; A f(B&& x){ return x; } }
namespace n122 { struct B; struct A{ A(const B&); }; struct B{ operator A(); }; A f(B& x){ return x; } }
namespace n123 { struct X{ operator const void*() const; operator void*(); operator const unsigned*() const; operator unsigned*(); }; void f(){ X x; x[0]=1; *x=0; x-x; x+1; } }
