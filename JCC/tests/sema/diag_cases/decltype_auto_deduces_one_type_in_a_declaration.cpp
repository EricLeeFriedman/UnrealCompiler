// "decltype(auto)" stands for one type in all the declarators of a declaration.
void f() {
    decltype(auto) j = 1, k = 2.0; // error
    const int c = 0;
    decltype(auto) a = c, b = 1; // error
    int i = 0;
    decltype(auto) d = 1, e = 2;
    decltype(auto) g = (i), h = (i);
}
