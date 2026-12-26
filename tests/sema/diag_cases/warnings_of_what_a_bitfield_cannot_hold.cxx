// flags: -Wconstant-conversion -Wbitfield-enum-conversion
enum E { A, B, C, D, F };
enum G { N = -1, P = 1 };
enum class H : unsigned char { X, Y, Z };
struct S {
    unsigned a : 2;
    int b : 2;
    int one : 1;
    bool flag : 1;
    E e : 2;
    E fits : 3;
    E wide : 8;
    H h : 2;
    H narrow : 1;
    unsigned u3 : 3;
    int i3 : 3;
    int dflt : 2 = 7; // error
    S() : a(5), b(1) {} // error
    S(int) : one(1) {} // error
    S(E v) : e(v) {} // error
};
void f(S& s, E v, G g, H h, int n) {
    s.a = 3;
    s.a = 4; // error
    s.a = -1;
    s.a = ~0;
    s.a = -2;
    s.a = -3; // error
    s.b = 1;
    s.b = 2; // error
    s.b = -2;
    s.b = -3; // error
    s.one = 1; // error
    s.one = -1;
    s.one = 0;
    s.flag = 3;
    s.a = true;
    s.a = 'a'; // error
    s.a = n;
    s.u3 = v;
    s.i3 = v; // error
    s.e = v; // error
    s.fits = v; // error
    s.wide = v;
    s.u3 = g; // error
    s.i3 = g;
    s.one = g; // error
    s.h = h;
    s.narrow = h; // error
    s.fits = F; // error
    s.e = F; // error
    s.a += 9;
}
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wconversion"
void quiet(S& s, E v) { s.a = 4; s.e = v; }
#pragma clang diagnostic pop
void loud(S& s) { s.a = 4; } // error
