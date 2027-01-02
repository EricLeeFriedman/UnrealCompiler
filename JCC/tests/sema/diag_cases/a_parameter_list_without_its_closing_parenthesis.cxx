// flags: --messages
// A list of parameters that begins with "const" is one, whatever follows it.
struct Vec { float x; };
void move(const Vec& by {  // error
}
// says: expected ')' after the parameters
