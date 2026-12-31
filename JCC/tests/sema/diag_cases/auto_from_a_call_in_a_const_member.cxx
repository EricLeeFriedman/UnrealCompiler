// "auto x = f();" in a const member function is of what the const f gives: what is deduced is kept for every later use.
struct It { };
struct CIt { };
struct G {
    It sections() { return {}; }
    CIt sections() const { return {}; }
    void h() const { auto S = sections(); CIt x = S; }
    void m() const;
    void k() { auto S = sections(); It x = S; }
    void wrong() const { auto S = sections(); It x = S; } // error
};
void G::m() const { auto S = sections(); CIt x = S; }
