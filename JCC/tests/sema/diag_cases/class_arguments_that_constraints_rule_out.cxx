// The arguments of a class template are deduced from an initializer, by its constructors and its guides. Where the class's own
// constraints refuse what is deduced, or the guide names no type with it, nothing is deduced.
template <class T>
concept Big = sizeof(T) > 100;

struct Small {};
struct Large {
    char of[200];
};

template <class T>
    requires Big<T>
struct ByClause {
    explicit ByClause(T);
};

template <Big T>
struct ByParameter {
    explicit ByParameter(T);
};
template <class T>
ByParameter(T&&) -> ByParameter<T>;

template <class T>
struct Free {
    explicit Free(T);
};

void uses(Small s, Large& l) {
    ByClause a(s);  // error
    ByClause b(Large{});
    ByParameter c(s);  // error
    ByParameter d(Large{});
    Free e(s);
    Free f(l);
}
