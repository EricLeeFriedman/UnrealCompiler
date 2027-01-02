void gone() __attribute__((unavailable));
void use() {
    gone(); // error
}
struct __attribute__((unavailable)) Whole {
    void inside() { gone(); }
};
int counted() __attribute__((unavailable));
int defaulted(int x = counted()) __attribute__((unavailable));
void two(int);
void two(char) __attribute__((unavailable));
void calls() { two(1); }
