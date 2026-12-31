// A file cut off inside __except.
int decide(int, int);
void quiet() {
    __try {
    } __except (decide((int), 0  // error
