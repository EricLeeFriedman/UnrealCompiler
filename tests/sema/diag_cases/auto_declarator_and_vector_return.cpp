// "auto (*p)[3]" declares; a function whose return type has GNU's vector_size attribute.
#define vector __attribute__((vector_size(16)))
vector unsigned int pick(int a) {
    vector unsigned int mask = a ? (vector unsigned int){ 1, 2, 3, 4 } : (vector unsigned int){0};
    return mask;
}
void g() {
    int a[3];
    auto (*p)[3] = &a;
    auto (&r)[3] = a;
    (void)p;
    (void)r;
}
