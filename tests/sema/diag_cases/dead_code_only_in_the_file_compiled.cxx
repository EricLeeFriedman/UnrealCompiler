// flags: -Wunreachable-code-aggressive
// clang looks for dead code in the file compiled only, not in the sources a unity file includes.
void run();
bool here() {
    run();
    return true;
    return false;  // error
}
int also(int kind) {
    switch (kind) {
        case 1:
            return 2;
            break;  // error
        default:
            return 3;
    }
    run();
}
# 1 "included.cpp" 1
bool there() {
    run();
    return true;
    return false;
}
int there_too(int kind) {
    while (kind) {
        break;
        run();
    }
    return kind;
}
