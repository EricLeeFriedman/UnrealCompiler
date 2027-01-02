// "()" after an object of a class that is only declared.
struct V;
V* g();
struct W { V* p; V& q; void h() {
    (*p)(*this);  // error
    q(1);  // error
} };
void k() { (*g())(); }  // error
