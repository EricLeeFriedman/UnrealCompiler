// "main" whose type is deduced.
struct Member { int main; auto f() { return main; } };
auto main() { return 0; }  // error
