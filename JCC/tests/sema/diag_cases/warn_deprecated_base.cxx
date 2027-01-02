// flags: -Werror -Wdeprecated-declarations
struct [[deprecated("x")]] S { int v; };
struct T { int v; };
struct K : S {};  // error
struct L : public T {};
struct [[deprecated]] M : S {};
struct N : virtual private S { S* same; };  // error
