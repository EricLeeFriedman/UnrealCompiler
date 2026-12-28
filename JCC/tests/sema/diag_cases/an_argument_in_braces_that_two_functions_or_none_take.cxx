// What clang rejects of an argument written in braces.
namespace std {
template <class E>
struct initializer_list {
    const E* a;
    decltype(sizeof 0) n;
};
}  // namespace std

struct Number {
    operator int() const;
};
struct Explicit {
    explicit Explicit(std::initializer_list<int>);
};
struct ExplicitList {
    explicit ExplicitList(std::initializer_list<int>);
    ExplicitList(int);
};
struct Base {
    Base(std::initializer_list<int>);
};
struct Aggregate : Base {};

struct Self {
    Self(const Self&);
    explicit Self(std::initializer_list<int>);
};
struct GivesReference {
    operator Self&() const;
};
struct GivesValue {
    operator Self() const;
};
void by_self(Self&&);
void by_self_value(Self);

void only_explicit(Explicit);
void either(int);
void either(ExplicitList);
void aggregate(Aggregate);
void aggregate(long);
void number(int);

void valid(Number n, GivesReference r, GivesValue v) {
    by_self({r});
    by_self_value({r});
    by_self({v});
    by_self_value({v});
    either(1);
    number({n});
}

void wrong(Number n) {
    only_explicit({n});     // error
    aggregate({1, 2, 3});   // error
}
