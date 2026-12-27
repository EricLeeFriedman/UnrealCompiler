// Lists in braces given to overloaded functions: what narrows, what fits none and what is ambiguous.
struct Unused;
struct One { int a; };
struct Three { int v[3]; };
struct Two { int a; int b; };
struct Whole { Whole(int); };
struct Text { Text(const char*); Text(int, int = 0); };
void rows(const int (&)[2]); void rows(Unused&, Unused&);
void lists(const int (&)[2][2]); void lists(Unused*);
void members(Three); void members(Unused*);
void of_two(Two); void of_two(Unused*);
void tied(Text); void tied(const Whole&);
void nothing(const int (&)[3]); void nothing(const int&);
struct Alone { Alone(); Alone(const Alone&) = delete; };
void itself(const char (&)[3]); void itself(Unused*);
void unbounded(const int (&)[]); void unbounded(Unused*);
void row(const int (&)[2][2]); void row(Unused*);
void itself(const Alone&); void itself(Unused&, Unused&);
int i; unsigned u; double d; One one; Alone alone; char two[3]; int whole[2]; int square[2][2];
void calls() {
    rows({1, i});
    rows({1, d}); // error
    rows({u, 1}); // error
    rows({1, 2.5}); // error
    lists({{1, 2}, {i, i}});
    lists({{1, 2}, {i, u}}); // error
    lists({{1, 2, 3}}); // error
    lists({i}); // error
    members({i, i});
    members({i, u}); // error
    members({one}); // error
    members({{i, i, i}});
    members({i, i, i, i}); // error
    of_two({i});
    of_two({i, "text"}); // error
    of_two({i, i, i}); // error
    tied({i}); // error
    tied({{i}}); // error
    nothing({}); // error
    nothing({i, i});
    itself({two});
    itself({alone});
    unbounded({whole});
    row({square});
    rows({whole});
    row({whole});  // error
}
