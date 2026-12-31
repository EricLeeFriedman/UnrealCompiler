// A specifier that the name of a type follows ends no class: the ";" after it was forgotten.
struct F { int a; };
struct G {
    int x;
} // error
inline F& get(F& f) { return f; }
struct H {} static x, y;
struct I {} inline z;
class J {
    int x;
} // error
F f;
struct K {} F;
typedef struct A { int i; } A __attribute__((aligned(16)));
