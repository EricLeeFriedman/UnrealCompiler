// GNU attributes right after the opening parenthesis of a declarator.
extern int * (__attribute__((unused)) *fooPtr)(void);
void (__attribute__((format(printf, 1, 2))) *tformat)(const char *, ...);
class L { };
class P : public L {
    typedef void (__attribute__((unused)) *F)(L *);
};
int use() { return fooPtr == 0; }
