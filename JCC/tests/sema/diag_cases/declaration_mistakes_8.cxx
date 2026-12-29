// 'auto' as a typedef's type, storage in a condition and a type in a capture list.
typedef auto Vague; // error
auto trailing() -> int;
typedef auto Returns() -> int;
void conditions() {
    if (static int kept = 1) {} // error
    if (static int before = 0; before) {}
    for (static int i = 0; i < 1;) {}
}
struct Kind {};
void captures() {
    [Kind] {}(); // error
    int Kind = 1;
    [Kind] {}();
}
