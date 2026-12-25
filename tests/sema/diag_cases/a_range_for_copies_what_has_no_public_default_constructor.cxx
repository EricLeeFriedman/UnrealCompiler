// The variable of a range-based for, or of a handler, is made from what it is given: a default constructor that is private is not asked for.
struct Loc { friend struct Maker; int id; bool operator==(const Loc&) const; private: Loc(); Loc(int); };
struct It { const Loc* p; Loc operator*() const; It& operator++(); bool operator!=(const It&) const; };
struct List { It begin() const; It end() const; };
struct Plain { const Loc* begin() const; const Loc* end() const; };
class Fn { Fn() = default; friend struct Maker; public: Fn(const Fn&) = default; int v; };
class Node { protected: Node(int); Node() {} public: int k; };
struct Nodes { Node* begin(); Node* end(); };
int f(const List& l, const Plain& p, Nodes n, Fn (&fns)[3]) {
  int s = 0;
  for (Loc a : l) s += a.id;
  for (auto a : l) s += a.id;
  for (Loc a : p) s += a.id;
  for (auto a : p) s += a.id;
  for (const Loc a : p) s += a.id;
  for (Fn a : fns) s += a.v;
  for (Node a : n) s += a.k;
  for (Node& a : n) s += a.k;
  return s;
}
template <class R> int g(const R& r) { int s = 0; for (Loc a : r) s += a.id; for (auto a : r) s += a.id; return s; }
int h(const List& l, const Plain& p) { return g(l) + g(p); }
int caught() { try { throw 1; } catch (Loc a) { return a.id; } catch (Node b) { return b.k; } catch (...) {} return 0; }
void made_of_nothing() {
  Loc a;  // error
  Node b;  // error
}
