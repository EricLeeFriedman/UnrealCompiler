// flags: -Wunused-result
// "[[__nodiscard__]]", as the standard library writes it, says what "[[nodiscard]]" says.
template<class T> [[__nodiscard__]] inline T two(T v) { return v; }
template<class T> struct V { [[__nodiscard__]] static int least() { return 0; } };
int plain(int v) { return v; }
void use() {
    two(1);          // error
    V<int>::least(); // error
    plain(1);
    (void)two(1);
    int kept = two(2);
    (void)kept;
}
