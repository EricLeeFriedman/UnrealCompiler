// flags: -Werror -Wtautological-compare
struct S { bool on; };
int f(int a, int b, bool d, S s) {
    int r = 0;
    if ((a < b) > 1) r += 1;  // error
    if (2 > !a) r += 2;  // error
    if (-1 == (a < b)) r += 3;  // error
    if (d > 2) r += 4;  // error
    if (s.on == 3) r += 5;  // error
    if ((a < b) != 2) r += 6;  // error
    if ((a < b) == 1) r += 7;
    if (1 > !a) r += 8;
    if (d != 0) r += 9;
    if ((a < b) > (b < a)) r += 10;
    if (a > 2) r += 11;
    return r;
}
