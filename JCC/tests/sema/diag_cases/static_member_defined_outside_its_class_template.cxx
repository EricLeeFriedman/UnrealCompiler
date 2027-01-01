// The definition of a class template's static member is made where the member is used, and what is wrong there is said then.
struct N {};
struct D { D(int); };
template <class T> struct X { static T value; };
template <class T> T X<T>::value = 17; // error
void* reads() { return &X<N>::value; }
template <class T> struct Y { static T m; };
template <class T> T Y<T>::m; // error
D* makes() { return &Y<D>::m; }
// (Not where nothing needs the member, or the program says the member of this instance itself.)
template <class T> struct Q { static T m; static int n; static const int c = 3; };
template <class T> T Q<T>::m;
template <class T> int Q<T>::n = sizeof(T);
template <class T> const int Q<T>::c;
template <> D Q<D>::m;
struct E { E(); E(int); int x; };
int uses() { return Q<int>::n + Q<int>::c + static_cast<int>(sizeof(Q<N>::m)) + (&Q<E>::m != nullptr) + Q<int>::m + Q<D>::c; }
template <class T> struct P { static T s; };
template <class T> T P<T>::s = T();
int values() { return P<int>::s + P<E>::s.x; }
template <class T> struct R { static T m; };
template <class T> T R<T>::m = 1;
extern template struct R<int*>;
int* other_file() { return R<int*>::m; }
