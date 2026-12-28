typedef int A alignas(4); // error
alignas(double) void f(); // error
struct S {
    alignas(8) void g(); // error
    alignas(8) int m;
};
struct alignas(16) T {};
void h(alignas(8) int x) { alignas(16) int y; } // error
alignas(8) int z;
