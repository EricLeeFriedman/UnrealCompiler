// A call of a member function whose every overload is private, from outside the class, is an error; one with
// a public overload, or from inside the class, is not.
struct A {
    void pub();
    void ov(int);
    void own(A& other) { other.priv(); }
private:
    void priv();
    void ov(char*);
    void pp(int);
    void pp(char*);
};
struct B {
private:
    void both(int);
    void both(char);
};

void valid(A& a) {
    a.pub();
    a.ov(1);
}

void wrong(A& a, B& b) {
    a.priv();   // error
    a.pp(1);    // error
    b.both(1);  // error
}
