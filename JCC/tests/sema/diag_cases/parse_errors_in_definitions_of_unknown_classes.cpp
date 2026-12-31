// A class whose header is left out, named as a type in its own definitions: said once a definition, not again by the parser.
int before;
void Foo::Make() {  // error
    Foo* other = new Foo(this);
    const Foo& self = *static_cast<const Foo*>(other);
}
void Foo::Again() {  // error
    Items = new Foo(1);
}
