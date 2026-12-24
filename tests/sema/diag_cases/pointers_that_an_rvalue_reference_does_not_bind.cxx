// "const int*&&" is not bound to a variable of type "int*": the types are similar, so no temporary is made.
extern int* pointer;
extern void* nothing;
extern int** deep;
void one(const int*&&);
void two(const void*&&);
void three(const int* const&&);
void four(const int* const*&&);
void constant(const int* const&);
void calls() {
    one(pointer);    // error
    two(nothing);    // error
    three(pointer);  // error
    four(deep);      // error
    two(pointer);
    one(static_cast<int*>(pointer));
    one(nullptr);
    constant(pointer);
}
