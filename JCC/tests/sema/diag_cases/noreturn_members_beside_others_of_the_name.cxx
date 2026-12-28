// "[[noreturn]]" on one of a class's constructors or overloads, which declares none of the others again.
template <class T>
struct Adapter {
    T stored;
    explicit Adapter(T&& v) : stored(static_cast<T&&>(v)) {}
    [[noreturn]] Adapter(const Adapter& o) : stored(static_cast<T&&>(o.stored)) { throw 1; }
    Adapter(Adapter&& o) = default;
};
template <class T>
struct Members {
    void f(T);
    [[noreturn]] void f();
    void h();
    void k();
    ~Members();
};
template <class T>
[[noreturn]] void Members<T>::h() {  // error
    throw 1;
}
template <class T>
void Members<T>::k() {}
struct Plain {
    Plain(int);
    [[noreturn]] Plain(const Plain&);
    Plain();
    void h();
};
[[noreturn]] Plain::Plain() { throw 1; }  // error
[[noreturn]] void Plain::h() { throw 1; }  // error

void use() {
    Adapter<int> a(1);
    Adapter<int> b(static_cast<Adapter<int>&&>(a));
}
