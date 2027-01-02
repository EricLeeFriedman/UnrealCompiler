// "S{1, a, b}" among the member initializers gives the constructor three values, not a list: the move constructor, which would need
// a default constructor that the mutex has not, is not used and its body not read.
struct Mutex { explicit Mutex(int) {} Mutex() = delete; Mutex(Mutex&&) = delete; };
template <class T> struct Guarded {
    Guarded(Guarded&& other) : Guarded(static_cast<T&&>(other.value)) {}
    explicit Guarded(T&& given) : value(static_cast<T&&>(given)) {}
    Guarded(int a, int b) : Guarded{1, a, b} {}
    Guarded(int, int a, int b) : value(a), mutex(b) {}
    T value;
    Mutex mutex;
};
struct Inner { Inner(Inner&&) = delete; Inner(int, int) {} };
template <class T> struct Holds { T in; Holds(int a) : in{a, a} {} };
template <class T> struct From : T { From(int a) : T{a, a} {} };
void use() {
    auto&& guarded = Guarded<int>{2, 3};
    (void)guarded;
    Holds<Inner> holds(1);
    From<Inner> from(1);
}
