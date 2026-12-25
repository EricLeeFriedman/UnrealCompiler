// flags: -Wunused-result
// An assignment called by its name that the class is given has no declaration: its result may be thrown away, whatever function has the
// number that its class's type has.
[[nodiscard]] int f00(); [[nodiscard]] int f01(); [[nodiscard]] int f02(); [[nodiscard]] int f03(); [[nodiscard]] int f04(); [[nodiscard]] int f05(); [[nodiscard]] int f06(); [[nodiscard]] int f07(); [[nodiscard]] int f08(); [[nodiscard]] int f09();
[[nodiscard]] int f10(); [[nodiscard]] int f11(); [[nodiscard]] int f12(); [[nodiscard]] int f13(); [[nodiscard]] int f14(); [[nodiscard]] int f15(); [[nodiscard]] int f16(); [[nodiscard]] int f17(); [[nodiscard]] int f18(); [[nodiscard]] int f19();
[[nodiscard]] int f20(); [[nodiscard]] int f21(); [[nodiscard]] int f22(); [[nodiscard]] int f23(); [[nodiscard]] int f24(); [[nodiscard]] int f25(); [[nodiscard]] int f26(); [[nodiscard]] int f27(); [[nodiscard]] int f28(); [[nodiscard]] int f29();
[[nodiscard]] int f30(); [[nodiscard]] int f31(); [[nodiscard]] int f32(); [[nodiscard]] int f33(); [[nodiscard]] int f34(); [[nodiscard]] int f35(); [[nodiscard]] int f36(); [[nodiscard]] int f37(); [[nodiscard]] int f38(); [[nodiscard]] int f39();
[[nodiscard]] int f40(); [[nodiscard]] int f41(); [[nodiscard]] int f42(); [[nodiscard]] int f43(); [[nodiscard]] int f44(); [[nodiscard]] int f45(); [[nodiscard]] int f46(); [[nodiscard]] int f47(); [[nodiscard]] int f48(); [[nodiscard]] int f49();
[[nodiscard]] int f50(); [[nodiscard]] int f51(); [[nodiscard]] int f52(); [[nodiscard]] int f53(); [[nodiscard]] int f54(); [[nodiscard]] int f55(); [[nodiscard]] int f56(); [[nodiscard]] int f57(); [[nodiscard]] int f58(); [[nodiscard]] int f59();
[[nodiscard]] int f60(); [[nodiscard]] int f61(); [[nodiscard]] int f62(); [[nodiscard]] int f63(); [[nodiscard]] int f64(); [[nodiscard]] int f65(); [[nodiscard]] int f66(); [[nodiscard]] int f67(); [[nodiscard]] int f68(); [[nodiscard]] int f69();
[[nodiscard]] int f70(); [[nodiscard]] int f71(); [[nodiscard]] int f72(); [[nodiscard]] int f73(); [[nodiscard]] int f74(); [[nodiscard]] int f75(); [[nodiscard]] int f76(); [[nodiscard]] int f77(); [[nodiscard]] int f78(); [[nodiscard]] int f79();
[[nodiscard]] int f80(); [[nodiscard]] int f81(); [[nodiscard]] int f82(); [[nodiscard]] int f83(); [[nodiscard]] int f84(); [[nodiscard]] int f85(); [[nodiscard]] int f86(); [[nodiscard]] int f87(); [[nodiscard]] int f88(); [[nodiscard]] int f89();
[[nodiscard]] int f90(); [[nodiscard]] int f91(); [[nodiscard]] int f92(); [[nodiscard]] int f93(); [[nodiscard]] int f94(); [[nodiscard]] int f95(); [[nodiscard]] int f96(); [[nodiscard]] int f97(); [[nodiscard]] int f98(); [[nodiscard]] int f99();
[[nodiscard]] int f100(); [[nodiscard]] int f101(); [[nodiscard]] int f102(); [[nodiscard]] int f103(); [[nodiscard]] int f104(); [[nodiscard]] int f105(); [[nodiscard]] int f106(); [[nodiscard]] int f107(); [[nodiscard]] int f108(); [[nodiscard]] int f109();
[[nodiscard]] int f110(); [[nodiscard]] int f111(); [[nodiscard]] int f112(); [[nodiscard]] int f113(); [[nodiscard]] int f114(); [[nodiscard]] int f115(); [[nodiscard]] int f116(); [[nodiscard]] int f117(); [[nodiscard]] int f118(); [[nodiscard]] int f119();
struct Ref {
    int a;
    int b;
    Ref() : a(0), b(0) {}
    void reset() { operator=(Ref()); }
    void take(const Ref& o) { operator=(o); }
};
struct Derived : Ref {
    Derived& operator=(const Derived& o) {
        Ref::operator=(o);
        return *this;
    }
};
void use(Ref& x) {
    x.operator=(Ref());
    x.reset();
}
