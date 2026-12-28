// A reference variable must be initialised where it is declared; a member, an extern declaration,
// a parameter, a range-for variable and a handler's are not.
extern int& declared_elsewhere;
int target = 0;
int& bound = target;
struct Holder {
    int& member;
    static int& shared;
};
void takes(int& parameter);
int& returns();

int& unbound;           // error
void local() {
    int a = 0;
    int& fine = a;
    int& loose;         // error
    int& x = a, & y;    // error
    int values[2] = {};
    for (int& v : values) (void) v;
    try { } catch (const int& e) { (void) e; }
    if (int& c = a) (void) c;
    (void) fine; (void) x;
}
