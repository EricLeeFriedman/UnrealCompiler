// "T{}" of a class with no default constructor: the constructor that takes a std::initializer_list alone, beside one that takes more.
namespace std {
template <class T>
class initializer_list {
    const T* first;
    unsigned long long count;
};
}
struct Item { Item(int) {} };
struct Tag {};
struct Beside {
    Beside(std::initializer_list<int>, Tag) {}
    Beside(std::initializer_list<Item>) {}
};
struct Alone { Alone(std::initializer_list<int>, Tag) {} };
void f() {
    Beside a{};
    Beside b = {};
    Alone c{};  // error
}
