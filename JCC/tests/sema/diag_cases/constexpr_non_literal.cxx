// A constexpr variable has a literal type, and an array whose length is not a constant takes no initializer.
struct Runtime {
    Runtime();
};
struct Named {
    Named(int);
};
struct Holds {
    Runtime member;
};
struct Plain {
    int x;
};
struct Made {
    constexpr Made() {}
    int x = 0;
};
struct Made1 {
    constexpr Made1(int v) : x(v) {}
    int x;
};

constexpr Plain plain{1};
constexpr Made made;
constexpr Made1 made1(2);
constexpr Runtime runtime{};  // error
constexpr Named named(1);     // error
constexpr Holds holds{};      // error
struct Owner {
    static constexpr Plain plain{1};
    static constexpr Runtime runtime{};  // error
};
void locals() {
    constexpr Made1 ok(3);
    constexpr Runtime bad;  // error
}

void lengths(int n) {
    int a[n];
    int b[n] = {};  // error
}

constexpr Plain by_value(Plain p) { return p; }
constexpr void by_reference(const Runtime&);
constexpr void by_pointer(Runtime*);
template <class T> constexpr T passed(T t) { return t; }
constexpr Runtime returned();  // (said only where the function is defined)
constexpr void taken(Runtime value);
constexpr Runtime given() { return Runtime(); }           // error
constexpr void took(Runtime value) {}                     // error
constexpr int second(int, Named n) { return 1; }          // error
struct Member { constexpr int size(Named n) { return 1; } };  // error
