struct one { int a; int values[]; };
struct one x = {5, {1, 2, 3}};
struct one x2 = {5, 1, 2, 3};
struct nest { struct one z; };
struct nest n1 = { { 1, {} } };
struct nest n2 = { { 1, { 2 } } };                              // error
struct one many[1] = { { 1, { 2 } } };                          // error
struct one named = { .values = {2, 3} };
struct one plain = { .values = 2 };                             // error
struct one element = { .values[2] = 1 };                        // error
struct nest deep = { .z.values = { 2, 3 } };                    // error
struct united { int a; union { int b; char text[]; }; } u = { .a = 1, .text = { 'c' } };   // error

void locals(void) {
    struct one a = {5, {1, 2, 3}};                              // error
    struct one b = {5};
    struct one c = {.a = 5};
    static struct one d = {5, {1, 2, 3}};
    (void)(struct one){2, {3, 4}};                              // error
    (void)(struct one){2};
}

void cases(int i) {
    switch (i) {
        case 1.5f ... 3: break;                                 // error
        case 4 ... "a": break;                                  // error
    }
    switch (i) {
        case 10 ... 20: break;                                  // error
        case 11: break;
        case 30: break;
        case 31 ... 40: break;
        case 35 ... 50: break;                                  // error
    }
}

int a;
void expressions(void) {
    a = ({ (void)a; });                                         // error
    a = ({ int x = 1; (void)x; });                              // error
    a = ({ int y = 1; y; });
}

typedef __builtin_va_list list;
void arguments(int n, list p, list *q, void *v) {
    (void)__builtin_va_arg(p, int);
    (void)__builtin_va_arg(*q, int);
    (void)__builtin_va_arg((char *)0, int);                     // error
    (void)__builtin_va_arg(v, int);                             // error
}
