static enum { } u1;
enum { A1 } g1;
int use_u() { return static_cast<int>(u1) + g1; }
