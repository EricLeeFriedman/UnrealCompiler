// flags: -Wsizeof-array-argument
// "S* p [[maybe_unused]]": the brackets after the name are an attribute, not an array's.
struct Never;
void f(struct Never* p [[maybe_unused]]);
void g(struct Never p[]);  // error
int h(const int* p [[maybe_unused]], int q[4]) {
    int a = (int)sizeof(p);
    int b = (int)sizeof(q);  // error
    return a + b;
}
