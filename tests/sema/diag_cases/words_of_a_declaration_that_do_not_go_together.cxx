long long int a;
unsigned long long int b;
short double c; // error
int char d; // error
long char e; // error
signed unsigned f; // error
long double g;
unsigned float h; // error
static extern int i; // error
mutable int j; // error
virtual void k(); // error
explicit void l(); // error
int const unsigned long static m = 0;
struct A {
    mutable int a;
    mutable const int b; // error
    mutable int const* c;
    mutable static int d; // error
    mutable void e(); // error
    virtual int f; // error
    virtual static void g(); // error
    static virtual int h(); // error
    explicit A(int);
    explicit operator bool() const;
    explicit void i(); // error
    typedef unsigned char byte;
    enum class E : unsigned char { x } n;
};
int run() { return 0; }
