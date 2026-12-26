// Of functions that take the arguments alike, one with a "pass_object_size" parameter is chosen, as clang has it: no ambiguity.
int sized(void* const __attribute__((pass_object_size(0))) p) { return 1; }
int sized(int* const p) { return 2; }
int both(long, void* const __attribute__((__pass_object_size__(1))) p) { return 3; }
int both(long, char* const p) { return 4; }

int use() {
  return (sized)(nullptr) + (&sized)(nullptr) + both(0L, nullptr);
}
