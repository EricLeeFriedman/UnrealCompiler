// Invalid operands in a member of a class template show when the member is used with those arguments.
template <typename T>
struct W {
    int complement(T x) {
        return ~x; // error
    }
    int remainder(T x, T y) {
        return x % y; // error
    }
    int never_called(T x) {
        return ~x;
    }
};

int bad(W<double> w) {
    return w.complement(1.0) + w.remainder(1.0, 2.0);
}

int good(W<int> w) {
    return w.complement(3) + w.remainder(5, 2);
}
