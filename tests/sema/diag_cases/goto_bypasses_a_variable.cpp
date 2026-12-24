// flags: --strict
struct Plain { int a; };
struct Z { Z operator=(const Z&); };  // plain-data-ok: needs a user-declared assignment
struct Y { ~Y(); };  // plain-data-ok: needs a destructor

void ok_trivial() {
    goto done;
    Plain p;  // plain-data-ok: skipped over on purpose
    Z z;
    int unset;
done:
    return;
}

void ok_backward() {
top:
    int i = 1;
    if (i) goto top;
}

void bad_initialized() {
    goto skip; // error
    int i = 3;
skip:
    return;
}

void bad_destructor() {
    goto end; // error
    Y y;
end:
    return;
}

void bad_into_block() {
    goto inner; // error
    {
        int j = 1;
    inner:
        j = 2;
    }
}

void ok_loop_variable(int n) {
    if (n) goto test;
    do {
        for (int idx = 0; idx < n; idx++) {
            n -= idx;
        }
test:;
    } while (n);
}
