// flags: -Wformat
// A scoped enumeration passed to printf is said under -Wformat-pedantic alone, as clang 20 has it.
extern "C" int printf(const char*, ...);
enum class E : int { A };
void f(E e) {
    printf("%d", e);
    printf("%s", e);
    printf("%d", "x"); // error
}
