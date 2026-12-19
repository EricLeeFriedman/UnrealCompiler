int i __attribute__((flatten)); // error
void f() __attribute__((flatten));
int g(int __attribute__((no_split_stack)), int); // error
struct A {
    int member __attribute__((flatten)); // error
    void method() __attribute__((flatten));
};
int j [[gnu::flatten]]; // error
[[gnu::flatten]] void h();
