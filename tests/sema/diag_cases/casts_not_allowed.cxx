struct A { int x; };
struct B : A {};
struct C {};
struct P { virtual void f(); };
struct Q : P {};
enum E { e0 };
enum class S { s0 };
typedef void (*Fn)();
void good(int i, long l, int* ip, const int* cip, char* cp, void* vp, const void* cvp, A* ap, B* bp, A a, const A ca, P* pp, Q* qp, int A::*mp, const int A::*cmp, Fn fp, decltype(nullptr) np, const char* const* ccp, int** ipp, A&& ar) {
  (void)const_cast<int*>(cip);
  (void)const_cast<const int*>(ip);
  (void)const_cast<int&>(i);
  (void)const_cast<int&&>(i);
  (void)const_cast<A&>(ca);
  (void)const_cast<int A::*>(cmp);
  (void)const_cast<char**>(ccp);
  (void)const_cast<A&&>(A{});
  (void)reinterpret_cast<int>(i);
  (void)reinterpret_cast<E>(e0);
  (void)reinterpret_cast<long long>(ip);
  (void)reinterpret_cast<int*>(l);
  (void)reinterpret_cast<int*>(i);
  (void)reinterpret_cast<int*>(0);
  (void)reinterpret_cast<long>((int*)nullptr);
  (void)reinterpret_cast<char*>(ip);
  (void)reinterpret_cast<const char*>(cip);
  (void)reinterpret_cast<int*>(e0);
  (void)reinterpret_cast<Fn>(vp);
  (void)reinterpret_cast<void*>(fp);
  (void)reinterpret_cast<C*>(ap);
  (void)reinterpret_cast<int&>(a);
  (void)reinterpret_cast<const char&>(ca);
  (void)reinterpret_cast<int A::*>(mp);
  (void)static_cast<void*>(ip);
  (void)static_cast<const void*>(cip);
  (void)static_cast<int*>(vp);
  (void)static_cast<const int*>(cvp);
  (void)static_cast<B*>(ap);
  (void)static_cast<A*>(bp);
  (void)static_cast<const A*>(bp);
  (void)static_cast<int*>(np);
  (void)static_cast<int*>(0);
  (void)static_cast<bool>(ip);
  (void)static_cast<int>(e0);
  (void)static_cast<E>(i);
  (void)static_cast<S>(i);
  (void)static_cast<float>(i);
  (void)static_cast<void>(ip);
  (void)static_cast<A&&>(a);
  (void)dynamic_cast<B*>(bp);
  (void)dynamic_cast<A*>(bp);
  (void)dynamic_cast<Q*>(pp);
  (void)dynamic_cast<void*>(pp);
  (void)dynamic_cast<const Q*>(pp);
  (void)dynamic_cast<Q&>(*pp);
}
void arrays(int (&a)[3], const int (&ca)[3], int (&aa)[2][3], int* (&pa)[2]) {
  (void)const_cast<int(&)[3]>(ca);
  (void)const_cast<int(*)[3]>(&ca);
  (void)const_cast<int* const(&)[2]>(pa);
  (void)static_cast<const int(*)[3]>(&a);
  (void)static_cast<const int(*)[2][3]>(&aa);
  (void)static_cast<int(*)[]>(&a);
  (void)reinterpret_cast<const char(&)[12]>(ca);
}
template <class T> void dependent(T t, int i) {
  (void)const_cast<T*>(t);
  (void)reinterpret_cast<T>(i);
  (void)static_cast<T*>(t);
}
void bad(int i, float fl, int* ip, const int* cip, char* cp, const void* cvp, A* ap, A a, Fn fp, decltype(nullptr) np) {
  (void)const_cast<int>(i);                 // error
  (void)const_cast<A>(a);                   // error
  (void)const_cast<char*>(cip);             // error
  (void)const_cast<Fn>(fp);                 // error
  (void)const_cast<int*>(cp);               // error
  (void)const_cast<int&>(1);                // error
  (void)reinterpret_cast<float>(i);         // error
  (void)reinterpret_cast<A>(a);             // error
  (void)reinterpret_cast<long>(i);          // error
  (void)reinterpret_cast<int*>(cip);        // error
  (void)reinterpret_cast<char*>(cvp);       // error
  (void)reinterpret_cast<int*>(np);         // error
  (void)reinterpret_cast<int*>(fl);         // error
  (void)reinterpret_cast<void>(i);          // error
  (void)reinterpret_cast<int&>(1);          // error
  (void)static_cast<int>(ip);               // error
  (void)static_cast<int*>(i);               // error
  (void)static_cast<int*>(cp);              // error
  (void)static_cast<C*>(ap);                // error
  (void)static_cast<int*>(cvp);             // error
  (void)static_cast<char*>(cip);            // error
  (void)static_cast<A*>(&i);                // error
  (void)static_cast<S*>(&i);                // error
  (void)dynamic_cast<int*>(ip);             // error
  (void)dynamic_cast<B>(a);                 // error
}
void bad_arrays(const int (&ca)[3]) {
  (void)static_cast<int(*)[3]>(&ca);        // error
  (void)reinterpret_cast<char*>(&ca);       // error
}
