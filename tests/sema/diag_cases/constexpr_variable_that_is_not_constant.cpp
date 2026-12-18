// A constexpr variable with no value, or given another variable that is no constant, is an error.
int plain = 3;
const int five = 5;
constexpr int six = 6;
int* pointer = &plain;

constexpr int fine1 = 1;
constexpr int fine2 = five;
constexpr int fine3 = six;
constexpr int fine4 = fine1 + plain;  // (not judged: an expression)
constexpr const int* fine5 = &five;
constexpr int fine6 = sizeof(plain);

constexpr int none;           // error
constexpr int copy = plain;   // error
constexpr int* null_none;     // error

struct Data { int member; static constexpr int limit = 4; };

void function(int parameter) {
    constexpr int a = 1;
    constexpr int b = six;
    int local = 2;
    constexpr int c = local;      // error
    constexpr int d;              // error
    constexpr int e = parameter;  // error
    static constexpr int f = 3;
}

template <class T>
void in_template(T t) {
    constexpr int a = sizeof(T);
    int local = 2;
    constexpr int bad = local;
}

template <class T>
constexpr T variable_template = T();
