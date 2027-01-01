// A private member template named in a type, outside its class.
class X {
    template <class T> struct Y {};
    friend void fr();
public:
    template <class T> struct Z {};
    void m() { Y<int> y; X::Y<int> b; }
};
X::Y<int> a1; // error
X::Z<int> z;
void fr() { X::Y<int> y; }
