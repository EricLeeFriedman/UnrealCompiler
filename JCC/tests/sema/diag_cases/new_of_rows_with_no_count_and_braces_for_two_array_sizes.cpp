int (*rows_of_new(int n))[2] {
    int (*p)[2] = new int[][2]{{4, 7}, {7, 8}, {}};
    delete[] p;
    p = new int[n][2];
    delete[] p;
    p = new int[][2];  // error
    return p;
}
struct P { int x; };
int sized(const P (&)[2]);
int sized(const P (&)[3]);
int either() { return sized({{4}, {2}}); }
