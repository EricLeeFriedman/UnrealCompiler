class W { operator int(); void g() { const int& x = *this; } };
void f(W w) {
    const int& x = w; // error
    int&& y = w; // error
}
class X { operator int(); public: operator int&(); };
void h(X w) { int& r = w; const int& c = w; }
