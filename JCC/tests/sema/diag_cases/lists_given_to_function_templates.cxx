// Calls with lists in braces that a function template takes, and some that none does.
namespace std { template<class T> struct initializer_list { const T* b; unsigned long long n; }; using size_t=unsigned long long; }
template<class A,class B> struct pair{A a;B b;}; template<class T> struct vec{ vec(std::initializer_list<T>); vec(); vec(int,T); }; struct P{int x,y;}; struct Str{Str(const char*); Str();};
template<class T> struct id{using type=T;}; template<class T> using id_t=typename id<T>::type;
template<class T> void a(std::initializer_list<T>); template<class T> void a2(const std::initializer_list<T>&); template<class T> void a3(std::initializer_list<T>&&);
template<class T,int N> void b(const T(&)[N]); template<class T,std::size_t N> void b2(T(&&)[N]); template<int N> void b3(const int(&)[N]);
template<class K,class V> void c(std::initializer_list<pair<const K,V>>); template<class K,class V> void c2(std::initializer_list<pair<K,V>>);
template<class T> void d(T,id_t<T>); template<class T=P> void e(T); template<class T=int> void e2(T,int=0); template<class T> void f(vec<T>,vec<T>); template<class T> void g(const T&);
template<class... A> void h(A...); template<class... A> void h2(std::initializer_list<A>...); template<class T> void i(std::initializer_list<std::initializer_list<T>>);
template<class T,int N,int M> void j(const T(&)[N][M]); template<class T,class U=std::initializer_list<T>> void k(T,U); template<class T> void l(T,T); template<class T> void m(T*,std::initializer_list<T>);
struct S{ template<class T> void mt(std::initializer_list<T>); template<class T=P> void md(T); template<class It> void ins(It,It); void ins(int,std::initializer_list<int>); void ins(int,const P&); template<class T> void operator()(std::initializer_list<T>); template<class T> S(std::initializer_list<T>); S(); template<class T> void in(T a){ mt({a}); md({1,2}); } };
template<class T> struct W{ void push(const T&); void push(T&&); template<class U> void push(const W<U>&); template<class U=T> void em(U&&); template<class U=T> T ex(U&&); };
template<class T> auto o(T a)->decltype(a); int o(P); template<class T> void q(id_t<T>); template<class T, class U> void r(T, pair<T,U>); enum class E{x}; template<class E2> void u(std::initializer_list<E2>);
template<class T> void v(const vec<T>&); void v(const vec<Str>&); template<class T> void w(std::initializer_list<const T*>); template<class T> void y(std::initializer_list<T>, id_t<T>); int ar[3]; void fn(int);
template<class R,class...A> void z(std::initializer_list<R(*)(A...)>);
template<class T> void aa(std::initializer_list<T>*); void aa(P*);
template<class T,int N> void ab(T(&&)[N],T(&&)[N]); template<class T> void ac(T(&&)[3]); template<int N> void ad(const P(&)[N]); template<int N> void ae(const char*const(&)[N]);
template<int N> void af(const char(&)[N]); template<class T> void ag(const T(&)[2]);
void t(){ a({1});
a({1,2});
a2({1,2});
a3({1,2});
a({P{1,2}});
b({1,2});
b2({1,2});
b3({1,2});
b3({1,'a'});
a<int>({});
a<long>({1,2});
a<P>({{1,2},{3,4}});
}
void t2(){ c<int,Str>({{1,"a"}});
c2<int,int>({{1,2}});
c2({pair<int,int>{1,2}});
d(P{},{1,2});
d(1,{2});
d(1,{});
e({1,2});
e({});
e2({1});
e2({});
e2({1},2);
f(vec<int>(),{1,2});
g<P>({1,2});
g<vec<int>>({1,2});
}
void t3(){ h<P>({1,2});
h<P,int>({1,2},{3});
h2({1},{2.0});
i<int>({{1,2},{3}});
i({{1,2},{3}});
j({{1,2},{3,4}});
k(1,{1,2});
l<P>({1,2},{3,4});
m(ar,{1,2});
m(ar,{});
}
void t4(){ S s;
s.mt({1});
s.md({1,2});
s.md({});
s.ins(1,{1,2});
 s({1,2});
s.in(1);
S s2{1,2};
S s3({1,2});
W<P> w;
w.push({1,2});
w.em({1,2});
w.ex({1,2});
W<vec<int>> wv;
wv.push({1,2,3});
wv.push({});
}
void t5(){ o({1,2});
q<P>({1,2});
r<int,double>(1,{1,2.0});
u({E::x});
v({"a","b"});
v({Str()});
w({ar,ar});
w({&ar[0]});
y({1,2},{3});
z({fn,fn});
z({&fn});
aa({});
ab({1,2},{3,4});
ac({1,2,3});
ac<int>({1});
ad({{1,2},{3,4}});
ae({"a","bc"});
af({'a','b'});
ag({1,2});
ag({ar,ar});
}
template<class T> struct box { box(T, T); };
template<class T> void none1(box<T>);
template<class T> void none2(T*);
template<class T> void none3(T, int = 0);
template<class T> void none4(int*&, const T&);
template<class T, int N> void none5(box<T>, int (&&)[N]);
template<class... T> void of_pack(void (*)(T...), T...);
template<class... T> void in_pack(T...);
void refused() {
    none1({1, 2});      // error
    none2({1});         // error
    none3({1});         // error
    none4({1}, 2);      // error
    of_pack((void (*)(int, int))0, {}, 0);
    in_pack({1}, 2);    // error
    none5({1, 2}, {1}); // error
}
