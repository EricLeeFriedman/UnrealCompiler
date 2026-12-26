// A class with a member whose copy constructor takes "T&" takes "C&" itself, and copies every member from one that is not const.
struct Taker { Taker(); Taker(Taker&); };
struct Maker { Maker(); Maker(const Maker&&); template <class T> Maker(T&&); };
struct Both { Maker made; Taker taken; ~Both(); };
struct Array { Maker made[2]; Taker taken; ~Array(); };
struct Base : Maker, Taker { ~Base(); };
struct Const { Taker taken; const Maker made; ~Const(); };

Both both(Both x) { return x; }
Array array(Array x) { return x; }
Base base(Base x) { return x; }
void calls() {
    Both a;
    Both b(a);
    both(b);
    Array c;
    array(c);
    Base d;
    base(d);
}
static_assert(__is_constructible(Both, Both&));
static_assert(!__is_constructible(Const, Const&));
