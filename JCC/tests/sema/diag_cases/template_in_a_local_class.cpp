void f() {
    struct Foo {
        template <typename> struct Bar {};  // error
        template <typename> void baz() {}   // error
        template <typename T> static T grault;  // error
        int ok;
    };
}

struct Outer {
    template <typename> void fine() {}
};
