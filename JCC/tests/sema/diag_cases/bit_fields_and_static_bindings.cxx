// What a bit-field has not, an address, a size and a reference to it that is not const, also by the name of a structured binding; and a
// static structured binding, which is not captured.
struct Bits {
    int low : 3;
    bool flag : 1;
    int whole;
};
template <class T>
concept Sized = requires(T t) { sizeof(t.low); };
static_assert(!Sized<Bits>);
void bits(Bits& object, const Bits& fixed) {
    auto [low, flag, whole] = object;
    [&] { return low; }();       // error
    [&flag] { return flag; }();  // error
    [low] { return low; }();
    [&, low] { return low + whole; }();
    [&whole] { return whole; }();
    int size = sizeof(low);     // error
    size = sizeof(object.low);  // error
    size = sizeof fixed.low;    // error
    size = sizeof(object.low + 1) + sizeof(object.whole) + sizeof(object);
    const void* address = &low;  // error
    address = &object.low;       // error
    address = &whole;
    int& reference = low;  // error
    auto& [low2, flag2, whole2] = fixed;
    [&] { return low2; }();
    [&flag2] { return flag2; }();
}
void statics(const Bits& object) {
    static auto [low, flag, whole] = object;
    static int number;
    [low] { return low; }();       // error
    [&whole] { return whole; }();  // error
    [number] {}();                 // error
    [&] { return low + whole + number; }();
    [copy = low] { return copy; }();
}
namespace std {
template <class T>
struct tuple_size;
template <decltype(sizeof(0)) I, class T>
struct tuple_element;
}  // namespace std
struct Tuple {};
template <>
struct std::tuple_size<Tuple> {
    static constexpr int value = 1;
};
template <>
struct std::tuple_element<0, Tuple> {
    using type = int;
};
template <decltype(sizeof(0)) I>
int get(Tuple&);
void tuples(Tuple& tuple) {
    auto& [good] = tuple;
    auto [bad] = tuple;  // error
}
// A lambda in the initializer of the names themselves.
void own_initializer(const Bits& object) {
    const auto [low, flag, whole] = [&] {
        int low = object.low;
        return Bits{low, true, low};
    }();
    auto [first, second, third](object.flag ? object : [&] {
        int first = 1;
        return Bits{first, true, first};
    }());
    for (auto [one, two, three] : *[&] {
             static Bits rows[1][2];
             int one = 0;
             return &rows[one];
         }()) {
        [&] { return three; }();
        [&] { return one; }();  // error
    }
    [&] { return low + whole; }();
    [&] { return first; }();  // error
}
