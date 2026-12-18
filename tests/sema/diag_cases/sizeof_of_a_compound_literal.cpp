// GNU's sizeof of a compound literal, "sizeof (struct s){ 1, 2 }".
struct s { int a; int b; };
char x[((sizeof (struct s){ 1, 2 }) == sizeof (struct s)) ? 1 : -1];
