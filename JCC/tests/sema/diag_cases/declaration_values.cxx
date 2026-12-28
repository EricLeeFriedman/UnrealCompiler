// One value for a scalar, one type for "auto", and what a definition must repeat.
void Scalars() {
    int A(1, 2); // error
    int* B = new int(1, 2); // error
    float C = float(1, 2); // error
    int D((1, 2));
    int E[2](1, 2);
}
struct FHolder {
    int X;
    FHolder() : X(1, 2) {} // error
};
int GTwo(1, 2); // error
void Autos() {
    auto A = 1, B = 2.0; // error
    auto C = 1, *D = &C;
    auto E = 1.0f, F = 2.0f;
}
auto Braces() { return {1}; } // error
struct IThing { virtual void A() = 0; };
template<class T> void MakeOne() { T Value; } // error
void UseAbstract() { MakeOne<IThing>(); }
struct FQuiet { void F() noexcept; void G(); };
void FQuiet::F() {} // error
void FQuiet::G() {}
struct FRight { void F() noexcept; };
void FRight::F() noexcept {}
int SizeVoid() { return sizeof(void); } // error
int SizePointer() { return sizeof(void*) + alignof(void*); }
