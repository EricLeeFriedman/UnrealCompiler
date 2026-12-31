// The class of the whole object makes and ends its virtual bases, and may use what is protected in them, however far up they are.
struct Ends { protected: ~Ends(); };
struct Makes { protected: Makes(); };
struct A : virtual Ends, virtual Makes { };
struct B : A { };
struct C : B { };
B* b() { return new B; }
C* c() { return new C; }
struct Shape { protected: virtual ~Shape(); public: virtual int sides() = 0; };
struct Drawn : virtual Shape { protected: virtual ~Drawn(); };
struct Square : Drawn { int sides() override; ~Square() override; };
template <class T> struct Framed : Square { T frame; };
Square* s() { return new Framed<int>; }
struct Deleted { Deleted() = delete; Deleted(int); };
struct D : virtual Deleted { D() : Deleted(1) {} };
struct E : D { };
struct F : E { };
F* f() { return new F; }  // error
static_assert(__is_constructible(C) && __is_constructible(Framed<int>) && !__is_constructible(E) && !__is_constructible(F), "");
