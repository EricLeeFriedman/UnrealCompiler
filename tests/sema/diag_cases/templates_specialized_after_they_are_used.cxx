namespace var { template<class T> struct A {}; A<int> a; template<> struct A<int> {}; } // error
namespace field { template<class T> struct A {}; struct B { A<int> a; }; template<> struct A<int> {}; } // error
namespace array { template<class T> struct A {}; void g() { A<int> a[2]; } template<> struct A<int> {}; } // error
namespace base { template<class T> struct A {}; struct B : A<int> {}; template<> struct A<int> {}; } // error
namespace expl_inst { template<class T> struct A {}; template struct A<int>; template<> struct A<int> {}; } // error
namespace ok_ptr { template<class T> struct A {}; A<int>* a; void g(A<int>&); typedef A<int> B; template<> struct A<int> {}; A<int> c; }
namespace ok_extern { template<class T> struct A {}; extern A<int> a; template<> struct A<int> {}; }
namespace ok_param_decl { template<class T> struct A {}; void g(A<int>); A<int> h(); template<> struct A<int> {}; }
namespace ok_other { template<class T> struct A {}; A<char> a; template<> struct A<int> {}; A<int> b; }
namespace ok_partial_later { template<class T> struct A {}; A<int> a; template<class T> struct A<T*> {}; }
namespace ok_decl_first { template<class T> struct A {}; template<> struct A<int>; A<int>* p; template<> struct A<int> {}; A<int> a; }
namespace ok_inst_after { template<class T> struct A {}; template<> struct A<int> {}; template struct A<int>; struct B : A<int> {}; }
namespace ok_base_other { template<class T> struct A {}; struct B : A<char> {}; template<> struct A<int> {}; struct C : A<int> {}; }
namespace ok_crtp { template<class T> struct A {}; template<class T> struct W {}; struct B : W<A<int>> {}; template<> struct A<int> {}; }
namespace ok_extern_inst { template<class T> struct A {}; extern template struct A<int>; template struct A<int>; }
namespace x_sizeof { template<class T> struct A {}; int n = sizeof(A<int>); template<> struct A<int> {}; } // error
namespace x_member_v { template<class T> struct A { static const int v = 1; }; int n = A<int>::v; template<> struct A<int> { static const int v = 2; }; } // error
namespace x_static_call { template<class T> struct A { static void f(); }; void g() { A<int>::f(); } template<> struct A<int> { static void f(); }; } // error
namespace x_member_call_ref { template<class T> struct A { void f() {} }; void g(A<int>& a) { a.f(); } template<> struct A<int> { void f() {} }; } // error
namespace x_member_call_ptr { template<class T> struct A { int v; }; int g(A<int>* a) { return a->v; } template<> struct A<int> { int v; }; } // error
namespace x_new { template<class T> struct A {}; void g() { new A<int>; } template<> struct A<int> {}; } // error
namespace x_temp { template<class T> struct A {}; void g() { A<int>(); } template<> struct A<int> {}; } // error
namespace x_ok_in_template { template<class T> struct A { static const int v = 1; }; template<class T> int f() { return A<T>::v; } template<> struct A<int> { static const int v = 2; }; int n = f<int>(); }
namespace x_ok_spec_first { template<class T> struct A { static const int v = 1; void f(); }; template<> struct A<int> { static const int v = 2; void f() {} }; int n = A<int>::v + sizeof(A<int>); void g(A<int>& a) { a.f(); } }
namespace x_ok_other { template<class T> struct A { static const int v = 1; }; int n = A<char>::v; template<> struct A<int> {}; }
namespace x_ok_ptr_only { template<class T> struct A {}; A<int>* p; int n = sizeof(A<int>*); void g(A<int>* q) { p = q; } template<> struct A<int> {}; }
namespace x_ok_partial { template<class T> struct A { static const int v = 1; }; int n = A<int>::v; template<class T> struct A<T*> {}; }
namespace x_ok_dependent { template<class T> struct A { static const int v = 1; }; template<class T> struct B { int f() { return A<T>::v + A<int>::v; } }; }
namespace x_ok_member_spec { template<class T> struct A { static const int v; void f() {} }; template<> const int A<int>::v = 1; int n = A<int>::v; }
namespace x_ok_template_uses_later { template<class T> struct A { static const int v = 1; }; template<class T> struct B { int x = A<T>::v; }; template<> struct A<int> { static const int v = 2; }; B<int> b; }
namespace ok_in_class_later { struct S { template<int N> struct L { static void init(); }; template<> struct L<0> { static void init() { L<1>::init(); int n = sizeof(L<1>); } }; template<> struct L<1> { static void init() {} }; }; }
namespace ok_lambda_base { void g(int i) { auto l = [i] { return i; }; struct D : decltype(l) {}; auto m = [&](int) { return i; }; struct E : decltype(l), decltype(m) {}; } template<class T> struct A {}; template<> struct A<int> {}; }
