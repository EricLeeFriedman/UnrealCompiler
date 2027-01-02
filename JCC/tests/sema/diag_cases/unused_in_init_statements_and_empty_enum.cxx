// flags: -Wunused-value -Wmissing-declarations
struct T { T(int); };
int f();
int g, h;
void k(int x) {
    if (T{f()}; f()) {}
    if (g, h; f()) {}  // error
    switch (g == 1; x) { default: break; }  // error
    for (T{1}; x;) x = 0;
}
enum {};  // error
enum Named {};
enum : int {};
typedef enum {} Empty;
