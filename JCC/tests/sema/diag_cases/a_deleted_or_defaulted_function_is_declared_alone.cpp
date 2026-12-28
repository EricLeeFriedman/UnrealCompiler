int f() = delete, g; // error
int o, p() = delete; // error
struct S {
    void a() = delete, b(); // error
};
struct Fine {
    Fine() = default;
    Fine& operator=(const Fine&) = delete;
    virtual void v() = 0, w() = 0;
};
template <class T, class U> struct A { A(); };
template <class T, class U> A<T, U>::A() = default;
