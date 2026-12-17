struct Opaque;
struct Defined { int x; };
void f() {
    unsigned long a = sizeof(Defined);
    unsigned long b = sizeof(Opaque*);
    unsigned long c = sizeof(Opaque);  // error
    unsigned long d = alignof(Opaque);  // error
    unsigned long g = sizeof(Defined[2]);
}
