typedef int Number;
struct Number;              // error
struct Real;
typedef struct Real Real;
struct Real;
void take(int);
void body() {
    int take(int);          // error
}
void other() {
    void take(int);
    void take(long);
}
