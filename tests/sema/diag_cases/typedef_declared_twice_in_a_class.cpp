// flags: --strict
struct S {
    typedef struct A {} A;
    typedef int N;
    typedef struct B B;
    typedef A A; // error
    typedef N N; // error
    struct C {};
    typedef struct C OtherC;
    typedef OtherC C;
};
typedef int G;
typedef int G;
int run() { return 0; }
