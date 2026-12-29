// flags: -Wempty-body
void f(int (&a)[4]) {
    for (int e : a); // error
    for (int e : a)
        ;
    for (int e : a) {}
}
