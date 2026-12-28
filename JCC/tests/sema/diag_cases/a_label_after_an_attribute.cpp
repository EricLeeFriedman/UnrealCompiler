// A label's name is none that has to be declared, with attributes before it too.
void f(int i) {
    if (i) goto here;
    if (i > 1) goto there;
    [[likely]] here:;
    [[maybe_unused]] [[unlikely]] there:;
}
int a[2];
int b = a[a[0]] ? nothing : 0; // error
