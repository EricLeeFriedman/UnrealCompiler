enum EDirection : int { Input, Output };
enum EDirection : int;
struct Other { int Default; };
void a(int x, EDirection d) { bool b = d == EDirection::Default; (void)b; }  // error
