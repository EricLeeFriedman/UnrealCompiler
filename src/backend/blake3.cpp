#include "backend/blake3.h"

#include <cstring>

namespace uc::be {

namespace {

enum : u32 { CHUNK_START = 1, CHUNK_END = 2, PARENT = 4, ROOT = 8 };
constexpr u64 CHUNK = 1024, BLOCK = 64;
constexpr u32 IV[8] = {0x6A09E667, 0xBB67AE85, 0x3C6EF372, 0xA54FF53A, 0x510E527F, 0x9B05688C, 0x1F83D9AB, 0x5BE0CD19};
constexpr u8 ORDER[7][16] = {
    {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15}, {2, 6, 3, 10, 7, 0, 4, 13, 1, 11, 12, 5, 9, 14, 15, 8},
    {3, 4, 10, 12, 13, 2, 7, 14, 6, 5, 9, 0, 11, 15, 8, 1}, {10, 7, 12, 9, 14, 3, 13, 15, 4, 0, 11, 2, 5, 8, 1, 6},
    {12, 13, 9, 11, 15, 10, 14, 8, 7, 2, 5, 3, 0, 1, 6, 4}, {9, 14, 11, 5, 8, 12, 15, 1, 13, 3, 0, 10, 2, 6, 4, 7},
    {11, 15, 5, 0, 1, 9, 8, 6, 14, 10, 2, 12, 3, 4, 7, 13},
};

inline u32 rotate(u32 v, u32 by) { return v >> by | v << (32 - by); }

inline void mix(u32* s, u32 a, u32 b, u32 c, u32 d, u32 x, u32 y) {
    s[a] += s[b] + x;
    s[d] = rotate(s[d] ^ s[a], 16);
    s[c] += s[d];
    s[b] = rotate(s[b] ^ s[c], 12);
    s[a] += s[b] + y;
    s[d] = rotate(s[d] ^ s[a], 8);
    s[c] += s[d];
    s[b] = rotate(s[b] ^ s[c], 7);
}

// Takes one block into the chaining value.
void compress(u32* chain, const u32* m, u64 counter, u32 size, u32 flags) {
    u32 s[16] = {chain[0], chain[1], chain[2], chain[3], chain[4], chain[5], chain[6], chain[7], IV[0], IV[1], IV[2], IV[3],
                 static_cast<u32>(counter), static_cast<u32>(counter >> 32), size, flags};
    for (const u8* o : ORDER) {
        mix(s, 0, 4, 8, 12, m[o[0]], m[o[1]]);
        mix(s, 1, 5, 9, 13, m[o[2]], m[o[3]]);
        mix(s, 2, 6, 10, 14, m[o[4]], m[o[5]]);
        mix(s, 3, 7, 11, 15, m[o[6]], m[o[7]]);
        mix(s, 0, 5, 10, 15, m[o[8]], m[o[9]]);
        mix(s, 1, 6, 11, 12, m[o[10]], m[o[11]]);
        mix(s, 2, 7, 8, 13, m[o[12]], m[o[13]]);
        mix(s, 3, 4, 9, 14, m[o[14]], m[o[15]]);
    }
    for (u32 i = 0; i < 8; i++) chain[i] = s[i] ^ s[i + 8];
}

// The chaining value of a whole number of chunks and the rest, the first of them the chunk `counter`.
void subtree(const u8* data, u64 size, u64 counter, u32 root, u32* chain) {
    memcpy(chain, IV, sizeof(IV));
    u32 block[16] = {};
    if (size <= CHUNK) {
        u32 flags = CHUNK_START;
        for (; size > BLOCK; data += BLOCK, size -= BLOCK, flags = 0) {
            memcpy(block, data, BLOCK);
            compress(chain, block, counter, BLOCK, flags);
        }
        memset(block, 0, sizeof(block));
        if (size) memcpy(block, data, size);
        compress(chain, block, counter, static_cast<u32>(size), flags | CHUNK_END | root);
        return;
    }
    // On the left the largest power of two of chunks that leaves something for the right.
    u64 left = CHUNK;
    while (left * 2 < size) left *= 2;
    subtree(data, left, counter, 0, block);
    subtree(data + left, size - left, counter + left / CHUNK, 0, block + 8);
    compress(chain, block, 0, BLOCK, PARENT | root);
}

}  // namespace

u64 blake3_64(const u8* data, u64 size) {
    u32 chain[8] = {};
    subtree(data, size, 0, ROOT, chain);
    return u64{chain[1]} << 32 | chain[0];
}

}  // namespace uc::be
