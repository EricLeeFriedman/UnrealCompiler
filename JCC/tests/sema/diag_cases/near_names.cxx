// flags: --messages
// A name one letter off from one that can be named there is suggested.
struct Base { int weight; };
struct Box : Base {
    int length;
    void grow(int by);
};
int counter;

namespace other { int hidden_value; }

int missing_one(Box b) {
    int total = 0;
    totl += b.length;     // error, meant 'total'
    b.gorw(1);            // error, meant 'grow'
    total += b.lenght;    // error, meant 'length'
    total += b.wieght;    // error, meant 'weight'
    countr = 1;           // error, meant 'counter'
    Bix c;                // error, meant 'Box'
    { int inner = 0; total += inner; }
    total += innr;        // error, meant nothing
    total += hidden_valu; // error, meant nothing
    total += b.colour;    // error, meant nothing
    return total;
}

void first(int amount) { counter = amount; }
void second() { counter = amont; }  // error, meant nothing

struct Outside : Base {
    int height;
    void set();
    void inside() { depht = 1; }  // error, meant 'depth'
    int depth;
};
void Outside::set() {
    heigth = 1;   // error, meant 'height'
    wieght = 2;   // error, meant 'weight'
}
void not_a_member() { heigth = 1; }  // error, meant nothing
