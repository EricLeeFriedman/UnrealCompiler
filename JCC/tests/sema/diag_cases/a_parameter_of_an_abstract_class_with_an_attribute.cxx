// "I& Session [[msvc::lifetimebound]]": the brackets after a parameter's name are an attribute, and make no array of an abstract class.
struct I {
    virtual void f() = 0;
};
struct Held {
    I& session;
    const I* other;
    explicit Held(I& session [[msvc::lifetimebound]]) : session(session), other(nullptr) {}
    Held(I& session [[msvc::lifetimebound]], const I* other [[maybe_unused]]) : session(session), other(other) {}
};
void g(I&& x [[maybe_unused]]);
void h(I a[2]);  // error
