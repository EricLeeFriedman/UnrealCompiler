int ok[3];
int bad[-1];  // error
struct S { int f[1 - 2]; };  // error
void g() {
    int local[-4];  // error
    int fine[2 * 2];
}
