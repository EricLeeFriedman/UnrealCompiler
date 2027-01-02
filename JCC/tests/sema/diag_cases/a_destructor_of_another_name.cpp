// A destructor named after something else than the object's class.
struct B { B(); ~B(); }; struct X {}; struct D : B {};
struct T { enum E {}; int x; }; void k(T t) {
    t.~E();  // error
}
void h(B t) {
    t.B::~X();  // error
}
typedef B Alias;
void ok(B t, D d, B* p) { t.B::~B(); t.~Alias(); t.B::~Alias(); p->~B(); d.B::~B(); p->Alias::~Alias(); p->Alias::~B(); }
