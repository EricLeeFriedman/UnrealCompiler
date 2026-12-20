// Patterns that must not be errors: a private constructor used from a friend class, a friend function, a befriended
// class template, a static function of the class, a nested class, and a prvalue (guaranteed elision) with the
// copy and move constructors private or deleted.
struct FriendClass;
struct P1 { private: P1(); friend struct FriendClass; };
struct FriendClass { void f() { P1 p; } };

struct P2 { private: P2(int); friend void make2(); };
void make2() { P2 p(1); }

template <class T> struct Shared;
struct P3 { private: P3(); template <class> friend struct Shared; };
template <class T> struct Shared { void f() { P3 p; } };
void use_shared() { Shared<int> s; s.f(); }

struct P4 {
    static P4 Create() { P4 p; return p; }
    static P4 Make() { return P4(); }
private:
    P4();
    P4(const P4&) = default;
};
void use4() { P4 a = P4::Make(); P4 b = P4::Create(); }

struct P5 {
    struct Nested { void f() { P5 p; } };
private:
    P5();
};

struct P6 { static P6 Make(); private: P6(); P6(const P6&); P6(P6&&); };
void use6() { P6 t = P6::Make(); }
struct P7 { static P7 Make(); P7(const P7&) = delete; P7(P7&&) = delete; private: P7(); };
void use7() { P7 t = P7::Make(); }

struct Q { private: Q(); };
void wrong() {
    Q q;   // error
}
