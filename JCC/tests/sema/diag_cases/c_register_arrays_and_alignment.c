void f(void) {
    register int array[10];
    (void)sizeof(array);
    (void)sizeof array;
    int *vp = array;                                                // error
    int val = array[0];                                             // error
    register int scalar = 1;
    int y = scalar + 1;
}
struct F;
void g(struct F);
void g(struct F x) { }                                              // error
struct H;
void h(struct H *x) { }
struct D { int a; };
void i(struct D d) { }
int A0;
_Alignas(8) int A0;
_Alignas(8) int A1;
int A1;                                                             // error
_Alignas(8) long long A2 = 12;
extern long long A2;
long long A3 = 12;                                                  // error
_Alignas(_Alignof(long long)) long long A3;
_Alignas(8) int A4;
_Alignas(16) int A4;                                                // error
_Alignas(16) int A5;
_Alignas(16) int A5;
extern int A6;
_Alignas(16) int A6 = 1;
_Alignas(8) char buf[8];
_Alignas(32) int A7; _Alignas(8) extern int A8; _Alignas(8) int A8;
