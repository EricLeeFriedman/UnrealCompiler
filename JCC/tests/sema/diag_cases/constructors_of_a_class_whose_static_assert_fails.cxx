// A class whose static_assert fails is told as that alone: not also that none of its constructors takes what an object is made from.
template <class... Ts>
struct Variant {
    static_assert(sizeof...(Ts) != 0, "at least one alternative");  // error
    explicit Variant(int);
};

void uses() {
    Variant<> a;
    Variant<int> b(1);
}

Variant<int> c;  // error
