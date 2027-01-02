// flags: --messages
// The texts name what is wrong: which of '.' and '->', that a returned value is the function's.
struct Held { int x; };
void pointed(Held* at) { at.x = 1; }  // error
int returned(Held held) { return held; }  // error
// says: this is a pointer, so its members are reached with '->', not '.'
// says: cannot be converted to what the function returns
