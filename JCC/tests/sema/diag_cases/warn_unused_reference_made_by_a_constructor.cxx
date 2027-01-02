// flags: -Wunused-variable
struct Name { Name(const char*); int x; };
void f() {
    const Name& made = "ToolBar";
    const char* text = "x"; // error
    const int& number = 5; // error
    const Name& from = "y";
}
