// flags: -Werror -Wall -Wextra -Wconstant-logical-operand -Wpointer-to-int-cast
#define true 1
struct pair { int first, second; };
struct flag { int set : 1; };

int parentheses(int a, int b, int c) {
    return a || b && c;  // error
}

int bitwise(int a, int b, int c) {
    return a & b | c;  // error
}

int subscript(char at, int *items) {
    return items[at];  // error
}

int logical_not(int a, int b) {
    int r = !a == b;  // error
    return r + (!!a == !!b) + (!a == (b > 1));
}

int constant_operand(int a) {
    int r = a && 4;  // error
    return r + (a && 1) + (a || (2 > 1)) + (a && sizeof(int) == 4);
}

void zeroed(void) {
    struct pair all = { 0 };
    struct pair one = { 1 };  // error
    struct flag f = { 0 };
    struct pair named = { .second = 2 };
    f.set = true;  // (stdbool's "true" says nothing, and any macro's 1 is taken for it)
    (void)all;
    (void)one;
    (void)f;
    (void)named;
}

int sign(int *i, int *p, unsigned limit) {
    int a = (*i == *p) < limit;
    return a + (*i < limit);  // error
}

int address(int i) {
    static int a;
    int *b = &a ?: &i;
    return *b + (&a ? 1 : 0);  // error
}

char narrowed(char *ptr) {
    return (char)ptr;  // error
}
