// flags: -Werror -Wparentheses -Wchar-subscripts
bool ready();

int chosen(int x, int y, const int* at) {
    int a = x + ready() ? 1 : 2;  // error
    int b = x * (x == y) ? 1 : 2;  // error
    int c = x << !y ? 1 : 2;  // error
    int d = x - (x && y) ? 1 : 2;  // error
    int e = x & (at ? 1 : 0) ? 1 : 2;
    int f = (x + ready()) ? 1 : 2;
    int g = x + y ? 1 : 2;
    int h = x == y ? 1 : 2;
    int i = x + (ready() ? 1 : 2);
    return a + b + c + d + e + f + g + h + i;
}

int reversed(char at) {
    int items[4] = {};
    return at[items];  // error
}
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wparentheses"
int told_not_to(int x, bool ok) { return x + ok ? 1 : 2; }
#pragma clang diagnostic pop
int told_again(int x, bool ok) { return x + ok ? 1 : 2; }  // error
