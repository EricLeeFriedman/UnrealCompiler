struct A {
    friend class B {};  // error
    friend class C;
};
