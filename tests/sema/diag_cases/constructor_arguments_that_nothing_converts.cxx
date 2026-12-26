// Arguments of a class whose conversion functions give the constructors nothing they take, or give it in two ways; and values that
// narrow in braces, the results of conversion functions among them.
struct Value { Value(int) {} };
struct ToValue { operator Value() const { return 1; } };
struct ToNumbers { operator int() const { return 1; } operator double() const { return 1; } };
struct ToInt { operator int() const { return 1; } };
struct ToConstant { constexpr operator int() const { return 1; } };

struct Pointer { Pointer(const void*) {} };
struct Explicit { explicit Explicit(const void*) {} };
struct Character { Character(char) {} };
struct TakesValue { TakesValue(const Value&) {} };
struct FromPart;
struct ToFromPart { operator FromPart() const; };
struct FromPart { FromPart(const char*) {} };
struct Floating { Floating(float) {} };
struct Boolean { Boolean(bool) {} };
struct Two { Two(int*, double) {} };

extern long long number;

struct Members {
    Pointer pointer = ToValue();  // error
    TakesValue value = Value(1);
};
struct Narrowed {
    Floating held;
    int count;
    Narrowed() : held{number}, count{1} {}  // error
    Narrowed(int) : held(1.5f), count{number} {}  // error
    Narrowed(char) : held(1.5f), count{1, 2} {}  // error
    Narrowed(long) : held{1.5f}, count{} {}
};
struct Derived : Floating {
    Derived() : Floating{number} {}  // error
    Derived(int) : Floating(number) {}
};

void f(const ToValue& to_value, const ToNumbers& to_numbers, const ToInt& to_int, const ToFromPart& to_from_part) {
    Pointer a(to_value);  // error
    Pointer b{to_value};  // error
    Explicit c(to_value);  // error
    (void)Pointer(to_value);  // error
    (void)new Pointer(to_value);  // error
    TakesValue d(to_value);
    FromPart e(to_from_part);
    Character g(to_numbers);  // error
    (void)static_cast<Character>(to_numbers);  // error
    (void)(Character)to_numbers;  // error
    Character h(to_int);
    Boolean i{to_int};  // error
    Boolean j = {to_int};  // error
    Boolean k(to_int);
    Boolean l{ToConstant()};
    Two m{nullptr, to_int};  // error
    Two n({nullptr, to_int});  // error
    Two o(nullptr, to_int);
    float p{to_int};  // error
    (void)a, (void)b, (void)p;
}

void functions() {
    static int none();  // error
    extern int fine();
    int fine_too();
}
