// A qualifier added to a member pointer's pointee needs "const" at every level before it ([conv.qual]).
struct A {};
void ok1(int const A::* const A::* p);
void bad1(int const A::* A::* const A::* p);
void test(int A::* A::* pp, int A::* A::* A::* ppp) {
    ok1(pp);
    bad1(ppp);  // error
}
