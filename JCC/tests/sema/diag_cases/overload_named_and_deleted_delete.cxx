// A statement naming one of several functions without calling it, and "delete" of a class whose operator delete is deleted.
void two(int);
void two(double);
void one(int);
void named(int n) {
    two;    // error
    (two);  // error
    one;
    (void)n;
    two(n);
    void (*p)(int) = two;
    p(n);
}
struct Kept { void operator delete(void*) = delete; };
struct Freed { void operator delete(void*); };
void drop(Kept* k, Freed* f, Kept* kept) {
    delete f;
    delete k;  // error
    ::delete kept;
}
