// A scoped enumerator named alone, and a class template named without its arguments.
enum class Mode { Idle, Busy };

struct Machine {
    Mode mode;
    int a() const { return Idle; }  // error
    Mode b() const { return Mode::Idle; }
    int c();
};
int Machine::c() { return Busy; }  // error

enum class Shared { Token };
namespace other {
int Token;
struct User { int get() const { return Token; } };
}

template <class T> struct Box { T value; };
struct Holds {
    Box* pointer;       // error
    Box<int> fine;
};
void by_reference(const Box& box);  // error
Box* make_one();                    // error
typedef Box* BoxPointer;            // error
struct Derived : Box {};            // error
struct Specific : Box<int> {
    Box* itself;
    Box get() const;
    void take(const Box& other);
};
void Specific::take(const Box& other) {}
template <class T> struct Node {
    Node* next;
    Node* head(Node& from) { return &from; }
};
template <template <class> class C> struct Holder {};
Holder<Box> holder;
void locals() {
    Box<int> full = {1};
    Box copy = full;
}

class Hidden;
namespace friends {
class Keeper {
    template <class T> friend class Hidden;
    Hidden* kept;
};
}
