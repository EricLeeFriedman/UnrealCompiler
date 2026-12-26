// Constructors that are deleted, called in every way an object is made, implicit conversions among them, and a list in braces
// given to a constructor's "...".
struct Number { Number(int) {} };
struct Deleted {
    Deleted(int*) {}
    Deleted(const Number&) {}
    Deleted(int) = delete;
    Deleted(int (&)[2]) = delete;
};
struct Any { Any(...) {} };
struct Rest { Rest(int, ...) {} Rest(char*) {} };

void take(Deleted);
void refer(const Deleted&);
struct Taker { void member(Deleted) {} Taker(Deleted, int) {} };

struct Parts {
    Deleted written = 1;  // error
    Deleted braces{1};  // error
    Deleted fine = nullptr;
};
struct Members {
    Deleted a;
    Members() : a{1} {}  // error
    Members(int) : a(1) {}  // error
    Members(char) : a({1}) {}  // error
    Members(long) : a{nullptr} {}
    Members(float) : a(Number(1)) {}
};
struct Derived : Any {
    Derived() : Any({1}, 2) {}  // error
    Derived(int) : Any{1, 2} {}
};
struct Aggregate { int number; Deleted held; };

Deleted returned() { return 1; }  // error
Deleted returned_list() { return {1}; }  // error
Deleted at_namespace_scope = 1;  // error

void f(Taker& taker, int (&two)[2], const Number& number) {
    take(1);  // error
    take({1});  // error
    take(nullptr);
    take(number);
    refer(1);  // error
    refer({1});  // error
    taker.member(1);  // error
    taker.member({nullptr});
    Taker made(1, 2);  // error
    Taker made_well(nullptr, 2);
    Deleted by_reference(two);  // error
    const Deleted& bound = 1;  // error
    Deleted&& moved = 1;  // error
    const Deleted& bound_well = nullptr;
    Deleted elements[2] = {nullptr,
                           1};  // error
    Aggregate parts = {1,
                       2};  // error
    Aggregate parts_well = {1, nullptr};
    (void)static_cast<Deleted>(1);  // error
    (void)(Deleted)1;  // error
    (void)new Deleted(1);  // error
}

void ellipsis() {
    Any one({1}, 2);  // error
    Any two{{1}, 2};  // error
    Any three(1, 2);
    (void)Any({1}, 2);  // error
    (void)new Any({1}, 2);  // error
    Rest four(1, {1});  // error
    Rest five{1, 2, 3};
    Rest six({1}, 2);
}
