#define SECTION ".my" "data"
int a __attribute__((section(1))); // error
int b __attribute__((visibility(hidden))); // error
[[gnu::deprecated(5)]] int c; // error
int d __attribute__((section(SECTION)));
int e __attribute__((visibility("default")));
[[deprecated("why")]] int f;
