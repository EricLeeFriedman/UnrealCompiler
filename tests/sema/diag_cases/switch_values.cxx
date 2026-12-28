// flags: -Wswitch
enum E { a, b, c };
enum class S : unsigned char { x, y, z = 200 };
enum Alias { one = 1, first = 1, two = 2 };
enum Old { kept, gone [[deprecated]] };
enum None {};
struct Bits { E e : 3; };
void all(E e) { switch (e) { case a: case b: case c: break; } }
void with_default(E e) { switch (e) { case a: break; default: break; } }
void some(E e) {
    switch (e) {  // error
    case a: break;
    }
}
void number(E e) {
    switch (e) {
    case a: break;
    case 7: break;  // error
    default: break;
    }
}
void scoped(S s) {
    switch (s) {  // error
    case S::x: case S::y: break;
    }
    switch (s) { case S::x: case S::y: case S::z: break; }
}
void alias(Alias v) { switch (v) { case first: case two: break; } }
void deprecated_one(Old o) { switch (o) { case kept: break; } }
void no_values(None n) { switch (n) {} }
void field(Bits bits) {
    switch (bits.e) {  // error
    case a: break;
    }
}
void cast(E e) { switch (static_cast<int>(e)) { case 0: break; case 9: break; } }
void constant_one() { switch (a) { case a: break; } }
void in_blocks(E e, int n) {
    switch (e) {
    case a:
        if (n) {
    case b:
            break;
        }
    case c: { break; }
    }
}
void nested(E e, E f) {
    switch (e) {  // error
    case a:
        switch (f) { case a: case b: case c: break; }
        break;
    case b: break;
    }
}
const E kept_back = static_cast<E>(5);
void own_constant(E e) { switch (e) { case a: case b: case c: case kept_back: break; } }
template <class T> void dependent(T t) { switch (t) { case a: break; } }
void use() { dependent(a); }
