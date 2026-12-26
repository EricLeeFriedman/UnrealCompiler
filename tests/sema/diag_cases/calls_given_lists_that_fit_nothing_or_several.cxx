// A call given a list in braces that makes no parameter, or that makes those of several functions equally well, is an error.
namespace std {
template <class T> class initializer_list {
    const T* first;
    const T* last;
};
}
struct S { S(int); };
struct Pair { int x; int y; };
struct Point { int x; int y; };

void one_number(int);
void three(const int (&)[3]);
void pointers(int* (&&)[2]);
void texts(std::initializer_list<const char*>);
void rows(const int (&)[2][2]);
void aggregate(Pair);
void several(const S (&)[2]);
void several(const S (&)[1]);
void lengths(const int (&)[2]);
void lengths(const long (&)[2]);
void either(Pair);
void either(Point);
void rest(int, ...);
void rest(double, int);
void both(long, ...);
void both(short, ...);
void unknown_bound(int (&&)[]);
void writable(char*);

void valid(int* p, const volatile int cv, int i) {
    one_number({1});
    three({1, 2, 3});
    three({});
    pointers({p, nullptr});
    pointers({0});
    texts({"ab", "cd"});
    rows({{1, 2}, {3, 4}});
    aggregate({1, 2});
    several({1, 2});
    lengths({cv});
    lengths({i, i});
    unknown_bound({1});
    writable({"ab"});
    rest(1);
    rest(1.5, 2);
    both(1L, p);
    either(Pair{1, 2});
}

void wrong(int* p, int i, S s) {
    one_number({1, 2});           // error
    three({1, 2, 3, 4});          // error
    three({p});                   // error
    pointers({i});                // error
    texts({p});                   // error
    rows({{1, 2, 3}, {4}});       // error
    aggregate({1, 2, 3});         // error
    aggregate({{1, 2}, 3});       // error
    lengths({s});                 // error
    lengths({1.0f, p});           // error
    unknown_bound({});            // error
    either({1, 2});               // error
    rest(1, 2);                   // error
    both(1, p);                   // error
}
