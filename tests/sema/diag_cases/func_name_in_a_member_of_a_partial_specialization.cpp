// "__func__" is the function's own name, so it has a type in a member of a class template's
// partial specialization, which has no instance of its own to print.
template <class T, class U = void> struct F {};

template <class T> struct F<T, int> {
    template <class M> int measure(M) {
        auto name = __func__;
        static_assert(sizeof(__func__) == 8, "");
        return name[0];
    }
};

int main() {
    F<char, int> f = {};
    return f.measure(1);
}
