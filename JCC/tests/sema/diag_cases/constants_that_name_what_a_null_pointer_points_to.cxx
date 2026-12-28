// "*q" of a null pointer q in a constant expression: an error where its value is read, and none where nothing is.
struct S {
    int a;
    static constexpr int z() { return 2; }
};
struct Empty {};

constexpr int as_statement(int* q) {
    *q;
    (void)*q;
    static_cast<void>(*q);
    (void)(1, *q);
    return 1;
}
constexpr int before_comma(int* q) { return (*q, 4); }
constexpr int of_two(int* q, bool b) {
    (void)(b ? *q : *q);
    int& r = b ? *q : *q;
    return 1;
}
constexpr int in_loops(int* q) {
    for (int i = 0; i < 2; ++i, (void)*q) {
    }
    return 2;
}
constexpr int element(int* q) {
    (void)q[0];
    return 1;
}
constexpr int by_const_reference(const S&) { return 3; }
constexpr int by_value(S) { return 3; }
constexpr int empty_by_value(Empty) { return 3; }
constexpr int number(int) { return 3; }
constexpr int second(const int&, int b) { return b; }
constexpr int& returned(int* q) { return *q; }
template <class T>
constexpr T* address(T& r) {
    return &r;
}
template <class T>
constexpr int forwarded(T&&) {
    return 1;
}
constexpr S* none = nullptr;
constexpr Empty* no_empty = nullptr;
constexpr int* no_int = nullptr;

constexpr int n1 = as_statement(nullptr);
constexpr int n2 = before_comma(nullptr);
constexpr int n3 = of_two(nullptr, true);
constexpr int n4 = in_loops(nullptr);
constexpr int n5 = element(nullptr);
constexpr int n6 = by_const_reference(*none);
constexpr int n7 = empty_by_value(*no_empty);
constexpr int n8 = second(*no_int, 2);
constexpr int n9 = forwarded(*no_int);
constexpr int n10 = (*none).z();
constexpr int n11 = (returned(nullptr), 1);
constexpr int* n12 = &returned(nullptr);
constexpr int* n13 = address(*no_int);
constexpr int n14 = ((void)*no_int, 5);

constexpr int added(int* q) { return *q + 1; }
constexpr int copied(int* q) {
    int a = *q;
    return 1;
}
constexpr int asked(int* q) {
    if (*q) return 2;
    return 3;
}
constexpr int given(int* q) { return *q; }
constexpr int added_unused(int* q) {
    (void)(*q + 1);
    return 1;
}
constexpr int r1 = added(nullptr);         // error
constexpr int r2 = copied(nullptr);        // error
constexpr int r3 = asked(nullptr);         // error
constexpr int r4 = given(nullptr);         // error
constexpr int r5 = added_unused(nullptr);  // error
constexpr int r6 = by_value(*none);        // error
constexpr int r7 = number(*no_int);        // error
constexpr S r8 = *none;                    // error
constexpr int r9 = second(2, *no_int);     // error

// A cast to a reference reads nothing of its own.
constexpr int&& moved(int* q) { return static_cast<int&&>(*q); }
constexpr int cast_alone(int* q) {
    static_cast<int&>(*q);
    (void)static_cast<int&&>(*q);
    moved(q);
    return 1;
}
constexpr int cast_read(int* q) { return static_cast<int&&>(*q); }
constexpr int n15 = cast_alone(nullptr);
constexpr int r10 = cast_read(nullptr);  // error
