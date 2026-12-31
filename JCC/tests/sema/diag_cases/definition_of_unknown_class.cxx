// A class whose header is left out: said once for each definition, not for what is in it (as clang does).
struct Base {};
void Foo::Bar(int x) {  // error
    Count = x;
    this->Go();
    Super::Bar(x);
    int y = Count + 1;
}
Foo::Foo() : Super(), A{1}, B(2) { A = 2; }  // error
void Foo::Baz() const { Count++; Helper(this); }  // error
Foo::~Foo() { Free(Data); }  // error
int Foo::Total(TArr<int>& t) const { return Num + t.Num(); }  // error
void after() {
    Missing = 1;  // error
}
