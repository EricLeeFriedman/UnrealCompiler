int f() { return int; } // error
void g() {
    float x = 0;
    x = float; // error
    int y = sizeof(int) + int(2) + int{3};
}
