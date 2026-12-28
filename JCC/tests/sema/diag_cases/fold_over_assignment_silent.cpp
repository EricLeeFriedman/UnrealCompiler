// A fold expression of an assignment operator, written either side: "(ts = ...)" and "(... += ts)".
template <typename... Ts> void left_fold(Ts&... ts) { (... = ts); (... += ts); }
template <typename... Ts> void right_fold(Ts&... ts) { (ts = ...); (ts <<= ...); }
void use() { int a = 0, b = 0, c = 0; left_fold(a, b, c); right_fold(a, b, c); }
