struct A { int x; };  // plain-data-ok: test input
struct B { operator int() const; };  // plain-data-ok: test input
struct C { int operator+(int) const; };  // plain-data-ok: test input

int f(A a, A b, B c, C d) {
    int r = c + 1;
    r += d + 2;
    r = a + b;  // error
    r = a * 2;  // error
    r = 1 - a;  // error
    r = a < b;  // error
    r = c * c;
    return r;
}
