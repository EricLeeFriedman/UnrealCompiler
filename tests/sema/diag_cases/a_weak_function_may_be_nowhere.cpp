// flags: -Wpointer-bool-conversion
void imported() __attribute__((weak_import));
void weak() __attribute__((weak));
void plain();
bool a = imported;
void f() {
    if (imported) {}
    if (weak) {}
    if (plain) {}  // error
}
