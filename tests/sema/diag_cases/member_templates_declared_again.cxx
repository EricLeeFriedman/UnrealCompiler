// Member templates declared again in their class, whose parameters may have other names.
struct X6{ template <class T> X6(T);
    template <class U> X6(U);  // error
};
struct X7{ template <class T> X7(const T*);
    template <class U> X7(const U*);  // error
    template <class U> X7(U*);
    template <int N> X7(int (&)[N]);
    template <unsigned N> X7(int (&)[N]);
    template <unsigned M> X7(int (&)[M]);  // error
};
struct X8{ template <class T> void m(T);
    template <class T> void m(T);  // error
    template <class T> void m(T) const;
    template <class T> static void n(T);
    template <class T, class U> void k(T, U);
    template <class T, class U> void k(U, T);
    template <class A, class B> void k(A, B);  // error
    template <class T> operator T();
    template <class T> operator T*();
    template <class T> friend void g(T);
    template <class T> int r(T);
    template <class T> long r(T);
    template <class T = int> int q();
    template <class T, class = int> int q();
    template <class T> int q();  // error
};
template <class T> struct Y { template <class U> void a(T,U);
    template <class V> void a(T,V);  // error
    template <class V> void a(T,V,int);
    template <class U> void b(U);
    template <class U> void c(U);
};
template <class T> template <class U> void Y<T>::b(U) {}
template <class T> template <class U> void Y<T>::c(U) {}
template <> template <class U> void Y<int>::c(U) {}
struct Z { template <class T> void f(T); struct In { template <class T> void f(T); }; template <class T> void g() requires (sizeof(T)>1);
    template <class T> void g() requires (sizeof(T)<=1); };
template <class T> void Z::f(T) {}
