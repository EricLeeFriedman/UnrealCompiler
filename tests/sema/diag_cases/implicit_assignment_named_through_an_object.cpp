// The assignment a class is given can be named through an object, "x.operator=(y)" and "x.Base::operator=(y)".
struct A { char a; };
struct B : A { char b; };

void valid(B& x, B& y, B* p) {
    x.operator=(y);
    x.B::operator=(y);
    x.A::operator=(y);
    p->operator=(y);
    p->A::operator=(y);
}

void wrong(B& x, B& y) {
    x.operator+=(y);   // error
}
