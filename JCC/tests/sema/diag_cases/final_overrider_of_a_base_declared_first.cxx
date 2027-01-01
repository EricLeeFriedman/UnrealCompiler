// One class derives from the other, whichever declaration of the base is looked at: no two final overriders.
struct C2;
struct C0 { virtual int f() { return 0; } };
struct C1 { virtual ~C1() {} virtual int f1() { return 1; } };
struct C2 : private C1, virtual private C0 { virtual int f() { return 2; } };
struct C3 : public C1 { virtual int f3() { return 1; } };
struct C5 : virtual protected C2 { virtual int f() { return 5; } };
struct C7 final : private C5, public C3 { virtual ~C7() { } };
