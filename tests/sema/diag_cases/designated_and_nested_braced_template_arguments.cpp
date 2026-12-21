// A class template argument written as a list in braces with designators, or with braces left
// out of a member that is itself a class.
struct S {
    int a;
    int b;
};

struct W {
    int i;
    S s;
};

template <S p> void fnc() {}

template <S s> struct X {};
template <W w> struct Y {};

void f() {
    fnc<{.a = 10, .b = 20}>();
    fnc<{10, 20}>();
    X<{.a = 1, .b = 2}> x;
    X<{1, 2}> x2;
    Y<{1, 2, 3}> y;
    Y<{.i = 1, .s = {2, 3}}> y2;
    (void)x;
    (void)x2;
    (void)y;
    (void)y2;
}
