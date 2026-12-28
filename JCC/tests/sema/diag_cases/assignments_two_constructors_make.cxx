// A value that one constructor makes the object "operator=" takes, and another an object of the class itself, for the copy or the move it is given:
// neither is better.
struct A { A(int); };
struct B { B(int); B& operator=(A); };
struct B2 { B2(int); B2& operator=(const A&); };
struct B3 { B3(int); B3& operator=(A&&); };
struct B4 { B4(int); B4(B4&&); B4& operator=(A&&); };
struct B5 { B5(double); B5& operator=(A); B5& operator=(int); };
struct B6 { explicit B6(int); B6& operator=(A); };
struct B7 { template<class T> B7(T); B7& operator=(A); };
struct B8 { B8(const char*); B8& operator=(A); };
struct D : A { D(int); }; struct B9 { B9(int); B9& operator=(D); };
struct B10 : B { using B::B; B10& operator=(A); };
struct E1 { operator int() const; };
void f(B b, B2 b2, B3 b3, B4 b4, B5 b5, B6 b6, B7 b7, B8 b8, B9 b9, B10 b10, E1 e) {
    b = 2.5;  // error
    b = 1;  // error
    b2 = 1;  // error
    b3 = 1;  // error
    b4 = 1;  // error
    b5 = 1;
    b6 = 1;
    b7 = 1;  // error
    b8 = 1;
    b9 = 1;  // error
    b10 = 1;  // error
    b8 = "a";
    b5 = 1.0;
}
