// flags: -Werror -Wtautological-compare
struct S { bool on; };
int f(int a, int b, bool d, S s) {
    if ((a < b) > 1) return 1;  // error
    if (2 > !a) return 2;  // error
    if (-1 == (a < b)) return 3;  // error
    if (d > 2) return 4;  // error
    if (s.on == 3) return 5;  // error
    if ((a < b) != 2) return 6;  // error
    if ((a < b) == 1) return 7;
    if (1 > !a) return 8;
    if (d != 0) return 9;
    if ((a < b) > (b < a)) return 10;
    if (a > 2) return 11;
    return 0;
}
