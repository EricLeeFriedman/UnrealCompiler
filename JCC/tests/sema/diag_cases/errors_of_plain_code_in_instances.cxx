// What is an error in plain code is one in the body of a template's instance: also of one made by name, and in destructors and virtual functions.
struct NoCopy { NoCopy(); NoCopy(const NoCopy&) = delete; NoCopy(NoCopy&&); NoCopy& operator=(const NoCopy&) = delete; };
struct NoMoveNoCopy { NoMoveNoCopy(); NoMoveNoCopy(const NoMoveNoCopy&) = delete; };
struct Two { Two(int, int); };
struct Plain { int a; void f(); int none(); };
struct Poly { virtual ~Poly(); };
struct Der : Poly { };
struct Priv { private: int hidden; ~Priv(); };
template <class T> void copy_local(T& t) { T u = t; } // error
template void copy_local(NoCopy&);
template <class T> void copy_paren(T& t) { T u(t); } // error
template void copy_paren(NoCopy&);
template <class T> void copy_brace(T& t) { T u{t}; } // error
template void copy_brace(NoCopy&);
template <class T> void copy_auto(T& t) { auto u = t; } // error
template void copy_auto(NoCopy&);
template <class T> struct Holder { T t; T get() const { return t; } T& ref() { return t; } T get2() { return this->t; } }; // error
int use1() { Holder<NoCopy> h; h.get(); return 0; }
int use1b() { Holder<NoCopy> h; h.get2(); return 0; }
template <class T> T* make3() { return new T(1, 2, 3); } // error
template Two* make3<Two>();
template <class T> T* make0() { return new T; } // error
template Two* make0<Two>();
template <class T> T* make1(int x) { return new T(x); } // error
template Two* make1<Two>(int);
template <class T> void arr(T t) { int a[3] = t; } // error
template void arr(int);
template <class T> int stat() { return T::a; } // error
template int stat<Plain>();
template <class T> void stat2() { T::a = 1; } // error
template void stat2<Plain>();
template <class T> void stat3() { T::f(); } // error
template void stat3<Plain>();
template <class T> Der* dyn(T* p) { return dynamic_cast<Der*>(p); } // error
template Der* dyn(Plain*);
template <class T> void from1() { T t = 1; } // error
template void from1<Plain>();
template <class T> void from1p() { T t(1); } // error
template void from1p<Two>();
template <class T> void from0() { T t; } // error
template void from0<Two>();
template <class T> void onptr(T t) { t.f(); } // error
template void onptr(Plain*);
template <class T> void onobj(T t) { t->f(); } // error
template void onobj(Plain);
template <class T> struct Uncalled { virtual void v() { T t = 1; } }; // error
Uncalled<Plain> uncalled;
template <class T> struct Dtor { ~Dtor() { T t = 1; } }; // error
void use2() { Dtor<Plain> d; }
template <class T> struct Expl { void m() { T t = 1; } void n() { t.none; } T t; }; // error
template struct Expl<Plain>;
template <class T> void thr2(T& t) { throw t; } // error
template void thr2(NoMoveNoCopy&);
template <class T> void bind(T& x) { auto [a] = x; } // error
template void bind(Priv&);
template <class T> void callv(T f) { int x = f(); } // error
template void callv(void (*)());
template <class T> void ty() { typename T::a y; } // error
template void ty<Plain>();
template <class T> T retv() { return {}; } // error
template void retv<void>();
template <class T> void del(T* p) { delete p; } // error
template void del(Priv*);
template <class T> void byval(T t); 
template <class T> void pass(T& t) { byval<T>(t); } // error
template void pass(NoCopy&);
template <class T> void asg(T& t, T& u) { t = u; } // error
template void asg(NoCopy&, NoCopy&);
template <class T> void cap(T& t) { auto l = [t] {}; } // error
template void cap(NoCopy&);
template <class T> struct Member { T a; Member(const T& x) : a(x) {} }; // error
void use3(NoCopy& n) { Member<NoCopy> m(n); }
template <class T> struct Member2 { T a; Member2() {} }; // error
void use4() { Member2<Two> m; }
template <class T> void condi(T t) { t ? 1 : 2; } // error
template void condi(Plain);

// Instances that do the same with what allows it.
struct Copied { Copied(); Copied(const Copied&); static int a; int b; ~Copied(); virtual void v(); };
template <class T> struct Plainly { virtual ~Plainly() { T t = u; } virtual void v() { T w(u); } T u; Plainly(const T& x) : u(x) {} };
void use5(Copied& c) { Plainly<Copied> p(c); }
template <class T> int most(T& t) { auto l = [t] {}; auto m = [&t] {}; byval<T>(t); T::a = 2; if (T::a > 7) throw t; return T::a; }
template int most(Copied&);
// The parts of a class whose destructor is written elsewhere are ended there.
struct Later;
template <class T> struct Owner { T* p; ~Owner() { delete p; } };
struct Elsewhere { Owner<Later> o; ~Elsewhere(); Elsewhere(); };
void use6() { Elsewhere e; }
template <class T> struct Unused { void never() { T t = 1; } T* p; };
void use7() { Unused<Plain> u; }
// A union with an initializer makes that member alone.
struct Needs { explicit Needs(int&); };
template <class T> struct Either { Either() = default; int kind = 0; union { int none = 0; T some; }; };
void use8() { Either<Needs> e; }
// Of several destructors, the one whose requires-clause holds is the one that is used.
void ends(int);
template <class T> struct Two_ends {
    T t;
    ~Two_ends() requires(sizeof(T) == 1) { ends(t); }
    ~Two_ends() requires(sizeof(T) != 1) { ends(t, t); } // error
};
template <class T> struct One_end {
    T t;
    ~One_end() requires(sizeof(T) == 1) { ends(t, t); }
    ~One_end() requires(sizeof(T) != 1) { ends(t); }
};
void use9() { Two_ends<int> a{1}; One_end<int> b{1}; }
// The variable of a range-based for is made from the elements.
struct Pure { virtual void f() = 0; };
template <class T> struct Shared { T* p; Shared() : p(new T()) {} Shared(const Shared& s) : p(s.p) {} };
template <class T> struct Many { Shared<T>* begin(); Shared<T>* end(); };
template <class T> void each(Many<T>& m) { for (Shared<T> one : m) one.p->f(); }
template void each(Many<Pure>&);
