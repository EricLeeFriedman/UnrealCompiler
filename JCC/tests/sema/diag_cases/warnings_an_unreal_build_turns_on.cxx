// flags: -Wreorder-ctor -Wreturn-type -Wparentheses -Wmacro-redefined -Wextra-tokens
void g();
struct Order {
    int a;
    int b;
    Order() : b(0), a(0) {}  // error
};
int falls(int x) { if (x) return 1; }  // error
int both(int x) { if (x) return 1; else return 2; }
int ends_in_a_call(int x) { if (x) return 1; g(); } // error
int after_a_switch(int x) { switch (x) { default: return 1; }; }
void assigns(int x, int y) { if (x = y) g(); }  // error
void meant(int x, int y) { if ((x = y)) g(); }
void dangles(int x, int y) { if (x) if (y) g(); else g(); }  // error
#define TWICE 1
#define TWICE 1
#define TWICE 2 // error
#if 1
#endif TRAILING // error
