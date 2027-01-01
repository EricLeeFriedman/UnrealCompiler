// "C::K::one" of an enumeration that "using Base::K;" gives another access in a derived class: that one decides, not the base's.
struct Base {
protected:
    enum class Kind { one };
    enum Old { old_one };
    struct Inner { enum class Deep { one }; };
};
struct Shown : Base { using Base::Kind; using Base::Old; using Base::Inner; };
struct Plain : Base {};
struct Through : Shown {};
struct Closed : private Shown { int own() { return static_cast<int>(Closed::Kind::one); } };
template <class T> struct Made : Base { using Base::Kind; };
struct Holds { Shown::Kind kind = Shown::Kind::one; };
int shown() { return static_cast<int>(Shown::Kind::one) + Shown::Old::old_one + static_cast<int>(Shown::Inner::Deep::one) + static_cast<int>(Through::Kind::one); }
int made() { return static_cast<int>(Made<int>::Kind::one); }
template <class T> int read() { return static_cast<int>(T::Kind::one); }
int instances() { return read<Shown>() + read<Through>() + read<Made<int>>(); }
struct Owner { enum class Kind { one }; private: enum class Own { one }; friend struct Friend; };
struct Friend { using Own = Owner::Own; };
struct Alias { using Kind = Owner::Kind; Kind first() { return Kind::one; } };
struct Renamed : Base { using Kind = Base::Kind; };
int aliases() { return static_cast<int>(Alias::Kind::one) + static_cast<int>(Friend::Own::one) + static_cast<int>(Renamed::Kind::one); }
int base() { return static_cast<int>(Base::Kind::one); }      // error
int plain() { return static_cast<int>(Plain::Kind::one); }    // error
int closed() { return static_cast<int>(Closed::Kind::one); }  // error
