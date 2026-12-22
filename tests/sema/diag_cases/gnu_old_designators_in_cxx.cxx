// GNU's old designator "member: value" in a C++ braced list.
struct S { int x; int y; };
S a = { x: 1, y: 2 };
S b = { y: 3 };
S c = { 1, 2 };
int main() {
    S d = { x: 4 };
    return d.x + a.y + b.y + c.x;
}
