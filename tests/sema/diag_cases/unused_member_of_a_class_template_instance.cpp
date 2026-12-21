// A member function's definition of a class template is instantiated only where it is used: one that cannot work for
// the type the class is made for, and is not used, is no error.
template <class T> struct Box {
    T value;
    int used() { return 1; }
    int unused_call() { return no_such_function(value, 1); }
    int unused_overload() { return takes_a_pointer(value); }
    int unused_member() { return value.nothing; }
    void unused_both() { helper(2, 3, 4); }
};
void takes_a_pointer(char*);
void helper(int);
void two(int, int);
int main_use() { Box<int> b = {}; return b.used(); }
template <class T> struct Wrapper {
    void via_pattern() { two(1.5); }  // error
    void never() { two(2.5); }
};
void use2() { Wrapper<int> w = {}; w.via_pattern(); }
