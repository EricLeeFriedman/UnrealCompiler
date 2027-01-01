// flags: -Wdeprecated-declarations
// "__deprecated__" on an alias, and a use in another alias that has an attribute of its own after its name.
using old_one __attribute__((__deprecated__("x"))) = int;
using older [[__deprecated__]] = int;
using through __attribute__((__aligned__(8))) = old_one; // error
older x; // error
int y;
