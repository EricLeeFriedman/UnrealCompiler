extern "C" int printf(const char*, ...);
__declspec(noinline) int stop(int x) {
    return x + printf("at %d\n", x);  // stop-here
}
struct Holder {
    int kept;
    __forceinline int inner(int a) {
        int twice = a * 2 + kept;
        return stop(twice) + 1;  // inner-call
    }
};
__forceinline int outer(int a) {
    Holder holder = {a};
    int made = holder.inner(a + 1);  // outer-call
    return made + a + 2;     // outer-return
}
int main(int argc, char**) {
    int result = 0;
    for (int i = 0; i < 2; i++)
        result += outer(argc + i);  // main-outer
    printf("result %d\n", result);
    return result == 32 ? 0 : 1;
}
