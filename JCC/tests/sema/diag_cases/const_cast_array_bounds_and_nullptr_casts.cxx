// A const_cast keeps every array bound, and std::nullptr_t is read only as an integer that holds a pointer.
int three[3];
extern int unknown[];
typedef decltype(nullptr) null_type;

void arrays(int (*known)[3], int (*open)[], const int (*read)[3]) {
    (void)const_cast<int(&)[]>(three);      // error
    (void)const_cast<int(&)[3]>(unknown);   // error
    (void)const_cast<int(*)[]>(known);      // error
    (void)const_cast<int(*)[3]>(open);      // error
    (void)const_cast<int(*)[]>(read);       // error
    (void)const_cast<int(*)[3]>(read);
    (void)const_cast<int(*)[]>(open);
    (void)const_cast<int(&)[3]>(three);
    (void)const_cast<int&&>(0);             // error
}
struct Made {};
Made make();
void prvalues() { (void)const_cast<Made&&>(make()); }

void nulls(null_type n) {
    (void)reinterpret_cast<char>(nullptr);  // error
    (void)reinterpret_cast<int>(n);         // error
    (void)reinterpret_cast<bool>(n);        // error
    (void)reinterpret_cast<long long>(nullptr);
    (void)static_cast<bool>(nullptr);
}
