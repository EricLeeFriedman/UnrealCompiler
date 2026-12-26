template<class... T> void Take(T...);
template<class... T> void Run(T... Args) {
    Take(Args);  // error
    int X = Args;  // error
    T Y;  // error
    Take(Args...);
    ((void)Args, ...);
    Take([&] { int Z = Args; return Z; }()...);
}
template<class... T> struct FHolder {
    T Member;  // error
    using All = void(T...);
    static const int Count = sizeof...(T);
};
template<class... T> int Sum(T... Args) {
    return Args + 1;  // error
}

// All that follows is valid: names that declare, patterns with braces, and local classes of an expanded lambda.
namespace Valid {
template<class... A> void h(A...) {}
template<class T> void g(T) {}
template<class... Ts> void f1(Ts... a){ (([&]{ struct S { Ts m; int k; Ts get(){ Ts y=m; return y; } }; S s{a,1}; g(s.get()); }()), ...); }
template<class... Ts> void f2(Ts... a){ ([&]{ using X=Ts; X x=a; g(x); typedef Ts Y; Y z=a; g(z); }(), ...); }
template<class... Ts> void f3(Ts... a){ h([](Ts v){ Ts w=v; return w; }(a)...); }
template<class... Ts> int f4(Ts... a){ int n=0; for(int x:{a...}) n+=x; if(sizeof...(a)>1) return n; return 0; }
template<class... Ts> void f5(Ts... a){ int q[]={(g(a),0)...}; (void)q; do { } while(sizeof...(Ts)==0); switch(sizeof...(Ts)){ case 0: break; default: h(a...); } }
template<class... Ts> struct Q { struct In { int v; }; template<class T> struct R { T x; }; using P=void(*)(Ts...); P p; static constexpr bool all=(... && (sizeof(Ts)>0)); Q(Ts...){} };
template<class T> struct R0{ T r; void z(); }; template<class... Ts> struct Q2 : R0<Ts>... { using R0<Ts>::z...; };
template<class... Ts> auto f6(Ts... a){ return [=](auto... b){ return (0+...+a)+(0+...+b); }; }
template<class... Ts> auto f7(Ts... a){ return [...c=a]{ return (0+...+c); }; }
template<class... Ts> bool f8(Ts... a){ return (requires { g(a); } && ...); }
template<class... Ts> bool f9(Ts... a){ constexpr bool b=(requires(Ts t){ t+1; } && ...); return b; }
template<class T, class... Ts> void g1(T t, Ts... ts){ g(t); if constexpr(sizeof...(ts)!=0) g1(ts...); }
template<int... I> void g2(){ int a[]={I...}; (void)a; ([]{ static int s=I; g(s); }(), ...); }
template<class... T> struct Tup{ template<class U> static void m(U u){ g(u);} void n(T... t){ (m(t),...); (this->template m<T>(t),...);} };
template<template<class> class... C> struct TT{ template<class U> using All=Tup<C<U>...>; };
#define EACH(x) (g(x),...)
template<class... Ts> void g3(Ts... a){ EACH(a); { EACH(a); } if(1) EACH(a); else EACH(a); for(int i=0;i<2;++i) EACH(a); }
template<class... Ts> void g4(Ts... a){ struct V: Tup<Ts...>{}; V v; (void)v; auto l=[](Ts... b){ (g(b),...); }; l(a...); }
template<class... Ts> void g5(Ts... a){ ([&](auto x){ struct L{ Ts t; void run(){ g(t);} } l{a}; l.run(); g(x); }(a), ...); }
template<class... Ts> struct Vs { template<class V> struct Has { static constexpr int n=(0+...+(sizeof(Ts)==sizeof(V))); }; };
template<class... Ts> void g6(Ts*... a){ (([a]{ if(a) g(*a); })(), ...); try { h(a...); } catch(...) { } }
template<class... Ts> void g7(Ts... a){ try { h(a...); } catch(int) { throw; } goto x; x: h(a...); }
}
namespace Patterns {
template<class...T>struct Tp{};template<auto...V>struct Vs{};template<auto...V>constexpr int all=sizeof...(V);template<bool...B>struct Bs{};struct Z{int v=0;constexpr int f()const{return 1;}};
template<class T>struct Bx{T t;};
template<class...T>void a1(T...a){using A=Vs<T{}...>;}
template<class...T>void a2(T...a){constexpr int n=all<T{}...>;}
template<class...T>void a3(T...a){constexpr int n=all<T{}.v...>;}
template<class...T>void a4(T...a){Bs<requires{typename T::x;}...> b;}
template<class...T>void a5(T...a){constexpr int n=all<[](T){return 1;}(T{})...>;}
template<class...T>void a6(T...a){Tp<decltype(Bx<T>{a})...> b;}
template<class...T>struct a7{using A=Vs<T{}...>;static constexpr int n=all<T{}.v...>;Bs<requires{typename T::x;}...> b;};
template<class...T>void a8(T...a){int x=int{1}+int{2}+(a+...);}
template<class...T>void a9(T...a){int i=Z{}.f()+int(sizeof...(a));}
template<class...T>void b1(T...a){int b[]={int{a}...};}
template<class...T>void b2(T...a){if(int q{1};q){(void)q;}else if((a&&...)){}else{}do{}while((a&&...));}
template<class...T>void b3(T...a){try{((void)a,...);}catch(...){}}
template<class...T>void b4(T...a){switch(sizeof...(a)){case 1:(void)0;break;default:((void)a,...);}}
template<class...T>void b5(T...a){int T_=1;goto x;x:((void)a,...);}
template<class...T>void b6(T...a){struct Q{void f(){int a=1;(void)a;}int g(int a){return a;}};auto l=[](int a){return a;};l(1);}
template<class...T>void b7(T...a){extern int gx(int a);using F=int(int a);void(*p)(int a)=nullptr;}
template<class...T>void b8(T...a){enum{a_=1};enum E{c=1};{enum{a=2};int z=a;}}
template<class...T>void b9(T...a){for(int a=0;a<3;++a){(void)a;}}
template<class...T>void c1(T...a){try{}catch(int a){(void)a;}}
template<class...T>void c2(T...a){if(int a=1){(void)a;}while(int a=0){}}
template<class...T>void c3(T...a){auto l=[a=1]{return a;};}
template<class...T>void c4(T...a){{Bx<int> a{1};(void)a.t;}}
template<class...T>void c5(T...a){{using T_=int;auto [a]=Bx<int>{1};(void)a;}}
template<class...T>void c9(T...a){a1<T...>(a...);Tp<T...>x;x.~Tp<T...>();auto y=[&]<class...U>(U...u){return (u+...+0);};}
}
