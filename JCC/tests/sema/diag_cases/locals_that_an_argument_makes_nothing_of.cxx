// What a function made from a template declares in its blocks, where the template's argument makes no type or no constant of it.
struct Variable { static int n; };
struct Constant { static const int n = 3; };
template <class T> struct Is { static constexpr bool nothing = false; };
template <> struct Is<void> { static constexpr bool nothing = true; };
template <int N> struct Number {};
template <class T> void object() { T a; } // error
template <class T> void array() { T a[2]; } // error
template <class T> void pointer() { T* p = 0; } // error
template <class T> void function() { void (*p)(T) = 0; } // error
template <class T> void loop() { for (T a = 0; ; ) break; } // error
template <class T> void alias() { using R = T&; } // error
template <class T> void member() { struct S { T m; }; } // error
template <class T> void reference() { struct S { T& m; }; } // error
template <class T> void value() { constexpr int c = T::n; } // error
template <class T> void enumerator() { enum { c = T::n }; } // error
template <class T> void argument() { Number<T::n> a; } // error
template <class T> int label(int x) {
    switch (x) {
        case T::n: return 1; // error
        default: return 0;
    }
}
template <class T> int runtime() {
    int a = T::n;
    const int b = T::n;
    static const int c = T::n;
    return a + b + c;
}
template <class T> void guarded() {
    if constexpr (!Is<T>::nothing) {
        T a = 0;
        T& b = a;
        T c[2] = {a, b};
    }
    using P = T*;
    P p = nullptr;
}
template <class T> void all() {
    object<T>();
    array<T>();
    function<T>();
    loop<T>();
    alias<T>();
    member<T>();
    reference<T>();
    guarded<T>();
}
template <class T> void constants() {
    value<T>();
    enumerator<T>();
    argument<T>();
    label<T>(1);
    runtime<T>();
}
void use() {
    all<int>();
    all<void>();
    pointer<int>();
    pointer<int&>();
    constants<Constant>();
    constants<Variable>();
}
