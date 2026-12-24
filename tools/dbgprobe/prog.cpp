extern "C" int printf(const char*, ...);
__declspec(noinline) int stop(int x) {
    return x + printf("at %d\n", x);
}
struct Holder {
    int kept;
    __forceinline int inner(int a) {
        int twice = a * 2 + kept;
        return stop(twice) + 1;
    }
};
__forceinline int outer(int a) {
    Holder holder = {a};
    int made = holder.inner(a + 1);
    return made + a + 2;
}
int main(int argc, char**) {
    int result = 0;
    for (int i = 0; i < 2; i++)
        result += outer(argc + i);
    printf("result %d\n", result);
    return result == 32 ? 0 : 1;
}
