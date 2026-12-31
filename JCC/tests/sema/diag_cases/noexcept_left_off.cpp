// What was declared "noexcept" says so again; adding it later is only warned of.
void kept() noexcept;
void kept() noexcept {}

void added();
void added() noexcept;

void asked(void (*)() noexcept);
void asked(void (*callback)()) {}

void spelled() noexcept(true);
void spelled() noexcept {}

void overloaded(int) noexcept;
void overloaded(float) {}

void left_off() noexcept;
void left_off() {}  // error

void left_off_again(int) noexcept;
void left_off_again(int);  // error
