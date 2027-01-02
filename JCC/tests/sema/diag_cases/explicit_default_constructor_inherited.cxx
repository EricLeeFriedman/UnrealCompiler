// "{}" of a class that inherits an explicit default constructor: it has one of its own for it, which is not explicit.
struct Base {
    template <class... P>
    Base(const P&...);
    explicit Base();
};
struct Own {
    explicit Own();
    Own(int, int);
};
struct Inherits : Base {
    using Base::Base;
    Inherits(int, int);
};
struct Plain : Own {
    using Own::Own;
    Plain(const char*);
};
struct Holds {
    int n;
    Plain p;
};
struct HoldsOwn {
    int n;
    Own p;
};
void take(Inherits);
void take_plain(Plain);
void take_own(Own);

Inherits returned() { return {}; }

void f() {
    take({});
    take_plain({});
    Inherits a = {};
    Plain b = {};
    Holds c = {1};
    Own d{};
    take_own({});   // error
    Own e = {};     // error
    HoldsOwn g = {1};  // error
}
