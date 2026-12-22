// A call of a function template whose constraints are not satisfied by the arguments written is an error.
template <typename T> requires (sizeof(T) >= 4 && sizeof(T) <= 10)
void foo() requires (sizeof(T) <= 8) {}
template <typename T> requires (sizeof(T) >= 4)
void baz() {}

void valid() {
    foo<int>();
    foo<char[4]>();
    baz<int>();
}

void wrong() {
    foo<char>();      // error
    foo<char[9]>();   // error
    foo<char[20]>();  // error
    baz<char>();      // error
}
