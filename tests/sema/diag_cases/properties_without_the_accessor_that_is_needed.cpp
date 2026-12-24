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
