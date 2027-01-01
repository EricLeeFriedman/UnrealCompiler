// A class made of several lambdas: only the body of the one a call chooses is read with the call's types.
template <class... Fs> struct Overloaded : Fs... { using Fs::operator()...; };
template <class... Fs> Overloaded(Fs...) -> Overloaded<Fs...>;
struct Foo { int foo() { return 1; } };
struct Bar { int bar() { return 2; } };
int run() {
    auto o = Overloaded{[](Foo x) { return x.foo(); }, [](auto x) { return x.bar(); }};
    return o(Foo{}) + o(Bar{});
}
void wrong() {
    auto o = Overloaded{[](Foo x) { return x.foo(); }, [](auto x) { x.bar(); }}; // error
    o(Foo{});
    o(7);
}
