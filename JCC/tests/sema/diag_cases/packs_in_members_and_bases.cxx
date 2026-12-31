// A parameter pack named in a declaration is expanded there.
template<class... T> struct Alias { typedef T* p; };            // error
template<class... T> struct Base : public T {};                 // error
template<class... T> struct Member { void m(T); };              // error
template<class... T> struct Fine : public T... {
    typedef void (*call)(T...);
    static const int n = sizeof...(T);
    void m(T...);
};
