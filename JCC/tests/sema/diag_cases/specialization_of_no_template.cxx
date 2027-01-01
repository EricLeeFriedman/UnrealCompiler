// A specialization needs a template, and a using-declaration what the name is a member of.
struct S {};
bool operator==(S, S);
template <> bool operator==(S, S) { return true; } // error
template <> void nothing(int) {} // error
void g(int);
template <> void g(int) {} // error
template <class T> bool operator<(T, T);
template <> bool operator<(S, S) { return true; }
struct D {}; struct B : D { using operator=; }; // error
