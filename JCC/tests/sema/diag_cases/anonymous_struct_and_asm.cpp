struct { int b; }; // error
void f() { struct { int c; }; } // error
typedef struct { int d; } T;
static union { int e; };
struct S { struct { int g; }; };
struct { int h; } v;
int x asm("bar"_s); // error
int y asm("y");
void g() {
    asm volatile("" :: );
    asm volatile("" : : : : ); // error
    asm goto("" :::: l);
l:;
}
#define M(x) x
M(
#pragma pack(push) // error
)
