// flags: -Werror -Warray-compare
struct S { char str[4]; int n; };
int one[2], two[2];
bool f(S a, S b, int* p) {
    bool r = a.str != b.str;  // error
    r = one == two;  // error
    r = one < two;  // error
    r = one == p;
    r = +one == +two;
    r = a.str == "abc";
#pragma clang diagnostic ignored "-Warray-compare"
    return one == two;
}
