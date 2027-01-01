// flags: --messages
// An object that no constructor of its class makes: each constructor that was looked at, with why not.
struct S {
    S(int a, int b);  // considered
    explicit S(const char* p);  // considered
    template <class T> S(T* a, T* b, T* c);  // considered
};
void f() {
    S a(1);  // error
    S b(1, "two");  // error
    S c{};  // error
    S d(1, 2);
}
