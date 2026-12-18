// "(&f)(x)" and "(*f)(x)" pick among f's overloads as "f(x)" does; GCC's __sync fences and
// lock release; __atomic operations on an enumeration.
int f(int x) { return x; }
int g(int, int) { return 2; }
int g(int, int, int) { return 3; }
int through_addresses() { return (&f)(1) + (&g)(1, 2, 3) + (*g)(1, 2) + (*f)(4); }

enum Flag { kOff, kOn };
Flag flag = kOff;
bool latch;
Flag swap_flag() {
    __sync_synchronize();
    __sync_lock_release(&latch);
    return __atomic_exchange_n(&flag, kOn, __ATOMIC_SEQ_CST);
}
