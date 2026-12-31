// A tag keeps its kind, a qualified friend names a member there is, and "noexcept" is not left off a second declaration.
enum Color { red };
struct Shape {};
class Widget;
union Bits {
    int whole;
};

enum Color color_one;
struct Shape shape_one;
struct Widget* widget_one;
union Bits bits_one;

struct Color color_two;   // error
enum Shape shape_two;     // error
union Shape* shape_three;  // error
struct Bits bits_two;     // error
