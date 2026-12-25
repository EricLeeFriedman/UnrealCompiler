// A header's own unused names and shadows: ucc.exe checks source files only (--check-sources).
static int header_global;
inline int header_parameter(int unused) { return 0; }
inline void header_locals() {
    int unused = 3;
    int set = 0;
    set = 1;
    int header_global = 2;
}
