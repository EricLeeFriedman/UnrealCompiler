// __declspec(property): a use that needs the accessor the property does not declare is an error,
// and a property has no address.
struct S {
    int y;
    int Get() { return y; }
    void Put(int v) { y = v; }
    __declspec(property(get=Get)) int read;
    __declspec(property(put=Put)) int written;
    __declspec(property(get=Get,put=Put)) int both;
    int list[];
};

void f(S& s) {
    s.written = 1;
    int a = s.read + s.both;
    s.both = a;
    s.read = 1; // error
    int b = s.written; // error
    s.read += 1; // error
    s.written++; // error
    int* p = &s.both; // error
}

// What is assigned to a property, or subscripted, is no value of its own: nothing here reads one that has no get.
struct Accessed {
    int Get() { return 1; }
    void Put(int v) {}
    int GetAt(int i) { return i; }
    void PutAt(int i, int v) {}
    __declspec(property(put=Put)) int w;
    __declspec(property(get=GetAt)) int ra[];
    __declspec(property(put=PutAt)) int wa[];
    __declspec(property(get=GetAt,put=PutAt)) int rw[];
    void m() { w = 1;
 (w) = 2;
 this->w = 3;
 wa[1] = 4;
 (wa[2]) = 5;
 int k = ra[3];
 rw[1] += 2; }
};
void stored(Accessed& s, Accessed* p) { s.w = 1;
 (s.w) = 2;
 p->wa[1] = 4;
 (s.wa)[1] = 3;
 int k = s.ra[3] + p->rw[2];
 s.w = s.ra[1];
 auto l = [&]{ s.w = 1;
 s.wa[2] = s.ra[1]; }; l(); }
