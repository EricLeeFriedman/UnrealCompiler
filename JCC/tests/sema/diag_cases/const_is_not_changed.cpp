struct V { int n; void Set(int); };
struct S {
    int Count; V Inner; int Arr[3]; const int Fixed; int* Ptr; const int* Seen;
    void f() const { Count = 1; }  // error
    void g() const { ++this->Count; }  // error
    void h() const { Inner.n = 2; }  // error
    void i() const { Inner.Set(2); }  // error
    void j() const { Arr[0] = 1; }  // error
    void k(const V& v) const { v.n = 1; }  // error
    void l() { Fixed = 1; }  // error
    void m() const { *Ptr = 1; Ptr[1] = 2; }
    void n() const { *Seen = 1; }  // error
    void o() { Count = 1; Inner.Set(1); }
};
