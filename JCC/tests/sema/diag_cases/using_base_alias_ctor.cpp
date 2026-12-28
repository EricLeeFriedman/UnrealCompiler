// "using Base::Base;" names the base's constructors, whatever Base is an alias of.
template <class T> struct TestBase {
    TestBase(int); // plain-data-ok: the case is about constructors
};
struct Derived : TestBase<Derived> {
    using Base = TestBase<Derived>;
    using Base::Base;
};
