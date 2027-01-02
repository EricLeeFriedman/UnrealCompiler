// "struct B" and no ';' before the next class: told at the name, where it was forgotten.
struct Forward;
struct Later  // error

struct A { struct Later *p; };
