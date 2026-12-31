// flags: -Werror -Wshadow-field
class A { public: int x; protected: int y; private: int z; };
struct K { int k; };
struct L : private K {};
struct B : A {
    int x;  // error
    int y;  // error
    int z;
};
struct M : L { int k; };
struct N : private A { int x; };  // error
struct O : B { int other; };
#pragma clang diagnostic ignored "-Wshadow-field"
struct Q : A { int x; };
