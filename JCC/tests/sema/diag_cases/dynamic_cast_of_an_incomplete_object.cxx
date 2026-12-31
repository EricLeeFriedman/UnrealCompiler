// "dynamic_cast<Y&&>(z)" needs z of a class that is defined.
struct X { virtual ~X(); };
struct Y : X {};
struct Z;
void t(Z& z, X& x) {
    Y&& r = dynamic_cast<Y&&>(z); // error
    Y& s = dynamic_cast<Y&>(x);
}
