// In Microsoft's __asm a ';' starts a comment that ends with its line, whatever is in it.
void in_braces(void) {
    __asm {
        int 0x2c ; } it is a comment }{ (
        nop
    }
    __asm {
        {
            nop ; ) }{
        }
    }
    __asm {}
    __asm { nop } __asm { nop }
}
void in_lines(void) {
    char c;
    __asm vaddps xmm1, xmm2, [c]{1to4}
    __asm nop ; } a comment
    __asm mov eax, ebx __asm nop
    __asm nop }
int gnu(int a) {
    __asm__ volatile("nop" : "+r"(a));
    asm("nop");
    return a;
}
int after = undeclared;  // error
