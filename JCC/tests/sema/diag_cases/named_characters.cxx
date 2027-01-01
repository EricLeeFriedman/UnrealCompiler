// "\N{NAME}" in a character or string literal.
int a = '\N{GREEK SMALL LETTER ALPHA}';  // error
int b = '\N{}';  // error
int c = '\N{DIGIT ONE';  // error
int d = '\N';  // error
int e = u'\N{GRINNING FACE}';  // error
int f = '\N{digit one}';  // error
const char* g = "\N{DIGIT_ONE}";  // error
int h = '\N{DIGIT ONE}' + u'\N{EURO SIGN}' + U'\N{GRINNING FACE}' + L'\N{OGHAM LETTER BEITH}';
const wchar_t* i = L"\N{OGHAM LETTER BEITH} \N{NO-BREAK SPACE}";
const char* j = R"(\N)";
