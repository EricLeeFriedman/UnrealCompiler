// GNU's "case 1 ... 3:" has two constants; the statement it labels is none.
void w(int v, int x) {
    const int low = 4;
    switch (v) {
        case 0 ... 1: v + x; break;
        case 2 ... 3: x = v + 1; break;
        case low ... low + 2: ++x; break;
        case x ... 9: break;    // error
        case 10 ... x: break;   // error
    }
}
