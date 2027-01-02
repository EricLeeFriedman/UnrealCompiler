// Statements and declarations in templates that are wrong only for the arguments of one instance, beside the same ones with good arguments.
struct None {};
struct Truth { explicit operator bool() const; };
struct Count { operator int() const; };
struct Numbers { static int changing; static const int three = 3; static const int four = 4; };

template <class T> void conditions() {
    if (T()) {}         // error
    while (T()) {}      // error
    do {} while (T());  // error
    for (; T();) {}     // error
    (void)(T() ? 1 : 2);  // error
    if (T t = T()) {}   // error
}
template <class T> void good_conditions() {
    if (T()) {}
    while (T()) {}
    for (; T();) {}
    (void)(T() ? 1 : 2);
    if (T t = T()) {}
}
template <class T> void chosen() { switch (T()) { default:; } }

template <class T> void sizes(int n) {
    new int[n][T::three];
    new T[n][4][2];
    new int[n][n];            // error
}
void sizes_outside(int n) {
    const int k = 3;
    new int[n][k];
    new int[2][n];            // error
}

template <class T> void aligned_well() { alignas(T::four) int a; alignas(8) T b; alignas(T) char c; alignas(0) int d; }
template <class T> void aligned() {
    alignas(T::three) int a;  // error
}
template <class T> struct Aligned {
    alignas(T::four) int good;
    alignas(T::changing) int a;  // error
};

template <class T> void lambdas() {
    [](T*) {};
    [](void) {};
    []() {};
    [](T x) {};  // error
}
template <class T> void good_lambdas() {
    [](T x) {};
    [](T& x, auto) {};
}

struct Outer {
    enum A : int;
    enum B : short;
    enum class C;
};
enum Outer::A : short { a };  // error
enum Outer::B : short { b };
enum class Outer::C { c };

template <class T> struct Converts {
    operator int();
    operator T();  // error
};
template <class T> struct ConvertsWell {
    operator int();
    operator T();
    operator T*();
    operator T() const;
};

template <class T> constexpr int value_of = T::changing;  // error
template <class T> constexpr int good_value_of = T::three;
template <class T> struct Holder {
    static constexpr int value = T::changing;  // error
    static constexpr int unused = T::changing;
};
template <int N> void counted() {}
template <class T> void counts() {
    counted<T::three>();
    counted<T::changing>();  // error
}

void all() {
    conditions<None>();
    good_conditions<Truth>();
    good_conditions<Count>();
    good_conditions<int*>();
    chosen<Count>();
    chosen<int>();
    sizes<Numbers>(2);
    aligned_well<Numbers>();
    aligned<Numbers>();
    Aligned<Numbers> held;
    lambdas<void>();
    good_lambdas<int>();
    Converts<int> one;
    ConvertsWell<long> other;
    (void)value_of<Numbers>;
    (void)good_value_of<Numbers>;
    (void)sizeof(Holder<Numbers>::unused);
    (void)Holder<Numbers>::value;
    counts<Numbers>();
}
