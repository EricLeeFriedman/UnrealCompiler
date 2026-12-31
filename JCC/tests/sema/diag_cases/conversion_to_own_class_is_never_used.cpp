// A conversion function to its class or a base of it is never used, so its access does not matter [class.conv.fct].
template<class B> struct mixin {
private:
    operator B&() { return *static_cast<B*>(this); }
};
struct term : mixin<term> {};
term made() { return term(); }
void use(const term&);
void f() {
    term a;
    term b = a;
    term c = static_cast<term&&>(a);
    term d = made();
    use(a);
}
struct other {
private:
    operator int();
};
int g(other o) { return o; } // error
