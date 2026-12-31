void a(int);
void a(x) int x; {}
void b(int);
void b(x) short x; {}
void c(char);
void c(x) char x; {}
void d();
void d(int, char*);
extern int e;
void f(void) { extern int g; extern int g; }

int h(y, x)
  int y,
      x,
      x;            // error
{ return 0; }

void yarp(int, ...);
void yarp();        // error
void blerp(short);
void blerp(x) int x; {}  // error
void i(short);
void i();           // error
void j();
void j(float);      // error

void k(int n) {
    typedef int v[n];
    typedef v w;
    typedef v w;    // error
    extern int m;
    static int m;   // error
}
