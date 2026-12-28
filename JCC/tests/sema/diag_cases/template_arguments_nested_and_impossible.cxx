template<class T, class U> struct P {};
template<class> struct X { static const int v = 1; };
template<class T> using Id = T;
int TakeText(char*);
int A = X<P<int>>::v;  // error
int B = sizeof(X<P<int>>);  // error
X<Id<int()>()> C;  // error
X<Id<int[2]>()> D;  // error
X<Id<int&>[3]> E;  // error
X<Id<int&>*> F;  // error
int G = sizeof(TakeText(1.5));  // error
X<Id<int&>> H;
X<Id<int[2]>> I;
X<Id<int()>*> J;
int K = X<P<int, int>>::v;
int L = sizeof(TakeText(nullptr));
