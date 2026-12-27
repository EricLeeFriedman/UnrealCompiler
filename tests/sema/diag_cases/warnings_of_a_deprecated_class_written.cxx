// flags: -Wdeprecated-declarations
struct [[deprecated]] Old { int x; };
Old wg; // error
Old* wf(); // error
void wh(Old x); // error
struct Wi { Old o; }; // error
typedef Old Olt; // error
using Olu = const Old&; // error
Olt wk;
[[deprecated]] void wj() { Old o; }
[[deprecated]] Old dey;
struct [[deprecated]] Dh { Old o; Dh* n; };
void Dh_user() { auto x = wf; }
namespace n { struct Old {}; Old mine; }
struct V { void g(Old = {}); // error
    void h(Old*, int); }; // error
void V::g(Old) {} // error
void (*fp)(Old); // error
typedef void F(const Old&); // error
[[deprecated]] void k(Old);

struct [[deprecated]] Within { friend bool operator==(const Within&, const Within&) { return true; } friend void of(const Within*); };
