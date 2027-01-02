struct A {};
struct B : A {};
struct C : A {};
struct D : B, C {};
struct E {
    virtual A* g();
};
struct F : E {
    D* g(); // error
};
const int* p = new const int[2]; // error
const int* q = new const int[2]{1, 2};
const int* r = new const int[2]();
struct Z {
    char z[3];
    Z() : z("bugs") {} // error
};
template<class T>
struct Bits {
    T t : 3; // error
};
Bits<double> bits;
template<int N>
struct Width {
    unsigned c : N; // error
};
Width<0> width;
template<class T>
void makes() {
    T a = T(); // error
}
void uses() {
    makes<int&>();
}
struct Later;
struct Later::Inner {}; // error
enum Nothing::Here {}; // error
