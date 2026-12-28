// static_asserts that hold, each once said to be false: what libc++'s own tests ask of its templates.
namespace n_g {
struct A{}; struct B{ int x; B(); B(const B&); }; struct C{ C(const volatile C&); }; struct D{ D(volatile D&); }; struct E:A{int k;}; struct F{ template<class T> F(T&&); };
int fa(A); int fb(B); int fc(C); int fd(D); int fe(E); int ff(F);
template<class T> T dv() noexcept;
template<class T,class U> concept oa=requires{ fa(dv<U>()); };
#define K(f,T) []{ auto l=[]<class U>(U*){ return requires{ f(dv<U volatile&>()); }; }; return l((T*)0);}()
static_assert(!K(fa,A)); static_assert(!K(fb,B)); static_assert(K(fc,C)); static_assert(K(fd,D)); static_assert(!K(fe,E)); static_assert(K(ff,F));
#define N(f,T) []{ auto l=[]<class U>(U*){ return requires{ f(dv<const volatile U&>()); }; }; return l((T*)0);}()
static_assert(!N(fa,A)); static_assert(!N(fb,B)); static_assert(N(fc,C)); static_assert(!N(fd,D)); static_assert(!N(fe,E)); static_assert(N(ff,F));
static_assert(!__is_constructible(A,volatile A&)); static_assert(!__is_constructible(B,volatile B&)); static_assert(__is_constructible(C,volatile C&)); static_assert(__is_constructible(D,volatile D&)); static_assert(!__is_constructible(E,volatile E&));
static_assert(!__is_constructible(A,volatile A)); static_assert(!__is_constructible(B,volatile B&&)); static_assert(!__is_constructible(C,volatile C)); static_assert(!__is_constructible(E,const volatile E&));
static_assert(!__is_constructible(A,volatile E&)); static_assert(!__is_trivially_constructible(A,volatile A&)); static_assert(!__is_nothrow_constructible(A,volatile A&)); static_assert(!__is_convertible(volatile E&,A)); static_assert(!__is_convertible(volatile A&,A));
union U{int a;}; static_assert(!__is_constructible(U,volatile U&)); static_assert(!__is_assignable(A&,volatile A&)); static_assert(!__is_assignable(volatile A&,A));
struct G{ operator A() volatile; }; static_assert(__is_constructible(A,volatile G&)); static_assert(__is_convertible(volatile G&,A)); static_assert(!__is_constructible(G,volatile G&));
int g1(A); int g1(...); static_assert(noexcept(0) && sizeof(g1(dv<A&>()))==4);
#undef K
#undef M
#undef N
}
namespace n_h {
struct is{ friend int operator-(is, is); }; struct js{ int x; }; int operator-(js,js); struct ks{ int operator-(ks); };
template<class T> concept sb2 = requires(T a){ a-a; };
template<class T> concept sb3 = requires(T a){ operator-(a,a); };
template<class T,class U> concept sb4 = requires(T a,U b){ a-b; };
static_assert(!sb2<is volatile&>); static_assert(sb2<is&>);
static_assert(!sb2<js volatile&>); static_assert(!sb2<js const volatile&>);
static_assert(!sb4<ks,ks volatile&>); static_assert(!sb4<ks volatile&,ks>);
static_assert(!sb4<js,js volatile&>); static_assert(!sb4<js volatile&,js>);
struct A{ int operator==(const A&); }; struct B{ bool operator==(const B&); }; struct C{ bool operator==(C&); }; struct D{ bool operator==(C&) const; };
template<class T> concept eq = requires(const T&t,const T&u){ t==u; }; template<class T> concept ne = requires(const T&t,const T&u){ t!=u; };
template<class T> concept eqn = requires(T&t,T&u){ t==u; }; template<class T> concept eqm = requires(T&t,const T&u){ t==u; }; template<class T> concept eqo = requires(const T&t,T&u){ t==u; };
static_assert(!eq<A>); static_assert(!ne<A>);
static_assert(!eq<B>); static_assert(!ne<B>);
static_assert(!eq<C>); static_assert(!ne<C>);
static_assert(eqo<B>);  static_assert(!eqo<C>);
}
namespace n_k {
struct S{}; struct R{};
template<class T> struct ts; template<> struct ts<S>{}; template<class T> struct ts<const T>:ts<T>{};
template<class T,unsigned long long Z=sizeof(ts<T>)> constexpr bool id(int){ static_assert(Z>0,""); return true;} template<class> constexpr bool id(long){return false;} template<class T> constexpr bool id(){return id<T>(0);}
template<class T> void t1(){ static_assert(!id<T>(),""); } template void t1<int>(); template void t1<R>();
template<class T> void t2(){ static_assert(!id<T>(0),""); } template void t2<int>(); template void t2<R>();
template<class T> void t3(){ static_assert(id<T>(),""); } template void t3<S>();
static_assert(!id<int>()); static_assert(!id<int>(0));
template<class T,unsigned long long Z=sizeof(ts<T>)> constexpr bool ie(int){ return true;} template<class> constexpr bool ie(long){return false;}
template<class T> void t4(){ static_assert(!ie<T>(0),""); } template void t4<int>();
template<class T,unsigned long long Z=sizeof(ts<T>)> constexpr int ig(int){ return 1;} template<class> constexpr char ig(long){return 0;}
template<class T> void t5(){ static_assert(sizeof(ig<T>(0))==1,""); constexpr auto v=ig<T>(0); static_assert(v==0); static_assert(ig<T>(0)==0); } template void t5<int>();
// constraint with is_same of decltype
template<class M,class...I> concept oc=requires(M m,I...i){ {__is_same(decltype(m(i...)),typename M::it)}; };
struct Map{ using it=int; constexpr Map(int){} template<class...I> requires(sizeof...(I)==1) constexpr int operator()(I...) const noexcept {return 0;} };
static_assert(oc<Map,int>); static_assert(!oc<Map,int,int>);
template<class M,class...I> requires(oc<M,I...>) constexpr bool c1(M,I...){ return true; } template<class M,class...I> constexpr bool c1(M,I...){ return false; }
static_assert(c1(Map(1),0)); static_assert(!c1(Map(1),0,0));
template<class M,class...I> requires oc<M,I...> constexpr bool c2(M,I...){ return true; } template<class M,class...I> constexpr bool c2(M,I...){ return false; }
static_assert(c2(Map(1),0));
template<class M,class...I> requires(oc<M,I...>) constexpr bool c3(M m,I...i){ (void)m(i...); return true; }
static_assert(c3(Map(1),0));
template<class M,class I> concept od=requires(M m,I i){ {__is_same(decltype(m(i)),int)}; };
template<class M,class I> requires(od<M,I>) constexpr bool c4(M m,I i){ return true; } template<class M,class I> constexpr bool c4(M,I){ return false; }
static_assert(od<Map,int>); static_assert(c4(Map(1),0));
struct From{char a,b;}; template<class To,class F> constexpr To bc(const F&f); template<class To> To bd(); template<class To> void be(To(*)());
template<class To,class F> concept bw=requires(F f){ bc<To>(f); }; template<class To> concept bx=requires{ bd<To>(); };  template<class To> concept by=requires{ bd<To>; };
static_assert(!bw<char[2],From>); static_assert(!bw<int(),From>); static_assert(!bx<char[2]>); static_assert(!bx<int()>); static_assert(!by<char[2]>);
static_assert(!bw<char[],From>); static_assert(!bx<char[]>);
struct Mc{ constexpr int operator()(int) const {return 0;} };
template<class M> requires(requires(M m){ {__is_same(decltype(m(1)),int)}; }) constexpr bool d1(M){ return true; } template<class M> constexpr bool d1(M){ return false; } static_assert(d1(Mc())); static_assert(!d1(1));
}
namespace n_l {
struct S{}; struct R{}; template<class T> struct ts; template<> struct ts<S>{};
template<class T,unsigned long long Z=sizeof(ts<T>)> constexpr bool id(int){ static_assert(Z>0,""); return true;} template<class> constexpr bool id(long){return false;} template<class T> constexpr bool id(){return id<T>(0);}
template<class T> void tt(){ static_assert(!id<T>(),"");
 static_assert(!id<const T>(),""); 
}
void u(){ tt<int>(); }
template<class T> void t2(){ static_assert(!id<const T>(),""); } template void t2<int>();
template<class T> void t3(){ static_assert(!id<T>(),""); static_assert(!id<T>(),""); } template void t3<int>();
void t4(){ static_assert(!id<R>(),""); static_assert(!id<const R>(),"");  static_assert(!id<volatile R>(),""); }
template<class M,class...I> concept oc=requires(M m,I...i){ {__is_same(decltype(m(i...)),typename M::it)}; };
struct Map{ using it=int; constexpr Map(int){} template<class...I> requires(sizeof...(I)==1) constexpr int operator()(I...) const noexcept {return 0;} };
template<class M,class...I> requires(oc<M,I...>) constexpr bool c1(M m,I...i){ (void)m(i...); return true; } template<class M,class...I> constexpr bool c1(M,I...){ return false; }
static_assert(c1(Map(1),0));
template<class M,class...I> requires(oc<M,I...>) constexpr bool c2(M m,I...i){ m(i...); return true; } template<class M,class...I> constexpr bool c2(M,I...){ return false; }
static_assert(c2(Map(1),0));
template<class M,class...I> requires(oc<M,I...>) constexpr bool c3(M m,I...i){ return true; } template<class M,class...I> constexpr bool c3(M,I...){ return false; }
static_assert(c3(Map(1),0));
struct Mb{ using it=int; int n; constexpr Mb(int a):n(a){} template<class...I> requires(sizeof...(I)==1) constexpr int operator()(I...) const noexcept {return 0;} };
static_assert(c1(Mb(1),0)); static_assert(c3(Mb(1),0));
template<class M,class...I> concept o1=requires(M m,I...i){ m(i...); };
template<class M,class...I> requires(o1<M,I...>) constexpr bool c4(M m,I...i){ return true; } template<class M,class...I> constexpr bool c4(M,I...){ return false; }
static_assert(c4(Mb(1),0));
template<class M> constexpr bool c5(M){ return true; } static_assert(c5(Mb(1)));
}
namespace n_m {
struct S{}; template<class T> struct ts; template<> struct ts<S>{}; 
template<class T,int Z=sizeof(ts<T>)> constexpr int id(int){ return 1;} template<class T> constexpr int id(long){return 2;} 
template<class T> void tt(){ static_assert(id<const T>(0)==2); } void u(){ tt<int>(); } 
template<class T> void tu(){ static_assert(id<T>(0)==2);static_assert(id<const T>(0)==2); } void v(){ tu<int>(); }
}
namespace n_q {
struct Mo{ int v; constexpr Mo(int x):v(x){} Mo(const Mo&)=delete; Mo(Mo&&)=default; };
struct vl{}; enum class T{ A,B,C }; template<unsigned I> struct ix{};
template<T,unsigned I,class...Ts> union Un; template<T t,unsigned I> union Un<t,I>{};
template<unsigned I,class X,class...Ts> union Un<T::A,I,X,Ts...>{ friend struct Acc; public: explicit constexpr Un(vl):d{}{} template<class...A> explicit constexpr Un(ix<0>,A&&...a):h(static_cast<A&&>(a)...){} Un(const Un&)=default; Un(Un&&)=default; constexpr ~Un()=default; Un&operator=(const Un&)=default; Un&operator=(Un&&)=default; private: char d; X h; Un<T::A,I+1,Ts...> t; };
using U=Un<T::A,0,int,Mo>;
static_assert(__is_trivially_constructible(U,U&&)); static_assert(__is_nothrow_constructible(U,U&&)); static_assert(!__is_constructible(U,U&));
using Um=Un<T::A,0,Mo>; static_assert(__is_trivially_constructible(Um,Um&&)); static_assert(__is_nothrow_constructible(Um,Um&&));
template<T t,class...Ts> class Ba{ public: explicit constexpr Ba(vl v) noexcept:u(v),i(1){} template<unsigned I,class...A> explicit constexpr Ba(ix<I>,A&&...a):u(ix<I>{},static_cast<A&&>(a)...),i(I){} protected: Un<t,0,Ts...> u; unsigned i; friend struct Acc; };
using B=Ba<T::A,int,Mo>; static_assert(__is_trivially_constructible(B,B&&)); static_assert(__is_nothrow_constructible(B,B&&));
template<class...Ts> class Dt: public Ba<T::A,Ts...>{ using Bt=Ba<T::A,Ts...>; public: using Bt::Bt; using Bt::operator=; Dt(const Dt&)=default; Dt(Dt&&)=default; Dt&operator=(const Dt&)=default; Dt&operator=(Dt&&)=default; constexpr ~Dt()=default; };
using D=Dt<int,Mo>; static_assert(__is_trivially_constructible(D,D&&)); static_assert(__is_nothrow_constructible(D,D&&));
template<class...Ts> class Ct: public Dt<Ts...>{ using Bt=Dt<Ts...>; public: using Bt::Bt; using Bt::operator=; };
using C=Ct<int,Mo>; static_assert(__is_trivially_constructible(C,C&&)); static_assert(__is_nothrow_constructible(C,C&&));
template<class...Ts> class Mt: public Ct<Ts...>{ using Bt=Ct<Ts...>; public: using Bt::Bt; using Bt::operator=; Mt(const Mt&)=default; ~Mt()=default; Mt&operator=(const Mt&)=default; Mt&operator=(Mt&&)=default; constexpr Mt(Mt&&)=default; };
using M=Mt<int,Mo>; static_assert(__is_trivially_constructible(M,M&&)); static_assert(__is_nothrow_constructible(M,M&&));
template<class...Ts> class Cc: public Mt<Ts...>{ using Bt=Mt<Ts...>; public: using Bt::Bt; using Bt::operator=; Cc(Cc&&)=default; ~Cc()=default; Cc&operator=(const Cc&)=default; Cc&operator=(Cc&&)=default; constexpr Cc(const Cc&)=delete; };
using K=Cc<int,Mo>; static_assert(__is_trivially_constructible(K,K&&)); static_assert(__is_nothrow_constructible(K,K&&));
template<class...Ts> class Va{ public: Va(const Va&)=default; Va(Va&&)=default; private: Cc<Ts...> i; }; using V=Va<int,Mo>;
static_assert(__is_trivially_constructible(V,V&&)); static_assert(__is_nothrow_constructible(V,V&&));
}
namespace n_r {
struct Mo{ Mo(const Mo&)=delete; Mo(Mo&&)=default; Mo&operator=(Mo&&)=default; Mo&operator=(const Mo&)=default; };
struct B{ B(const B&)=default; B(B&&)=default; B&operator=(const B&)=default; B&operator=(B&&)=default; Mo m; };
struct C1:B{ using B::B; }; static_assert(__is_trivially_constructible(C1,C1));
struct C2:B{ using B::operator=; }; static_assert(__is_trivially_constructible(C2,C2)); static_assert(__is_trivially_assignable(C2&,C2)); static_assert(__is_trivially_assignable(C2&,const C2&)); static_assert(!__is_constructible(C2,C2&));
struct C3:B{ C3&operator=(const C3&)=default; }; static_assert(!__is_constructible(C3,C3));
template<class T> struct C4:T{ using T::T; using T::operator=; }; static_assert(__is_trivially_constructible(C4<B>,C4<B>)); static_assert(__is_trivially_assignable(C4<B>&,C4<B>)); static_assert(__is_nothrow_constructible(C4<B>,C4<B>));
struct C5:B{ template<class U> C5&operator=(U&&); }; static_assert(__is_trivially_constructible(C5,C5)); static_assert(__is_trivially_constructible(C5,C5&&));
struct C6:B{ using B::operator=; Mo n; }; static_assert(!__is_constructible(C6,const C6&)); static_assert(__is_constructible(C6,C6));
}
namespace n_s {
struct Mo{ Mo(const Mo&)=delete; Mo(Mo&&)=default; }; struct vl{};
struct B{ explicit B(vl); B(const B&)=default; B(B&&)=default; Mo m; };
template<class T> struct C4:T{ using T::T; }; using X=C4<B>;
static_assert(__is_trivially_constructible(X,X));
static_assert(__is_nothrow_constructible(X,X));
static_assert(__is_constructible(X,X));
struct C1:B{ using B::B; };
static_assert(__is_trivially_constructible(C1,C1));
static_assert(__is_nothrow_constructible(C1,C1));
template<class T> struct C2:T{ }; using Y=C2<B>;
static_assert(__is_nothrow_constructible(Y,Y));
struct D{ D(vl); D(const D&) noexcept(false); D(D&&) noexcept; Mo m; };
struct D1:D{ using D::D; }; static_assert(__is_nothrow_constructible(D1,D1)); static_assert(!__is_trivially_constructible(D1,D1));
struct E1:D{ using D::D; int x; }; struct F{ E1 e; }; static_assert(__is_nothrow_constructible(F,F));
}
namespace n_s2 {
struct Mo{ Mo(const Mo&)=delete; Mo(Mo&&)=default; Mo&operator=(Mo&&)=default; Mo&operator=(const Mo&)=default; };
struct B{ B(const B&)=default; B(B&&)=default; B&operator=(const B&)=default; B&operator=(B&&)=default; Mo m; };
template<class T> struct C4:T{ using T::operator=; }; using X=C4<B>;
static_assert(__is_trivially_constructible(X,X));
static_assert(__is_nothrow_constructible(X,X));
static_assert(__is_constructible(X,X));
static_assert(__is_trivially_assignable(X&,X));
static_assert(__is_nothrow_assignable(X&,X));
struct C1:B{ using B::operator=; }; 
static_assert(__is_trivially_constructible(C1,C1));
static_assert(__is_nothrow_constructible(C1,C1));
static_assert(__is_constructible(C1,C1));
static_assert(__is_trivially_assignable(C1&,C1));
}
namespace n_ae {
template<class T> T&& dv(); template<int> struct F{}; struct LT{ int x; LT(int); }; enum class ch{a};
template<int I> struct Z{ Z* operator->(); const Z* operator->() const; template<int D> F<D> to(const F<D>&) const; void one(int); };
template<int I> struct Z2{ Z2* operator->(); template<int D> F<D> to(const F<D>&) const; template<int D> F<D> to(const F<D>&, ch) const; };
template<class T> concept a1=requires{ dv<T&>()->to(F<1>{},ch::a); }; static_assert(!a1<Z<0>>); static_assert(a1<Z2<0>>);
template<class T> concept a2=__is_convertible(decltype(dv<T&>()->to(F<1>{},ch::a)),F<1>); static_assert(!a2<Z<0>>); static_assert(a2<Z2<0>>);
template<class T> struct ZT{ T z; ZT(T,int,ch) requires(__is_convertible(decltype(dv<T&>()->to(F<1>{},ch::a)),F<1>)); ZT(LT); }; static_assert(!__is_constructible(ZT<Z<0>>,Z<0>,int,ch)); static_assert(__is_constructible(ZT<Z2<0>>,Z2<0>,int,ch));
template<class T> concept a3=requires{ dv<T&>()->one(1,ch::a); }; static_assert(!a3<Z<0>>);
}
namespace n_ag {
template<class T> T&& dv(); struct Z{ void to(int); }; struct Y{ int to(int); }; struct LT{ LT(int); };
template<class T> struct A1{ A1(T,int) requires(__is_convertible(decltype(dv<T&>().to(1,2)),int)); }; static_assert(!__is_constructible(A1<Y>,Y,int));
template<class T> struct A2{ A2(T,int) requires(__is_convertible(decltype(dv<T&>().to(1)),int)); }; static_assert(!__is_constructible(A2<Z>,Z,int)); static_assert(__is_constructible(A2<Y>,Y,int));
template<class T> struct A3{ A3(T,int) requires(__is_same(decltype(dv<T&>().to(1,2)),int)); }; static_assert(!__is_constructible(A3<Y>,Y,int));
template<class T> struct A4{ A4(T,int) requires(sizeof(dv<T&>().to(1,2))==4); }; static_assert(!__is_constructible(A4<Y>,Y,int));
template<class T> struct A5{ A5(T,int) requires requires{ dv<T&>().to(1,2); }; }; static_assert(!__is_constructible(A5<Y>,Y,int));
template<class T> struct A6{ A6(T,int) requires(__is_same(typename T::nope,int)); }; static_assert(!__is_constructible(A6<Y>,Y,int));
template<class T> struct A7{ template<class U> A7(U,int) requires(__is_same(decltype(dv<T&>().to(1,2)),int)); }; static_assert(!__is_constructible(A7<Y>,Y,int));
template<class T> struct A8{ void f(int) requires(__is_same(decltype(dv<T&>().to(1,2)),int)); }; template<class T> concept h8=requires(T t){ t.f(1); }; static_assert(!h8<A8<Y>>);
template<class T> constexpr bool vv=true; template<class T> struct A9{ A9(T,int) requires(vv<decltype(dv<T&>().to(1,2))>); }; static_assert(!__is_constructible(A9<Y>,Y,int));
}
namespace n_ak {
enum class Tr{T,A,U}; 
template<int I,class T> struct alt{ T v; };
template<Tr D,int I,class...Ts> union U; template<Tr D,int I> union U<D,I>{};
template<int I,class T,class...Ts> union U<Tr::T,I,T,Ts...>{ explicit constexpr U(int):d{}{} U(const U&)=default; U(U&&)=default; U&operator=(const U&)=default; U&operator=(U&&)=default; ~U()=default; char d; alt<I,T> h; U<Tr::T,I+1,Ts...> t; };
struct NC{ NC(int); NC(const NC&t):v(t.v){} NC(NC&&)=default; int v; };
static_assert(__is_trivially_constructible(alt<0,NC>,alt<0,NC>&&));
static_assert(__is_trivially_constructible(U<Tr::T,0,int,NC>,U<Tr::T,0,int,NC>&&));
template<Tr D,class...Ts> struct B{ protected: U<D,0,Ts...> da; unsigned ix; }; static_assert(__is_trivially_constructible(B<Tr::T,int,NC>,B<Tr::T,int,NC>&&));
struct B2:B<Tr::T,int,NC>{ B2(const B2&)=default; B2(B2&&)=default; ~B2()=default; }; static_assert(__is_trivially_constructible(B2,B2&&));
union W{ W(int); W(const W&)=default; W(W&&)=default; char d; NC n; }; static_assert(__is_trivially_constructible(W,W&&)); static_assert(__is_constructible(W,W&&)); static_assert(!__is_constructible(W,const W&));
union W2{ W2(int);  char d; NC n; }; static_assert(__is_trivially_constructible(W2,W2&&)); static_assert(!__is_constructible(W2,const W2&));
struct W3{ W3(int); W3(const W3&)=default; W3(W3&&)=default; W w; }; static_assert(__is_trivially_constructible(W3,W3&&)); static_assert(!__is_constructible(W3,const W3&));
struct NA{ NA&operator=(const NA&); NA&operator=(NA&&)=default; NA(); }; union X1{ int a; NA n; X1(); X1&operator=(const X1&)=default; X1&operator=(X1&&)=default; ~X1(); }; static_assert(!__is_assignable(X1&,const X1&)); static_assert(__is_assignable(X1&,X1)); static_assert(__is_trivially_assignable(X1&,X1));
union X2{ int a; NC n; X2(); X2(const X2&)=default; }; static_assert(!__is_constructible(X2,const X2&)); static_assert(!__is_constructible(X2,X2));
union X3{ int a; NC n; X3(); X3(const X3&); X3(X3&&)=default; }; static_assert(__is_constructible(X3,const X3&)); static_assert(__is_trivially_constructible(X3,X3)); static_assert(!__is_trivially_constructible(X3,const X3&));
struct NM{ NM(NM&&); NM(const NM&)=default; }; union X4{ int a; NM n; X4(); X4(const X4&)=default; X4(X4&&)=default; }; static_assert(__is_trivially_constructible(X4,const X4&)); static_assert(__is_constructible(X4,X4)); static_assert(__is_trivially_constructible(X4,X4));
struct X5{ X5(); X5(const X5&)=default; X5(X5&&)=default; union{ int a; NC n; }; }; static_assert(!__is_constructible(X5,const X5&)); static_assert(__is_constructible(X5,X5)); static_assert(__is_trivially_constructible(X5,X5));
template<class T> union X6{ int a; T n; X6(); X6(const X6&)=default; X6(X6&&)=default; }; static_assert(!__is_constructible(X6<NC>,const X6<NC>&)); static_assert(__is_constructible(X6<int>,const X6<int>&)); static_assert(__is_trivially_copyable(X6<int>));
}
namespace n_an {
struct NC{ NC(int); NC(const NC&t); NC(NC&&)=default; int v; }; template<class T> constexpr bool M=__is_trivially_constructible(T,T&&);
union W{ explicit constexpr W(int); template<class...A> explicit constexpr W(char,A&&...); W(const W&)=default; W(W&&)=default; W&operator=(const W&)=default;W&operator=(W&&)=default; ~W()=default; char d; NC n; }; static_assert(M<W>);
struct B{ template<class...A> explicit constexpr B(char,A&&...); explicit B(int); protected: W w; unsigned i; }; static_assert(M<B>);
class D:public B{ public: using B::B; using B::operator=; D(const D&)=default; D(D&&)=default; D&operator=(const D&)=default; D&operator=(D&&)=default; ~D()=default; }; static_assert(M<D>);
class E:public D{ using bt=D; public: using bt::B; using bt::operator=; }; static_assert(M<E>);
class E2:public D{ using bt=D; public: using D::D; using bt::operator=; protected: template<class R> static void g(E2&,R&&); }; static_assert(M<E2>);
class F:public E2{ public: using E2::E2; using E2::operator=; F(const F&)=default; ~F()=default; F&operator=(const F&)=default; F&operator=(F&&)=default; F(F&&)=default; }; static_assert(M<F>);
}
namespace n_aj {
template<class T,class F> concept sa=__is_same(T,F); struct F2{char a,b;}; 
template<class T,class F> requires(sizeof(T)==sizeof(F)) constexpr T b1(const F& f) noexcept { return __builtin_bit_cast(T,f); }
template<class T,class F> constexpr T b2(const F& f) noexcept { return __builtin_bit_cast(T,f); }
template<class T,class F> requires(sizeof(T)==sizeof(F)) constexpr T b3(const F& f) noexcept;
template<class T,class F> concept k1=requires(F f){ {b1<T>(f)}->sa<T>; }; static_assert(!k1<char[2],F2>);
template<class T,class F> concept k2=requires(F f){ b2<T>(f); }; static_assert(!k2<char[2],F2>);
template<class T,class F> concept k3=requires(F f){ b3<T>(f); }; static_assert(!k3<char[2],F2>);
static_assert(!k1<int(),F2>); static_assert(!k2<int(),F2>);
static_assert(k1<short,F2>); static_assert(k2<short,F2>);
}
namespace n_ar {
constexpr int f(int a){return a+1;} constexpr double f(double a){return a;} constexpr double g(double a){return a;} constexpr bool k(float x){ return __builtin_isfinite(x); }
namespace S{ template<class T> constexpr bool q(T){return true;} constexpr bool q(float x){ return __builtin_isfinite(x);} } constexpr bool k2(float x){ return x>0; }
static_assert(__builtin_constant_p(g(1.0)));
static_assert(__builtin_constant_p(f(1.0)));
static_assert(__builtin_constant_p(k(1.0f)));
static_assert(__builtin_constant_p(k2(1.0f)));
static_assert(__builtin_constant_p(S::q(1)));
static_assert(__builtin_constant_p(S::q(1.0f)));
static_assert(k(1.0f));
}
namespace n_aq {
struct Inc; extern Inc io; template<class T,class U> constexpr bool as=__is_assignable(T,U);
template<bool,class A,class B> struct cndi{using t=A;}; template<class A,class B> struct cndi<false,A,B>{using t=B;}; template<bool b,class A,class B> using cnd=typename cndi<b,A,B>::t;
template<class A,class B> struct P{ A a; B b; struct nat{}; P(A,B); P& operator=(cnd<as<A&,const A&>&&as<B&,const B&>,P,nat> const&); };
constexpr bool f(){ using X=P<int,Inc&>; static_assert(!__is_assignable(X&,const X&)); return true; }
constexpr bool g(){ static_assert(!__is_assignable(Inc&,const Inc&)); return true; }
static_assert(f()&&g());
struct Inc{}; Inc io;
}
namespace n_v {
template<class T> T dv(); struct S1{ template<class...A> void operator()(A&&...) const; template<class...A> void m(A&&...); template<class A> void o(A&&); template<class...A> void v(A...); static void el(...); template<class...A> static void st(const A&...); }; template<class...A> void g1(A&&...); template<class A> void g2(A&&); template<class A> void g3(A); template<class...A> void g4(A...); void g5(int); void g6(...);
using V=void;
#define K(n,...) template<class T> concept k##n=requires(S1 s){ __VA_ARGS__; }; static_assert(!k##n<void>)
K(0,s(dv<T>()));
K(1,s.m(dv<T>()));
K(2,s.o(dv<T>()));
K(3,s.v(dv<T>()));
K(4,g1(dv<T>()));
K(5,g2(dv<T>()));
K(6,g3(dv<T>()));
K(7,g4(dv<T>()));
K(8,g5(dv<T>()));
K(9,g6(dv<T>()));
K(10,s.el(dv<T>()));
K(11,s.st(dv<T>()));
K(12,g1(1,dv<T>()));
K(13,s(1,dv<T>()));
K(14,g6(1,dv<T>()));
K(15,[](auto...){}(dv<T>()));
K(16,[](auto&&){}(dv<T>()));
K(17,[](...){}(dv<T>()));
K(18,S1(dv<T>()));
struct Ct{ template<class...A> Ct(A&&...); }; K(20,Ct(dv<T>())); K(21,Ct(1,dv<T>())); K(22,new Ct(dv<T>())); static_assert(!__is_constructible(Ct,void)); static_assert(!__is_constructible(Ct,int,void));
#undef K
}
namespace n_w {
template<class T> T dv(); struct S1{}; 
struct Ct{ template<class...A> Ct(A&&...); }; 
template<class T> concept a1=requires{ Ct(dv<T>()); }; static_assert(!a1<void>);
template<class T> concept a2=requires{ Ct(1,dv<T>()); }; static_assert(!a2<void>);
template<class T> concept a3=requires{ new Ct(dv<T>()); }; static_assert(!a3<void>);
static_assert(!__is_constructible(Ct,void));
static_assert(!__is_constructible(Ct,int,void));
template<class T> concept a4=requires{ T(dv<T>()); }; static_assert(a4<void>);
template<class T> concept a5=requires{ S1(dv<T>()); }; static_assert(!a5<void>);
template<class T> concept a6=requires{ Ct{dv<T>()}; }; static_assert(!a6<void>);
template<class T> concept a7=requires{ (void)dv<T>(); void(dv<T>()); }; static_assert(a7<void>);
using V=void; template<class T> concept a8=requires{ V(dv<T>()); }; static_assert(a8<void>);
}
namespace n_aa {
extern "C" int abs(int); extern "C" double fabs(double);
static_assert(!__builtin_constant_p(abs(-1)));
static_assert(!__builtin_constant_p(abs(-1)==1));
static_assert(!__builtin_constant_p(fabs(-1.0)==1.0));
}
