// "bool(u)" of an array or a pointer is valid, so a function whose return type is
// "decltype(bool(u))" is a candidate for them.
template <typename U>
auto truth(U&& u) -> decltype(bool(u)) {
    return bool(u);
}

template <typename T, typename U>
auto make(U&& u) -> decltype(T(u)) {
    return T(u);
}

int main() {
    int array[4] = {};
    int* pointer = array;
    bool a = truth(array);
    bool b = truth(pointer);
    bool c = make<bool>(array);
    return a && b && c ? 0 : 1;
}
