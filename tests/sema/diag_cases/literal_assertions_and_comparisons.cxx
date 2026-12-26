static_assert(0 > 2);  // error
static_assert(1 + 1 == 2);
struct Yes {};
struct Q9 { Yes operator==(int) const; };
bool A = 1 == Q9();  // error
struct It { int& operator*(); It& operator++(); };
struct Range { It begin(); It end(); };
void Loop(Range R) {
    for (int& X : R) {}  // error
}
struct B {};
B Global;
B&& First{Global};  // error
B&& Second(Global);  // error
extern int Number;
int&& Third{Number};  // error
long long&& Fourth{Number};
B&& Fifth{B()};
