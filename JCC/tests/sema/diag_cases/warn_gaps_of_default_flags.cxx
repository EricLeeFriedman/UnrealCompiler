// flags: -Werror -Wfortify-source -Wdivision-by-zero -Wreturn-type -Wdefaulted-function-deleted
extern "C" void* memcpy(void* to, const void* from, decltype(sizeof(0)) count);
extern "C" void* memset(void* to, int value, decltype(sizeof(0)) count);
struct Pair { int first; int last; };
struct Held { Pair p; Pair arr[2]; };
void members(const char* from) {
    Pair p;
    Held q;
    memcpy(&p.first, from, 8);
    memcpy(&p.first, from, 9);  // error
    memcpy(&p.last, from, 4);
    memcpy(&p.last, from, 5);  // error
    memset(&q.p.last, 0, sizeof(Held) - 4);
    memset(&q.p.last, 0, sizeof(Held) - 3);  // error
    memset(&q.arr[1].last, 0, 4);
    memset(&q.arr[1], 0, 9);  // error
    Pair* at = &q.p;
    memset(&at->last, 0, 100);
    memset(&q.arr[1].first, 0, 8);
}
int divided(int v, bool on) {
    v += v / (int)0;  // error
    v += v % false;  // error
    v /= 0;  // error
    return v / 1;
}
int no_default(int v) {
    switch (v) {
        case 1: return 0;
    }
}  // error
int with_default(int v) {
    switch (v) {
        case 1: return 0;
        default: return 1;
    }
}
int default_breaks(int v) {
    switch (v) {
        case 1: return 0;
        default: break;
    }
}  // error
enum E { X, Y };
int all_listed(E v) {
    switch (v) {
        case X: return 0;
        case Y: return 1;
    }
}
int endless(int v) {
    switch (v) {
        case 1: return 0;
    }
    return 1;
}
struct NoEquals {};
struct With {
    NoEquals n;
    bool operator==(const With&) const = default;  // error
};
struct Plain {
    int n;
    bool operator==(const Plain&) const = default;
};
int default_in_a_block(int v) {
    switch (v) {
        case 1: {
            default: return 1;
        }
    }
}
int default_under_an_if(int v) {
    switch (v) {
        case 1:
            if (v) {
                default: return 1;
            }
            return 2;
    }
}
int default_of_another_switch(int v) {
    switch (v) {
        case 1:
            switch (v + 1) {
                default: return 1;
            }
    }
}  // error
