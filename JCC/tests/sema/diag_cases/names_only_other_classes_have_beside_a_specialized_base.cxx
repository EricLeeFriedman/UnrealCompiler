// A base that is a specialization does not make every name one of its members: a name that only another class declares
// is not declared, in a call with no argument too.
struct Other {
    void elsewhere();
    int value;
};
template <class T> struct Base {
    void from_base();
};
template <> struct Base<char> {
    void from_specialization();
};
struct Widget : Base<Widget> {
    void f() {
        from_base();
        elsewhere(); // error
        int x = value; // error
    }
};
struct Specialized : Base<char> {
    void f() { from_specialization(); }
};
void found_outside();
struct Found : Base<int> {
    void f() {
        found_outside();
        from_base();
    }
};
