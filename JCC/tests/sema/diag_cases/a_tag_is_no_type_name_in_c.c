// C keeps a tag's name apart: it names a type only after struct, union or enum.
// flags: --messages
struct R { int x; };
R g;  // error
// says: must use 'struct' tag
union U { int a; };
enum E { e0 };
typedef struct A A;
struct A { int x; };
typedef struct B { struct B* next; } B;
typedef enum F { f0 } F;
struct V { int x; };
struct V V;
void f(void) {
    U u;  // error
    E e = e0;  // error
    A a;
    B b;
    F c;
    struct R r;
    union U w;
    V.x = (int)sizeof(struct V);
}
