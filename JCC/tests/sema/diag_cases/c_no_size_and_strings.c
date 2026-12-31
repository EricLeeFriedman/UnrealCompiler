// predefines: #define __STDC_VERSION__ 201710L
// Pointers to what has no size cannot be stepped over; an array of characters takes a string of its own kind; and there is
// no statement expression outside functions.
struct opaque;
extern int (*rows)[];
void step(struct opaque* p, struct opaque* q, char* c, void* v) {
    p++;                                   // error
    --p;                                   // error
    p = p + 1;                             // error
    p += 2;                                // error
    long long d = p - q;                   // error
    p[0];                                  // error
    rows[0];                               // error
    struct opaque* r = &*p;
    if (p == r || p) r = q;
    c++;
    v = (char*)v + 1;
}
void sized(int (*p)[4], struct opaque** pp, int n, int (*v)[n]) {
    p++;
    pp[0] = *pp;
    v++;
}
extern int bounded[5];
int* past_bounded(void) { extern int bounded[]; return (int*)(&bounded + 1); }
extern int unbounded[];
int element(int i) { return unbounded[i] + *(unbounded + 1); }

int numbers[] = L"abc";                    // error
char narrow[] = L"abc";                    // error
char braced[] = {L"abc"};                  // error
short of_shorts[] = L"abc";                // error
unsigned short wide[] = "abc";             // error
unsigned short of_wide[] = L"abc";
unsigned short of_16[] = u"abc";
unsigned int of_32[] = U"abc";
unsigned char bytes[] = "abc";
signed char of_utf8[] = u8"abc";
char too_short[2] = "abc";
long long converted[1] = {"a"};   // error
struct { unsigned short w[4]; } held = { L"abc" };

int at_file = ({ 1; });                    // error
int in_body(void) { int x = ({ 1; }); return x; }
