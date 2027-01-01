// An object made of what a function gives, by a copy constructor that is private or protected.
template <class T>
struct Base {
    Base();

protected:
    Base(const Base&);
};
struct Closed {
    Closed();
    Closed* clone() { return new Closed(*this); }

private:
    Closed(const Closed&);
    friend Closed copied(Closed&);
};
Base<int>& base();
Closed& closed();
Closed copied(Closed& c) { return c; }
void f(Closed* p) {
    Base<int> a = base();  // error
    Base<int> b(base());  // error
    Base<int> c = Base<int>();
    Closed d = closed();  // error
    Closed e{closed()};  // error
    Closed g = Closed();
    Closed h = copied(d);
    Closed* i = new Closed(*p);  // error
    Closed* j = new Closed(Closed());
    Closed& k = closed();
}
