// A base initializer that names the base through an alias ("Super") is checked like one that names the class.
struct Init;
struct Base { Base(); Base(const Init&); };
struct Core { Core(); Core(const Init&); };
struct Obj : Base {
    using Super = Base;
    Obj(const Init& I);
    Obj(int, const Init& I);
    Obj(char, const Init& I);
    Obj(long);
};
Obj::Obj(const Init& I) : Super(0, I) {} // error
Obj::Obj(int, const Init& I) : Super(I) {}
Obj::Obj(char, const Init& I) : Obj(I) {}
Obj::Obj(long) : Super() {}
struct Mid : Core { typedef Core Super; Mid(const Init& I) : Super(0, I) {} }; // error
template <class T> struct Held : T { using Super = T; Held() : Super(0, 1) {} };
struct Again : Obj { using Self = Again; Again(const Init& I) : Obj(I) {} Again() : Self(*(Init*)0) {} };
