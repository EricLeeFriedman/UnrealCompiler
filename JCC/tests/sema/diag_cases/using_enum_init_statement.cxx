namespace ns { enum e { a }; }
void g() { if (using enum ns::e; false) {} } // error
