__attribute__((weak)) extern "C" void weak_function();
__attribute__((visibility("default"))) __attribute__((used)) extern "C" void* exported(int);
void use() {
    weak_function();
    exported(1);
}
