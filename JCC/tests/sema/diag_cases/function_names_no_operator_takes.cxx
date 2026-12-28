// Names of function templates and of several functions, given to operators that take none of them or several.
struct A { int g; A& operator=(int (*f)(int)); A& operator+=(int (*f)(int)); int operator-(int (*f)(int)); };
struct B { B& operator=(int (*f)(int)); B& operator=(double (*f)(double)); };
struct C { C& operator=(void*); C& operator=(int); }; struct W : A { W& operator=(int); }; struct P {}; struct Q { template <class T> Q& operator=(T); };
template <class T> int tf(T a); template <class T> T ti(T); int fo(int); int fo(long long); double fd(double); double fd(int*); int fi(int); double fi(double);
void f(A& a, B& b, C& c, W& w, P& p, Q& q) {
    a = fd;  // error
    a += fd;  // error
    a - fd;  // error
    b = ti;  // error
    b = fi;  // error
    b = fo;
    b = fd;
    c = fo;  // error
    c = tf;  // error
    w = fo;  // error
    w = tf;  // error
    p = fo;  // error
    p = tf;  // error
    q = fo;  // error
    q = tf;  // error
    a = &fd;  // error
    a = tf;
}
