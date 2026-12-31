// A class is subscripted only with what some operator[] of it takes, or what a conversion to a pointer allows.
struct Key {};
struct Index {
    operator int() const;
};
struct One {
    int operator[](int) const;
    int operator[](int);
};
struct Two {
    int operator[](int);
    int operator[](float);
};
struct Named {
    int operator[](const char*);
};
struct Decays {
    operator int*();
    int operator[](const char*);
};
template <class T>
struct Array {
    T& operator[](int);
};
enum Plain { p0 };
enum class Scoped { s0 };

void subscripts(One one, Two two, Named named, Decays decays, Array<float> array, Key key, Index index, int* pointer) {
    one[0];
    one[p0];
    one['a'];
    one[index];
    two[1.0f];
    two[index];
    named["a"];
    named[nullptr];
    decays[1];
    array[0];
    array[index] = 1;
    one[key];          // error
    one[nullptr];      // error
    one[one];          // error
    one[pointer];      // error
    one[Scoped::s0];   // error
    two[key];          // error
    array[key] = 1;    // error
    array["a"] = 1;    // error
    array[Scoped::s0]; // error
}
