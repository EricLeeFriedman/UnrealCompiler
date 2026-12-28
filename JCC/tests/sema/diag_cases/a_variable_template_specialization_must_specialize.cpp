template <class T> bool a = false;
template <class T> bool a<T> = true; // error
template <class... T> bool p = false;
template <class... T> bool p<T...> = true; // error
template <class T, class U> bool two = false;
template <class T> bool two<T, int> = true;
template <class T, class U> bool two<U, T*> = true;
template <class T, class... U> bool p<T, U...> = true;
template <class T> concept Big = sizeof(T) > 1;
template <class T> bool c = false;
template <Big T> bool c<T> = true;
template <class T> bool d = false;
template <class T> requires Big<T> bool d<T> = true;
template <class T, class U> bool swapped = false;
template <class T, class U> bool swapped<U, T> = true; // error
template <class T, class U> bool swapped<U, T*> = true;
template <class T, class U> bool q = false;
template <class T, class U> requires (sizeof(T) > 1) bool q<U, T> = true; // error
template <class T, class U> struct S {};
template <class T, class U> struct S<U, T> {}; // error
template <int N, int M> struct V {};
template <int N, int M> struct V<M, N> {}; // error
template <class T, int N> struct Mix {};
template <int N, class T> struct Mix<T, N> {}; // error
template <class T, class U> struct Ok {};
template <class T, class U> struct Ok<U*, T> {};
template <class T> struct Ok<T, T*> {};
template <class T> requires (sizeof(T) > 1) struct Ok<T, T> {};
