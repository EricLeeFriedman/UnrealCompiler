// flags: -Wimplicit-fallthrough -Wsign-compare
typedef unsigned long long u64;
int f(int);

// "break;;" and "return 1;;", as macros write them, stop as "break;" does.
int stops(int k, int v) {
    switch (k) {
        case 0: v = 1; break;;
        case 1: return v;;
        case 2: { v = 2; return v;; }
        case 3: { break; };
        case 4: if (v) return 1; else break;;
        case 5: v = 3; { return v; } v = 4;
        case 6: goto out;;
        case 7:
        case 8: ++v; break;;
        default: v = 5;
    }
out:
    return v;
}

int runs_on(int k, int v) {
    switch (k) {
        case 0: v = 1;;
        case 1: v = 2; ;  // error
        case 2: { v = 3; };  // error
        case 3: if (v) return 1;;  // error
        case 4: ;  // error
        case 5: v = 4; [[fallthrough]];  // error
        case 6: v = 5; __attribute__((fallthrough));
        case 7: if (v) break; else v = 1;
        default: v = 5;  // error
    }
    return v;
}

struct Bits {
    int narrow : 5;
    unsigned small : 5;
};

int signs_known(u64 size, unsigned n, int i, bool wide, unsigned char byte, Bits b) {
    int count = 0;
    count += size != (wide ? 3 : 2);
    count += size < (i < 0 ? 0x7f : 0x00);
    count += size > (wide ? byte : 4);
    count += n < (f(i), 5);
    count += n < 1 << i;
    count += n < byte + 1;
    count += n < byte * 2 - 1;
    count += n < (byte | 256);
    count += n < (byte ^ 1);
    count += n < (byte << 1);  // error
    count += n < (i & 15);
    count += n < byte / (byte + 1);
    count += n == b.small;
    count += b.small == i;
    count += byte == i;
    count += (n & 255) == i;
    count += (n >> 1) != i;
    count += (size & 0xffffffff) == i;
    count += n / 2 == i;
    count += n % 16 == i;
    count += (wide ? 1u : 2u) == i;
    count += n > -1;
    count += size <= -1;
    count += -1 >= n;
    return count;
}

int signs_not_known(u64 size, unsigned n, int i, bool wide, unsigned char byte, Bits b) {
    int count = 0;
    count += size != (wide ? -1 : 2);  // error
    count += size < (wide ? i : 2);  // error
    count += n < i + 1;  // error
    count += n < f(byte);  // error
    count += n < (int)n;  // error
    count += n < b.narrow;  // error
    count += n < i / 2;  // error
    count += n < i % 2;  // error
    count += n < i >> 1;  // error
    count += n == i;  // error
    count += (n >> 0) == i;  // error
    count += (n | 1) == i;  // error
    count += n < (i | byte);  // error
    count += n < -i;  // error
    count += n < -1;  // error
    count += n > -2;  // error
    return count;
}

// A const auto of a body has its initializer's value, as a const int has.
enum Mask { MixedBits = 8, OtherBits = 512 };

int auto_that_is_const(unsigned mask, const int* at) {
    int count = 0;
    const auto want = MixedBits | OtherBits;
    auto const same = MixedBits | OtherBits;
    count += mask == want;
    count += mask < same;
    auto changes = MixedBits | OtherBits;
    count += mask < changes;  // error
    const auto* pointer = at;
    count += mask < *pointer;  // error
    return count;
}
