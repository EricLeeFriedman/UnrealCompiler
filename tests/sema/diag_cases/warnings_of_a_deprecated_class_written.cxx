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
