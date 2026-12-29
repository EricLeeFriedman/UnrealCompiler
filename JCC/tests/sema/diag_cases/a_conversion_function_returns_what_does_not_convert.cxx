// What a conversion function returns converts to the type it names.
struct D {};
struct A {
    operator int() { return "text"; }  // error
    operator D() { return nullptr; }  // error
    explicit operator bool() const { return "fine"; }
    operator const char*() const { return "text"; }
    operator long() const { return 1; }
};
