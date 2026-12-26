// An argument that a reference to one class and one to another are both bound to, each by an object that another function makes: neither
// is better, whatever kind of reference it is. And objects that nothing can make.
struct Plain {};
struct One { template <class T> One(T); };
struct Two { Two(const Plain&); };
void unrelated(One&&);
void unrelated(const Two&);

struct Source { operator Plain() const; };
struct Below : Plain { Below(const Source&); };
void related(const Plain&);
void related(Below&&);

struct Any { template <class T> operator T() const; };
void anything(const Plain&);
void anything(int&&);

struct Moved { Moved(); Moved(Moved&&); };
struct Holds : Moved {};
struct More : Holds {};
struct Takes { template <class T> Takes(T); };
struct Same : Takes { using Takes::Takes; };
void taken(Same);

struct Heir;
struct Giver { operator Heir() const; };
struct Taker { Taker(Giver); };
struct Heir : Taker { using Taker::Taker; };
void heir(Heir);
void heir_bound(const Heir&);

static_assert(!__is_constructible(Holds, Holds&));
static_assert(!__is_constructible(Holds, More&));
static_assert(!__is_constructible(Holds, const More&));
static_assert(__is_constructible(Holds, More));
static_assert(!__is_constructible(Moved, const More&));

void calls(Plain p, Source s, const Any a, const Giver g, Giver h, Same same) {
    unrelated(p);  // error
    related(s);  // error
    anything(a);  // error
    heir(g);
    heir(h);
    heir_bound(g);
    taken(same);
    taken(1);
}
