// predefines: #define __STDC_VERSION__ 201710L
// "#pragma clang diagnostic" silences C's errors that are warnings turned into errors, where it says.
void of_int(int);
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wimplicit-function-declaration"
#pragma clang diagnostic ignored "-Wincompatible-function-pointer-types"
void quiet(void) {
    first(1);
    void (*p)(float) = of_int;
    p = of_int;
}
#pragma clang diagnostic pop
void loud(void) {
    second(1);                               // error
    void (*p)(float) = of_int;               // error
}
#pragma clang diagnostic push
#pragma GCC diagnostic warning "-Wimplicit-function-declaration"
void warned(void) { third(); }
#pragma clang diagnostic ignored "-Wimplicit-function-declaration"
#pragma clang diagnostic error "-Wimplicit-function-declaration"
void again(void) { fourth(); }               // error
#pragma clang diagnostic pop
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Weverything"
void nothing_said(void) { fifth(); void (*p)(float) = of_int; (void)p; }
#pragma clang diagnostic pop
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wmost"
void most_unsaid(void) {
    sixth();
    void (*p)(float) = of_int;               // error
    (void)p;
}
#pragma clang diagnostic pop
