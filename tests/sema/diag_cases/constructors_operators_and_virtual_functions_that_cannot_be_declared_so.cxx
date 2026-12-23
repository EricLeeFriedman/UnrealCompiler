struct A {
    A() = default;
    A(const A&) = default;
    A(A&&) = default;
    A(int) = default; // error
    A(A); // error
    A(A, int); 
    A(A, long = 1); // error
    A(char) const; // error
    ~A(int); // error
    int operator int(); // error
    operator long(int); // error
    int f() = default; // error
    A& operator=(const A&) = default;
    A operator+(A, A); // error
    A operator-();
    A operator++(int);
    A operator--(char); // error
    bool operator!(int); // error
    static void g() const; // error
    void* operator new(unsigned long long);
    int operator new[](unsigned long long); // error
};
int operator*(A, A);
int operator*(A, A, A); // error
int operator=(A, A); // error
void free_function() const; // error
struct B {
    virtual void a();
    virtual void b() final;
    virtual int c();
    virtual B* d();
    void e() override; // error
    void f() = 0; // error
    virtual void g() = 0;
    virtual ~B();
};
struct C : B {
    void a() override;
    void b(); // error
    long c(); // error
    C* d() override;
    void a(int) override; // error
    void g() final;
    ~C() override;
};
template <class T> struct D : T {
    void a() override;
    D(T);
};
template struct D<B>;

struct Outside {
    Outside(const Outside&);
    Outside(Outside&&);
};
inline Outside::Outside(const Outside&) = default;
inline Outside::Outside(Outside&&) = default;
template <class T, int N> struct Special {};
template <> struct Special<int, 2> {
    Special(const Special&) = default;
    Special(Special<int, 3>);
};
int run() { return 0; }
