// An alignment given as a number that is none.
alignas(3) int a;  // error
__declspec(align(3)) struct S { int x; } s;  // error
alignas(-4) int b;  // error
alignas(16) int ok1; __declspec(align(64)) int ok2;
