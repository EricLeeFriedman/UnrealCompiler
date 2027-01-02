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
enum __attribute__((flag_enum)) Flags { one_flag = 1, two_flag = 2 };
void flags(Flags f) { switch (f) { case static_cast<Flags>(3): case one_flag: case two_flag: break; } }
enum [[clang::enum_extensibility(open)]] Open { o1 = 1, o2 = 2 };
void open_one(Open o) { switch (o) { case static_cast<Open>(3): case o1: case o2: break; } }
enum Gone { g1, g2 __attribute__((unavailable)) };
void gone(Gone g) { switch (g) { case g1: break; } }

// Values of 128 bits, which need both halves, beside ranges.
int wide(__int128 x) {
    switch (x) {
        case -((__int128)1 << 64): return 1;
        case -7 ... -1: return 2;
        case ((__int128)1 << 80) ... ((__int128)1 << 81): return 3;
        case (__int128)1 << 64: return 4;
        case (__int128)1 << 64: return 5; // error
        case 0: return 6;
    }
    return 0;
}
