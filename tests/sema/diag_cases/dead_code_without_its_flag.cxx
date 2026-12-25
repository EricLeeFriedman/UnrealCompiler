// flags: -Wreturn-type -Wunreachable-code
int only_plain() { return 1; return 2; }
int after_a_break(int x) { for (;;) { break; break; } return x; }
void dead() { return; dead(); }  // error
