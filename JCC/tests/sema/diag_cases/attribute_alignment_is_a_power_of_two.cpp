int a __attribute__((aligned(3))); // error
int b __attribute__((aligned(0x200000000))); // error
int c __attribute__((aligned(16)));
int d __attribute__((aligned(0x40u)));
struct __attribute__((aligned(sizeof(int) * 2))) E { int x; };
