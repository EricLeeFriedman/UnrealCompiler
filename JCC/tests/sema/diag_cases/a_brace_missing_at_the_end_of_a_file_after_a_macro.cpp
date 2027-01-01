// The '}' left out at the end of a file is said at the end of the file, not where the last macro is written.
#define API __declspec(dllimport)
struct API Used {
    int a;
};
struct Open {
    void f() {}

void g() {}  // error
