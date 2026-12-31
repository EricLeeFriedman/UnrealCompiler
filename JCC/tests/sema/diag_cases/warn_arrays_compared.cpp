// flags: -Werror -Wtautological-compare
struct Name { char text[8]; int id[2]; };

int same(const Name& a, const Name& b, const char* at) {
    int x[2] = {};
    int y[2] = {};
    int rows[2][3] = {};
    int n = x == y;  // error
    n += (x) < (y);  // error
    n += x == x;  // error
    n += a.text != b.text;
    n += rows[0] == rows[1];
    n += x == +y;
    n += at == a.text;
    n += x[0] == y[0];
    int (&r)[2] = y;
    n += r == x;
    return n;
}
