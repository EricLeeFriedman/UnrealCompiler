// A variable of a namespace (or a data member) given a value that cannot be converted to its type.
struct Class { int member; };
int number = 3;
int* null1 = 0;
int* null2 = nullptr;
bool flag1(nullptr);
bool flag2 = true;
double ratio = 1;
int* pointer = &number;
const char* text = "a";
long wide = 'a';

int* fine9 = false;
int* bad1 = true;        // error
bool bad2 = nullptr;     // error
int* bad3 = 1.5;         // error
int bad4 = &number;      // error
void local() {
    bool bad5 = nullptr; // error
    bool good(nullptr);
}
