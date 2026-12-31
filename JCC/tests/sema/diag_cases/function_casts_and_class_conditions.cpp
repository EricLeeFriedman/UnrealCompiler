// A static_cast picks a function only where one has the type asked, and a class is a condition only with a conversion to bool.
void set_value(int);
void set_value(float);
void on_event(int);
void on_noexcept(int) noexcept;

struct Handler {
    void on_hit(int);
    void on_hit(float);
    void on_end() const;
};
struct Derived : Handler {};

template <class T> void generic(T);

void casts() {
    (void)static_cast<void (*)(int)>(set_value);
    (void)static_cast<void (*)(float)>(&set_value);
    (void)static_cast<void (*)(double)>(set_value);  // error
    (void)static_cast<void (*)(int)>(on_event);
    (void)static_cast<void (*)(double)>(on_event);   // error
    (void)static_cast<void (*)(double)>(&on_event);  // error
    (void)static_cast<void (*)(int)>(on_noexcept);
    (void)static_cast<void (*)(int) noexcept>(on_event);  // error
    (void)static_cast<void (Handler::*)(int)>(&Handler::on_hit);
    (void)static_cast<void (Derived::*)(float)>(&Handler::on_hit);
    (void)static_cast<void (Handler::*)(double)>(&Handler::on_hit);  // error
    (void)static_cast<void (Handler::*)() const>(&Handler::on_end);
    (void)static_cast<void (*)(int)>(generic);
    (void)static_cast<void (*)(double)>(&generic<double>);
    (void)reinterpret_cast<void*>(set_value);  // error
    (void)reinterpret_cast<void*>(on_event);
    (void)reinterpret_cast<void*>(&generic<int>);
}

struct Plain {};
struct Flag {
    explicit constexpr operator bool() const { return true; }
};
struct Number {
    constexpr operator int() const { return 1; }
};
struct Both {
    operator int();
    operator float();
};

static_assert(Flag{});
static_assert(Number{});
static_assert(Plain{});  // error

void conditions(Plain plain, Flag flag, Number number, int* pointer, Both both) {
    if (Flag a = flag) {}
    while (Number b = number) { break; }
    for (; int* c = pointer;) { break; }
    switch (Number d = number) {}
    if (Plain e = plain) {}        // error
    while (Plain f = plain) {}     // error
    for (; Plain g = plain;) {}    // error
    switch (Plain h = plain) {}    // error
    static_assert(Both(), "");     // error
}
