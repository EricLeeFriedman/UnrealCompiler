// A throw operand of ?: takes the type and category of the other operand.
struct Pinned {
    Pinned(const Pinned&) = delete; // plain-data-ok: test of a non-copyable type
    Pinned();                       // plain-data-ok: test of a non-copyable type
};
Pinned pinned;
int pick(bool x) { return x ? 23 : throw 1; }
Pinned& keep(bool b) { return b ? pinned : throw 42; }
void both(bool x) { x ? throw 1 : throw 2; }
