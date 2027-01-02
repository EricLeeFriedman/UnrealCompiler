template<class S> struct D { static int CreateLambda(int) { return 0; } };
template<class S> struct Holder { typedef D<S> FDelegate; };
struct M : Holder<void()> {};
typedef Holder<int> M2;
int a() { return M::FDelegate::CreateaLmbda(1); }  // error
int b() { return M2::FDelegate::CreateaLmbda(1); }  // error
int c() { return M::FDelegate::CreateLambda(1) + M2::FDelegate::CreateLambda(2); }
template<class T> struct P { static int x; };
template<> struct P<int> { static int only; };
template<class T> struct P<T*> { static int pointer; };
template<class T> struct B { static int b; };
template<class T> struct Q : B<T> {};
template<class T> struct R : T {};
struct Base { static int r; };
struct Names {
  typedef P<int> I;
  typedef P<char> C;
  typedef P<int*> S;
  typedef Q<int> V;
  typedef R<Base> W;
};
int d() { return Names::I::only + Names::C::x + Names::S::pointer + Names::V::b + Names::W::r; }
