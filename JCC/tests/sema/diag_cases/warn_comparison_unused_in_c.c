// flags: -Werror -Wunused-value
void f(int a) {
    a == 1;  // error
    (a < 2);  // error
    a + 1;  // error
}
