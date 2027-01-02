// An explicit instantiation needs a body to make.
template<class T> struct S { void foo(); };
template void S<int>::foo(); // error
extern template void S<long>::foo();
template<class T> struct U { void foo(); void bar() {} };
template<class T> void U<T>::foo() {}
template void U<int>::foo();
template void U<char>::bar();
template<class T> struct V { void foo(); };
template<> void V<int>::foo() {}
template<class T> struct W { void foo(); };
template void W<int>::foo();
template<class T> void W<T>::foo() {}

// (A specialization that is declared alone: defined elsewhere.)
template <class T> struct Elsewhere { void f(); };
template <> void Elsewhere<int>::f();
template void Elsewhere<int>::f();
