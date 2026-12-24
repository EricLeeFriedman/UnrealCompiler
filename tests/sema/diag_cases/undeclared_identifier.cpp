// A name no declaration in the program has is an error, used as a value or called.
int g;
namespace N { int inner; void fn(int); }
struct Base { int base_member; void base_fn(); };
struct S : Base {
    int own;
    void member() {
        own = base_member;
        base_fn();
        own = missing_in_member;      // error
        missing_call_in_member(1);    // error
    }
};
enum E { First, Second };

int valid(int p) {
    int local = p + g + First;
    N::fn(local);
    using namespace N;
    local += inner;
    for (int i = 0; i < 3; ++i) local += i;
    return local + __LINE__;
}

void wrong(int p) {
    int a = undeclared_variable;   // error
    undeclared_assign = 3;         // error
    a = p + not_there;             // error
    no_such_function(a);           // error
    no_such_function_no_args();    // error
}

template <class T>
void in_template(T t) {
    undeclared_in_template(t);
    (void) undeclared_value;       // error
}
