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
namespace ok_lambda_base { void g(int i) { auto l = [i] { return i; }; struct D : decltype(l) {}; auto m = [&](int) { return i; }; struct E : decltype(l), decltype(m) {}; } template<class T> struct A {}; template<> struct A<int> {}; }
