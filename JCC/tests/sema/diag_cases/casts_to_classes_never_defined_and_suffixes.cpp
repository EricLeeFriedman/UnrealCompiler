// "static_cast" to a reference with a class that is never defined, and suffixes of no number.
struct C {}; struct D1; struct D2;
struct E { operator D1&(); };
void r(C& c, D2& d2, D1& d1, E& e) {
    (void) static_cast<D1&>(c);  // error
    (void) static_cast<C&>(d2);  // error
    (void) static_cast<D1&>(d1);
    (void) static_cast<D1&>(e);
}
int x = 1r;  // error
int k = 2hk;  // error
float f = 1.0f + 1.0L;
