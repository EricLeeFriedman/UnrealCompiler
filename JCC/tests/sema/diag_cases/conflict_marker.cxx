// A marker a merge left: told once, the first side kept.
void g(int);
void f() {
<<<<<<< HEAD // error
    g(1);
=======
    g(2);
    broken(;
>>>>>>> other
    g(3);
}
