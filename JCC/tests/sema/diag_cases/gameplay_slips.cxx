// A member function named and not called, "->" on what has no members, and "*" of "void*".
struct FThing { int V; void Go(); };
struct FActor {
    bool IsDead() const;
    int Get();
    static int Shared();
    void Slips() {
        if (IsDead) {} // error
        int A = 1 + Get; // error
        bool B = !IsDead; // error
    }
    void Fine() {
        int (FActor::*P)() = &FActor::Get;
        auto Q = Shared;
        if (IsDead()) {}
        int A = 1 + (Get)();
    }
};
void Twice(FThing** P) { P->Go(); } // error
void Once(FThing** P) { (*P)->Go(); P[0]->V = 1; }
void Deref(void* P) { *P; } // error
void Cast(void* P) { *static_cast<int*>(P) = 1; }
void Unsized() { int A[]; } // error
void Sized() { int A[] = {1}; extern int B[]; }
