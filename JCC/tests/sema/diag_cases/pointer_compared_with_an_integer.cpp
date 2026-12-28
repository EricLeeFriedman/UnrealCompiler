// A pointer compared with an integer that is not a null pointer constant (C++).
void f(int i, int* p, char c) {
    (void)(i < p); // error
    (void)(p == i); // error
    (void)(p == 0);
    (void)(0 != p);
    (void)(p == nullptr);
    (void)(p <= 0L); // error
    (void)(p == c); // error
}
