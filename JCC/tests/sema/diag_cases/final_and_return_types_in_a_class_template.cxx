// Overriding a "final" function, or with another return type, from a class template with a plain base.
struct B { virtual void Tick(float) final {} virtual long Get() { return 0; } virtual B* Self() { return this; } virtual ~B() = default; };
template <class T> struct D : B {
    void Tick(float) override {} // error
};
D<int> d;
template <class T> struct E : B {
    int Get() override { return 0; } // error
};
E<int> e;
template <class T> struct F : T {
    long Get() override { return 0; }
    F* Self() override { return this; }
};
F<B> f;
