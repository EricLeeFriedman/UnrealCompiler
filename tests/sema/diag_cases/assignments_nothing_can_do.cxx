// "a = b" of a class where no operator= takes b, neither those it declares nor those it is given, or the one that does is deleted.
struct X {};
struct FromX { FromX& operator=(X); };
struct MadeByMove { MadeByMove(); MadeByMove(MadeByMove&&); MadeByMove& operator=(X); };
struct Derived : MadeByMove { Derived& operator=(int); };
struct Copied { Copied(); Copied(const Copied&); Copied& operator=(const Copied&); Copied& operator=(X&&); };
struct FromEither { FromEither(); FromEither(FromEither&&); FromEither(X); };
struct Moved { Moved(); Moved(Moved&&); Moved& operator=(Moved&&); Moved& operator=(X); };
struct ToX { operator X&(); };

void f(FromX from, MadeByMove made, Derived derived, Copied copied, FromEither either, Moved moved, X x, ToX to) {
    from = 1;  // error
    from = x;
    from = to;
    from = from;
    made = made;  // error
    made = MadeByMove();  // error
    made = x;
    derived = derived;  // error
    derived = x;  // error
    derived = 1;
    copied = x;  // error
    copied = 1;  // error
    copied = X();
    copied = copied;
    either = x;  // error
    moved = x;
    moved = Moved();
}

// An rvalue of a class that converts by "operator const C() &" alone does not become a C.
struct C {};
struct D { D(); D(const D&); };
struct ToBoth { operator const D() &; operator C(); };
int g(C&&);
int g(const D&);
int called = g(ToBoth());
