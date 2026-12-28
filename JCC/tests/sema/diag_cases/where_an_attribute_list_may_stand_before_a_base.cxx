struct A {};
struct E : public [[]] virtual A {}; // error
struct F : virtual [[]] public A {}; // error
struct G : [[noreturn]] A {}; // error
struct H : [[]] public virtual A {};
