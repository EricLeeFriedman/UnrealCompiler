// The names of function templates given a class or an enum with no name that is declared in a
// function with a typedef ("typedef struct { } B;"), beside one at namespace scope.
template <class T> int f(T) { return int(sizeof(T)); }

typedef struct { int x; } Global;
typedef enum { G1 } GlobalEnum;

int one() {
    typedef struct { int y; } B;
    typedef enum { E1 } E;
    typedef union { int u; } U;
    B b = {};
    E e = E1;
    U u = {};
    Global g = {};
    return f(b) + f(e) + f(u) + f(g) + f(G1);
}

template <class T> int two(T v) {
    typedef struct { int z; } Inner;
    Inner i = {};
    return f(i) + f(v);
}
int use_two() { return two(1); }
