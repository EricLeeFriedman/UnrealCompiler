// A private base is none the code may convert to, by an assignment or beside a pointer to it.
struct B { int x; };
struct D : private B { int y; };
struct P : B {};
void f(D d, B& b, D* pd, B* pb, P p, P* pp, bool c) {
    b = d; // error
    B* r = c ? pd : pb; // error
    b = p;
    B* q = c ? pp : pb;
    D* w = c ? pd : nullptr;
}
