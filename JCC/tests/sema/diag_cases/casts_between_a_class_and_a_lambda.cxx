// Between a class and a lambda's closure it derives from, both ways; no other pair of them.
int main() {
    auto l = [] {};
    using L = decltype(l);
    struct A : L {};
    struct B {};
    B b;
    A a{l};
    (void)static_cast<L*>(&a);
    (void)static_cast<A*>(static_cast<L*>(&a));
    (void)static_cast<L*>(&b);  // error
    (void)static_cast<B*>(&l);  // error
}
