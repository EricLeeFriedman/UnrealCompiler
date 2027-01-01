// flags: --messages
// What the message and its notes name.
struct Name {};
struct Text {};
struct List { void Add(const Name&); void Add(int, int); };
struct Maker { Maker(const Name&); };
void take(int*);
void t(List l, Text x, const int v) {
    l.Add(x);  // error
    l.Missing();  // error
    Maker m{x};  // error
    v.Num();  // error
    take(x);  // error
}
// says: does not convert to its parameter: 'Text' to 'const Name &'
// says: there is no member named 'Missing' in 'List'
// says: no constructor of this class can take these arguments: 'Maker'
// says: '.' and '->': 'const int'
// says: does not convert to its parameter: 'Text' to 'int *'
