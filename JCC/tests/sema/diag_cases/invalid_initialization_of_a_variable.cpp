// A variable of a number or a pointer made from a value that cannot be converted to it is an error.
struct S {};
struct Conv { operator int() const; };
struct Ptr { operator char*() const; };
struct Base {};
struct Derived : Base {};
enum E { A };

void valid(int i, float f, void* vp, char* cp, S s, Conv c, Ptr p, Derived* d, int* ip) {
    int a = f;
    float b = i;
    char* c1 = 0;
    char* c2 = nullptr;
    void* v1 = cp;
    Base* b1 = d;
    int c3 = c;
    char* c4 = p;
    const int* c5 = ip;
    bool flag = cp;
    E e = A;
    int j = e;
    int k(f);
    long l = 'a';
    double dd = 1;
    a = f;
    cp = 0;
    vp = cp;
    cp = p;
    ip = ip;
    a = c;
}

void wrong(int i, float f, void* vp, char* cp, S s, Base* bp, double* dp) {
    float a = cp;       // error
    char* b = f;        // error
    int c = s;          // error
    char* d = s;        // error
    Derived* e = bp;    // error
    char* g = vp;       // error
    int* h = dp;        // error
    int k(s);           // error
    char* m = 1;        // error
    f = cp;             // error
    cp = f;             // error
    i = s;              // error
    cp = s;             // error
    dp = cp;            // error
    bp = dp;            // error
}

template <class T>
void in_template(T t) {
    int* p = 1.5f; // error
}
