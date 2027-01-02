template<class T> struct TArray { T* p; void f(); void g(TArray&); };
struct S { void d(int& X); static int c(int); void e(TArray<int>&); };
void S::d(TArray& X) {}  // error
TArray S::c(int) { return 0; }  // error
void S::e(TArray<int>& X) {}
template<class T> void TArray<T>::g(TArray& X) {}
template<> void TArray<int>::f() { TArray* a = this; (void)a; }
struct W : TArray<int> { void k(int); };
void W::k(int) { TArray* t = this; (void)t; }
