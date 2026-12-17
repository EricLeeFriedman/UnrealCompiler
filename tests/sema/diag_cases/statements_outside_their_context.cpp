// break, continue, case, default and goto where they cannot be.
// (A label defined twice is not reported: __label__ makes that valid in separate blocks.)
int ok(int n) {
    for (int i = 0; i < n; ++i) {
        if (i == 2) continue;
        if (i == 5) break;
    }
    switch (n) {
        case 1:
            for (;;) break;
            continue_here:
            break;
        case 2:
            while (n) { switch (n) { default: break; } continue; }
            break;
        default:
            break;
    }
    do { if (n) break; } while (n);
    goto done;
    n = 1;
done:
    auto lambda = [&](int k) { for (;;) { if (k) break; } switch (k) { case 1: break; } };
    lambda(1);
    return n;
}

int back(int n) {
again:
    if (n--) goto again;
    return 0;
}

void bad_break() {
    break;          // error
}

void bad_continue(int n) {
    switch (n) {
        case 1: continue;  // error
    }
}

void bad_case(int n) {
    case 3: n = 1;  // error
    default: n = 2; // error
}

void bad_goto() {
    goto nowhere;   // error
}
