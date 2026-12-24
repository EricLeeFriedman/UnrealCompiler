// What an object is given that it cannot be made from, [dcl.init]: too many initializers, a conversion that narrows in braces, a
// reference to a value or to an object of another type, an enumeration from a number.
struct Point { int x; int y; };
struct Line { Point from; Point to; };
struct Named { const char* name; float size; };
struct Bits { int low : 3; int high : 3; };
struct Takes { Takes(int); };
struct Made { Made(int, int); operator int() const; };
struct Derived : Point {};
enum Color { Red, Green };
enum Sized : int { Small };
enum class Kind { One };
extern int number;
extern double real;

int one_number = {1, 2};  // error
int in_braces{3};
int three_in_two[2] = {1, 2, 3};  // error
int as_many[3] = {1, 2, 3};
int unknown[] = {1, 2, 3, 4};
char text[4] = {"abc"};
char letters[] = {'a', 'b', 0};
const char* names[] = {"a", "b", nullptr};
const char* wrong_names[] = {"a", 1.5};  // error
Point too_many = {1, 2, 3};  // error
Point enough = {1};
Point wrong = {1, "x"};  // error
Line braces_left_out = {1, 2, 3, 4};
Line in_two{{1, 2}, {3, 4}};
Line inner{{1, 2}, {3, 4, 5}};  // error
Line members[2] = {{{1, 2}, {3, 4}}, {{1, 2}, {3, "y"}}};  // error
Named named[] = {{"a", 1.5f}, {"b", 2}, {"c", 2.5}};
Named by_number{1, 2.0f};  // error
Bits bits = {1, 2};
Point by_name = {.x = 1, .y = 2};
Point copied{enough};
Derived derived;
Point sliced{derived};

char small{300};  // error
char fits{100};
unsigned char byte{255};
unsigned char below{-1};  // error
unsigned negative{-1};  // error
unsigned long long big{18446744073709551615ull};
long long lowest{-9223372036854775807ll - 1};
float huge{1e300};  // error
float rounded{0.1};
float whole{16777216};
float not_whole{16777217};  // error
int from_real{1.0};  // error
bool from_one{1};
bool from_two{2};  // error
int not_narrowed(1.5);
int nor_this = 1.5;
Point narrow{1.5, 2};  // error

int& to_value = 1;  // error
int& to_other = real;  // error
int& to_number = number;
const int& to_const = 1;
const int& converted = real;
int&& moved = 1;
int&& of_other = real;
int&& of_object = number;  // error
Point& to_base = derived;
Derived& to_derived = enough;  // error
const Takes& temporary = 1;
int&& by_conversion = Made(1, 2);

Color from_number = 1;  // error
Color from_color = Green;
Color from_cast = Color(1);
Color colors[] = {Red, 1};  // error
Sized own_type{1};
Kind own_kind{1};
Kind copied_kind = 1;  // error
Color other_enum = Small;  // error
int enum_to_number = Red;

void f(Color c, const Point& p) {
  int block{1, 2};  // error
  Point q{1, 2, 3};  // error
  Point r{p};
  const int five = 5;
  char held{five};
  static short table[] = {1, 70000};  // error
  c = 1;  // error
  c = Red;
  int& local = 2;  // error
}
Color returned() { return 1; }  // error
Color returned_color() { return Red; }
int& returned_value() { return 1; }  // error
int&& returned_moved(int&& x) { return static_cast<int&&>(x); }

// The largest value of a type is taken for a float, though it is rounded; the one below it is not.
float largest[] = {2147483647, 4294967295u, 16777216};
double largest_long{9223372036854775807LL};
float below_largest{4294967294u};  // error
int doubled{{1, 2}};
// A bool is 0 or 1, which a char holds; a float it makes is not of the same kind.
void from_bool(bool b) {
  char held{b};
  float number{b};  // error
}

template <class T> struct OfType { T t = {1, 2}; char c{T(300)}; };
template <class T> void in_template() { T t{1, 2, 3}; T& r = 1; int n{T(1.5)}; }
template <int N> void number_of_template() { char c{N}; }
