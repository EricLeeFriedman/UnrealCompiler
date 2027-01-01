int __unaligned *p1;
int *p1;                                                            // error
int __unaligned *p2;
int __unaligned *p2;
extern int *p3;
int __unaligned *p3;                                                // error
int *p4;
int *p4;
typedef int __unaligned *U;
U p5;
extern int __unaligned *p5;
