// No array of an abstract class is formed, wherever it is written.
struct C { virtual void f() = 0; };
C e1[2];                        // error
C (*e2)[2];                     // error
typedef C Three[3];             // error
void g(C b[2]);                 // error
void h(C (&r)[2]);              // error
C* many[2];
void i(C* p[2], C* q, C& r);
struct Later;
void j(Later (*p)[2]);
struct Later { virtual void f() = 0; };
void k(Later (*p)[2]);          // error
