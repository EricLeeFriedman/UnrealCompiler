// MS inline assembly written on one line, without braces: "__asm mov eax, x".
int g;
void t1() {
    __asm mov eax, dword ptr g[eax]
    __asm add eax, 1 __asm nop
    __asm { mov eax, 1 }
}
