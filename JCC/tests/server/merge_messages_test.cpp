// merge_messages: which of two compilers' messages are told, and in whose words (src/server/merge_messages.h).
#include "server/merge_messages.h"

#include <cstdio>
#include <cstring>

using namespace uc;
using namespace uc::jcc;

static int g_failures = 0;

static void check(Arena* arena, int line, const char* ours, const char* clangs, const char* want, u32 confirmed, u32 only_ours, u32 only_clangs, const char* first = "") {
    const MergedMessages m = merge_messages(arena, str_from_cstr(ours), str_from_cstr(clangs));
    if (str_eq(m.text, str_from_cstr(want)) && m.confirmed == confirmed && m.only_ours == only_ours && m.only_clangs == only_clangs && str_eq(m.first_only_ours, str_from_cstr(first))) return;
    ++g_failures;
    printf("line %d: %u confirmed, %u only ours \"%.*s\", %u only clang's\n%.*s--\n", line, m.confirmed, m.only_ours, static_cast<int>(m.first_only_ours.len), m.first_only_ours.data,
           m.only_clangs, static_cast<int>(m.text.len), m.text.data);
}
#define CHECK_MERGE(...) check(arena, __LINE__, __VA_ARGS__)

static void test(Arena* arena) {
    // Both have it: our words, clang-cl's notes where we have none, and its count of errors.
    CHECK_MERGE("a.cpp(3,5): error: ours\n    3 | f(1);\n      | ^\n",
                "C:\\src\\a.cpp(3,7): error: theirs\r\n    3 | f(1);\r\n      | ^\r\nh.h(1,2): note: candidate\r\n    1 | void f();\r\n1 error generated.\r\n",
                "a.cpp(3,5): error: ours\n    3 | f(1);\n      | ^\nh.h(1,2): note: candidate\r\n    1 | void f();\r\n1 error generated.\r\n", 1, 0, 0);
    // A note of our own is enough.
    CHECK_MERGE("a.cpp(3): error: ours\na.cpp(1): note: our note\n", "a.cpp(3): error: theirs\na.cpp(1): note: their note\n", "a.cpp(3): error: ours\na.cpp(1): note: our note\n", 1, 0, 0);
    // Notes about a macro: ours, and the rest of clang-cl's.
    CHECK_MERGE("a.cpp(3): error: ours\na.cpp(1): note: it is written by a macro here\n", "a.cpp(3): error: theirs\na.cpp(1): note: expanded from macro 'M'\n    1 | #define M\nb.h(2): note: candidate\n",
                "a.cpp(3): error: ours\na.cpp(1): note: it is written by a macro here\nb.h(2): note: candidate\n", 1, 0, 0);
    // What one alone has. Ours is not told.
    CHECK_MERGE("a.cpp(3): error: false\na.cpp(4): error: false too\n", "a.cpp(5): error: theirs\n", "a.cpp(5): error: theirs\n", 0, 2, 1, "a.cpp(3): error: false");
    CHECK_MERGE("a.cpp(3): error: false\n", "", "", 0, 1, 0, "a.cpp(3): error: false");
    CHECK_MERGE("", "a.cpp(5): error: theirs\n", "a.cpp(5): error: theirs\n", 0, 0, 1);
    // A second error of ours on a line that has one is not held to be false.
    CHECK_MERGE("a.cpp(3): error: one\na.cpp(3): error: two\n", "a.cpp(3): error: theirs\n", "a.cpp(3): error: one\n", 1, 0, 0);
    // Two on one line go by their columns, whatever the order.
    CHECK_MERGE("a.cpp(3,1): error: one\na.cpp(3,9): error: two\n", "a.cpp(3,9): error: second\na.cpp(3,1): error: first\n", "a.cpp(3,9): error: two\na.cpp(3,1): error: one\n", 2, 0, 0);
    // The same line of another file is another place; case and folders do not tell.
    CHECK_MERGE("b.h(3): error: ours\n", "a.h(3): error: theirs\n", "a.h(3): error: theirs\n", 0, 1, 1, "b.h(3): error: ours");
    CHECK_MERGE("X/Name.h(3): error: ours\n", "c:/y/name.h(3): error: theirs\n", "X/Name.h(3): error: ours\n", 1, 0, 0);
    // Warnings go by their flags, also those that are errors.
    CHECK_MERGE("a.cpp(3): warning: ours [-Wshadow]\na.cpp(4): error: ours [-Werror,-Wunused-variable]\n",
                "a.cpp(3): warning: theirs [-Wshadow]\na.cpp(3): warning: other [-Wparentheses]\na.cpp(4): error: theirs [-Werror,-Wunused-variable]\n",
                "a.cpp(3): warning: ours [-Wshadow]\na.cpp(3): warning: other [-Wparentheses]\na.cpp(4): error: ours [-Werror,-Wunused-variable]\n", 1, 0, 0);
    // An error by default has its flag's name in clang-cl's text; a warning is no error.
    CHECK_MERGE("a.cpp(3): error: ours\n", "a.cpp(3): error: theirs [-Wc++11-narrowing]\n", "a.cpp(3): error: ours\n", 1, 0, 0);
    CHECK_MERGE("a.cpp(3): error: ours\n", "a.cpp(3): warning: theirs [-Wmicrosoft-goto]\n", "a.cpp(3): warning: theirs [-Wmicrosoft-goto]\n", 0, 1, 0, "a.cpp(3): error: ours");
    // "In file included from" is told as clang-cl tells it: once.
    CHECK_MERGE("In file included from a.cpp:1:\nh.h(1): error: one\nIn file included from a.cpp:1:\nh.h(2): error: two\n",
                "In file included from .\\a.cpp:1:\nh.h(1): error: first\nh.h(2): error: second\n", "In file included from .\\a.cpp:1:\nh.h(1): error: one\nh.h(2): error: two\n", 2, 0, 0);
    // Colours.
    CHECK_MERGE("\x1b[1ma.cpp(3): \x1b[0m\x1b[0;1;31merror: \x1b[0mours\n", "\x1b[1ma.cpp(3): \x1b[0m\x1b[0;1;31merror: \x1b[0m\x1b[1mtheirs\x1b[0m\n", "\x1b[1ma.cpp(3): \x1b[0m\x1b[0;1;31merror: \x1b[0mours\n", 1, 0, 0);
    // After a fatal error clang-cl has not looked at the rest.
    CHECK_MERGE("a.cpp(1): error: ours\na.cpp(9): error: more\n", "a.cpp(1): fatal error: 'x.h' file not found\n1 error generated.\n", "a.cpp(1): error: ours\n1 error generated.\n", 1, 0, 0);
    CHECK_MERGE("a.cpp(9): error: more\n", "a.cpp(1): error: theirs\nfatal error: too many errors emitted, stopping now [-ferror-limit=]\n",
                "a.cpp(1): error: theirs\nfatal error: too many errors emitted, stopping now [-ferror-limit=]\n", 0, 0, 1);
    // What has no place, or is no message at all, stays. A line of source that reads as a message is none.
    CHECK_MERGE("a.cpp(3): error: ours\n", "clang-cl: warning: argument unused: '/x' [-Wunused-command-line-argument]\na.cpp(3): error: theirs\n    3 | \"b.cpp(3): error: x\"\nLLVM ERROR: out of memory",
                "clang-cl: warning: argument unused: '/x' [-Wunused-command-line-argument]\na.cpp(3): error: ours\n", 1, 0, 0);
    // What is marked says whether two messages are about one thing: within the other's marks, or only punctuation between them.
    CHECK_MERGE("a.cpp(3,3): error: ours\n    3 | s.add();\n      |   ^~~\n", "a.cpp(3,9): error: theirs\n    3 | s.add();\n      | ~~~~~ ^\n",
                "a.cpp(3,3): error: ours\n    3 | s.add();\n      |   ^~~\n", 1, 0, 0);
    CHECK_MERGE("a.cpp(3,3): error: ours\n    3 | s.add(at);\n      |   ^~~\n", "a.cpp(3,7): error: theirs\n    3 | s.add(at);\n      |       ^\n",
                "a.cpp(3,3): error: ours\n    3 | s.add(at);\n      |   ^~~\n", 1, 0, 0);
    CHECK_MERGE("a.cpp(1,1): error: ours\n    1 | #include \"x.h\"\n      | ^\n", "a.cpp(1,10): error: theirs\n    1 | #include \"x.h\"\n      |          ^~~~~\n",
                "a.cpp(1,1): error: ours\n    1 | #include \"x.h\"\n      | ^\n", 1, 0, 0);
    // Else both are told.
    CHECK_MERGE("a.cpp(3,8): error: ours\n    3 | void f(const T& by {\n      |        ^~~~~\n", "a.cpp(3,21): error: theirs\n    3 | void f(const T& by {\n      |                     ^\n",
                "a.cpp(3,21): error: theirs\n    3 | void f(const T& by {\n      |                     ^\na.cpp(3,8): error: ours\n    3 | void f(const T& by {\n      |        ^~~~~\n", 0, 0, 1);
    // What clang-cl says again at one place is told once, with the first one's notes.
    CHECK_MERGE("", "a.cpp(9,2): error: expected '}'\na.cpp(3,1): note: to match this '{'\na.cpp(9,2): error: expected '}'\na.cpp(1,1): note: to match this '{'\n2 errors generated.\n",
                "a.cpp(9,2): error: expected '}'\na.cpp(3,1): note: to match this '{'\n2 errors generated.\n", 0, 0, 1);
    // The commonest of what clang-cl alone has is put in our words.
    CHECK_MERGE("", "a.cpp(1,2): error: use of undeclared identifier 'x'; did you mean 'y'?\n    1 | x;\na.cpp(2,1): error: unknown type name 'T'\na.cpp(3,1): error: expected expression\na.cpp(4,1): error: expected '}'\n",
                "a.cpp(1,2): error: 'x' is not declared; did you mean 'y'?\n    1 | x;\na.cpp(2,1): error: there is no type named 'T'\na.cpp(3,1): error: expected an expression\na.cpp(4,1): error: expected '}'\n", 0, 0, 4);
    // A file is named as clang-cl names it, and "./" begins a name where it does in clang-cl's.
    CHECK_MERGE("In file included from a.cpp:1:\n.\\h.h(1): error: ours\n.\\other.h(2): note: our note\n", "In file included from a.cpp:1:\n./h.h(1): error: theirs\n",
                "In file included from a.cpp:1:\n./h.h(1): error: ours\n./other.h(2): note: our note\n", 1, 0, 0);
    // Ours told twice where clang-cl's two differ: once, and no "In file included from" is left with nothing under it.
    CHECK_MERGE("In file included from a.cpp:1:\n./h.h(1): error: ours\nIn file included from a.cpp:1:\n./h.h(1): error: ours\n",
                "In file included from a.cpp:1:\n./h.h(1): error: one\nIn file included from a.cpp:1:\n./h.h(1): error: two\n", "In file included from a.cpp:1:\n./h.h(1): error: ours\n", 2, 0, 0);
}

int main() {
    Arena arena = {};
    ArenaDesc desc = {16ull << 20, 64 * 1024, "merge test"};
    if (!arena_init(&arena, desc)) return 2;
    test(&arena);
    if (g_failures) {
        printf("%d check(s) failed\n", g_failures);
        return 1;
    }
    printf("ok\n");
    return 0;
}
