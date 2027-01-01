// The usual "operator delete" is the one a delete expression calls, whatever placement ones there are.
struct Placed {
    void operator delete(void*) = delete;
    void operator delete(void*, void*) {}
};
void drop(Placed* p) { delete p; }  // error

struct Usual {
    void operator delete(void*, void*) = delete;
    void operator delete(void*) {}
};
void drop(Usual* p) { delete p; }
