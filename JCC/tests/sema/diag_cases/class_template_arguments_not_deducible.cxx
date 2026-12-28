// A class template named without arguments is an error where every deduction guide, written for it or made from its
// constructors, certainly refuses the arguments, [over.match.class.deduct].
template <typename T> struct Pair {
    T first, second;
};
Pair pair{1, 2};
Pair mixed{1, 2.0};     // error: T is int and double
Pair three{1, 2, 3};    // error: two fields
void in_a_body() {
    auto a = Pair{1, 2};
    auto b = Pair{1, 2.5};  // error
}

template <typename T> struct Same {
    Same(T, T);
};
Same same(1, 2);
Same not_same(1, 2.0);  // error

// (The class's own T&& is no forwarding reference; a written guide's is, from where it is declared.)
template <typename T> struct Rvalue {
    Rvalue(T&&);
};
int number;
Rvalue temporary = 0;
Rvalue lvalue = number;  // error
template <typename T> Rvalue(T&&) -> Rvalue<T>;
Rvalue guided = number;

template <typename T> struct Untold {
    template <int N> Untold(T);
};
Untold untold(1);  // error: nothing tells N
template <typename T> struct Told {
    template <int N = 3> Told(T);
};
Told told(1);

template <typename T> struct FromPointer {
    FromPointer(T*);
};
FromPointer from_pointer(&number);
FromPointer from_value(number);  // error

template <typename T, typename U = int> struct Two {
    Two(T, U = 0);
};
Two two(1);
Two two_of_two(1, 2.0);

template <typename... T> struct Variant {
    template <int> Variant();
};
template <int> using Alias = Variant<>;
Alias alias;  // error: nothing tells its int
template <typename T> using PairAlias = Pair<T>;
PairAlias pair_alias{1, 2};

// Only what is certain: a base's constructors, a copy of a derived class, a template not yet instantiated.
template <typename T> struct Base {
    Base(T);
};
struct Derived : Base<int> {
    Derived();
};
Derived derived;
Base copy = derived;
template <typename T> struct Aggregate : Base<T> {
    T more;
};
template <typename T> void in_a_template(T t) {
    Pair p{t, 1};
}
void instantiate() { in_a_template(1); }
// A constructor with "..." takes more arguments than it has parameters.
template <typename T> struct Variadic {
    Variadic(T, ...);
};
Variadic variadic(1.0, 2, 3);
Variadic only_one(1);

// A parameter that is the class's own name, given an object of the class, and an argument that is a list in braces: not judged.
template <class T> struct TypeOf { typedef T type; };
template <class T> struct Allocator { Allocator(); Allocator(int); };
struct DerivedAlloc : Allocator<short> {};
template <class T, class A = Allocator<T>> struct Vec {
    Vec();
    Vec(const Vec&, const typename TypeOf<A>::type&);
};
void copied_with_an_allocator(Vec<short>& v) {
    Vec a(v, DerivedAlloc());
    Vec b(v, {});
    Vec c(v, {1});
}
