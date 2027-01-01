// flags: -Werror -Wreturn-type
// The end of a function that returns a value, reached after calls; and calls that do not return.
void go();
[[noreturn]] void stop();
struct Fatal { Fatal(); [[noreturn]] ~Fatal(); Fatal& operator<<(int); };
template <class T> void any(T);
template <class T> [[noreturn]] void none(T);
extern "C" void exit(int);
typedef void Ends() __attribute__((noreturn));
Ends over;
int after_a_call() {
    go();
} // error
int after_a_cast(int a) {
    (void)a;
} // error
int after_a_template() {
    any(1);
} // error
int after_a_condition(int a) {
    if (a) return 1;
    go();
} // error
int after_a_loop(int a) {
    do { a++; } while (a < 3);
} // error
auto lambda = [](int a) -> int {
    go();
}; // error
int stops() { stop(); }
int stops_in_a_template() { none(1); }
int stops_in_either(int a) { a ? stop() : stop(); }
int stops_when_ended() { Fatal() << 1; }
int stops_at_the_end() { Fatal f; }
struct Stopping { [[noreturn]] Stopping(); };
int stops_at_the_start() { Stopping s; go(); }
int stops_when_made() { Stopping(); }
int exits() { exit(1); }
int ends_by_its_type() { over(); }
int through_a_pointer(void (*p)()) { p(); }
int never(int a) { do { a++; } while (1); }
int traps() { __builtin_trap(); }
