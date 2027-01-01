// flags: -Werror -Wunknown-escape-sequence -Wmultichar
const char* a = "\d";  // error
const char* b = "\(\{\[\%\e\n\0\x41\u0041\'\"\?\\";
int c = 'ab';  // error
int d = 'RIFF';
char e = '\q';  // error
const char* f = R"(\d)";
const char* g = "ok\n" "bad\z";  // error
#define M "\m"
const char* h = M;  // error
#if 0
"\q"
#endif
