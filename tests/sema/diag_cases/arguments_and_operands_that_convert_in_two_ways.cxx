// Calls and operators where an object is converted by two functions that are equally good, or where the constructors of two classes,
// one derived from the other or not, make the argument.
struct Numbers {
    operator int() const { return 1; }
    operator double() const { return 1; }
    bool operator=(bool) const { return true; }
    bool operator+=(bool) const { return true; }
    bool operator[](bool) const { return true; }
    bool operator()(bool) const { return true; }
    bool member(bool) const { return true; }
};
struct Whole {
    operator int() const { return 1; }
};
void take(bool);
bool operator-(const Numbers&, bool);

void operands(const Numbers& x, const Whole& whole) {
    take(x);  // error
    x = x;  // error
    x += x;  // error
    x[x];  // error
    x(x);  // error
    x.member(x);  // error
    x - x;  // error
    x += whole;
    x[whole];
    x(whole);
    x - whole;  // error
}

struct Base { Base(int); };
struct Derived : Base { Derived(int); };
struct Other { Other(int); };
struct Inherits : Base { using Base::Base; };

int related(const Derived&);
int related(Base&&);
int apart(const Other&);
int apart(Base&&);
char one(Base&&);
int one(const Base&);
int by_value(Derived);
int by_value(Base);
struct Left { int operator+=(const Derived&); };
int operator+=(Left&, Base&&);

void constructors(Left& left) {
    related(1);  // error
    apart(1);  // error
    char c = one(1);
    by_value(1);  // error
    left += 1;  // error
    related(Derived(1));
    by_value(Derived(1));
    left += Derived(1);
    (void)c;
}

// Templates neither of which can be deduced from the other: how their references are qualified does not matter then.
template <class T>
int templates(T&&, Whole);
template <class T>
int templates(const Numbers&, const T&);
void neither(const Numbers& numbers, const Whole& whole) {
    templates(numbers, whole);  // error
    templates(numbers, 1);
    templates(1, whole);
}
