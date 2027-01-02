#include "server/merge_messages.h"

#include <cstring>

#include "base/array.h"

namespace uc::jcc {

namespace {

enum class Kind : u8 { Other, Error, Warning, Note };  // Other: one that names no line

// One error or warning in a text: "In file included from" lines, its head, the source line, then its notes.
struct Message {
    Str chain;
    Str body;   // from the head to the first note
    Str notes;
    Str file;   // without its folder
    Str flag;   // "unused-variable"; empty for an error, and where the flag is not told
    Str source;  // the line of the source as it is shown; empty where none is
    Str mark;    // what is under it, "  ~~~ ^"
    u32 line;
    u32 column;      // 0 where the columns are not told
    u32 same;        // 1 + the index of the message of the other text that says the same
    Kind kind;
    bool fatal;      // clang read no further
    bool own_note;   // a note that says more than where a macro is
    bool told_too;   // one of ours that says something else of a line of clang's: told beside it
};
UC_ASSERT_PLAIN_DATA(Message);

struct Head {
    Str file;
    Str flag;
    u32 line;
    u32 column;
    Kind kind;
    bool fatal;
    bool of_macro;  // a note about the macro that wrote the code
};
UC_ASSERT_PLAIN_DATA(Head);

bool starts_with(Str text, Str with) { return text.len >= with.len && memcmp(text.data, with.data, with.len) == 0; }

// Where `what` begins in `text`, or its length.
u64 find(Str text, Str what) {
    for (u64 i = 0; i + what.len <= text.len; ++i) {
        if (memcmp(text.data + i, what.data, what.len) == 0) return i;
    }
    return text.len;
}

Str from(Str text, u64 at) { return {text.data + at, text.len - at}; }

// The line that starts `text`, with its end.
Str first_line(Str text) {
    const void* end = memchr(text.data, '\n', text.len);
    return end != nullptr ? Str{text.data, static_cast<u64>(static_cast<const char*>(end) - text.data) + 1} : text;
}

// `line` without its end and its colours.
Str plain(Arena* arena, Str line) {
    char* out = push_array<char>(arena, line.len + 1);
    u64 n = 0;
    for (u64 i = 0; i < line.len; ++i) {
        if (line.data[i] == '\x1b') {
            while (i < line.len && line.data[i] != 'm') ++i;
        } else if (line.data[i] != '\r' && line.data[i] != '\n') {
            out[n++] = line.data[i];
        }
    }
    out[n] = 0;
    return {out, n};
}

// Reads "file(line,column): error: text [-Wflag]". False if `line` is not the head of a message.
bool read_head(Str line, Head* out) {
    // (A line of the source, "   12 | x(3): error: y", is none.)
    if (line.len == 0 || line.data[0] == ' ') return false;
    static const struct {
        const char* word;
        Kind kind;
    } kWords[] = {{": error: ", Kind::Error}, {": fatal error: ", Kind::Error}, {": warning: ", Kind::Warning}, {": note: ", Kind::Note}};
    u64 at = line.len;
    u64 text_at = 0;
    Head head = {};
    for (const auto& w : kWords) {
        const Str word = str_from_cstr(w.word);
        // ("fatal error: too many errors emitted" has nothing before it.)
        const bool alone = starts_with(line, from(word, 2));
        const u64 found = alone ? 0 : find(line, word);
        if (found >= at) continue;
        at = found;
        text_at = alone ? word.len - 2 : found + word.len;
        head.kind = w.kind;
        head.fatal = w.kind == Kind::Error && word.data[2] == 'f';
    }
    if (at == line.len) return false;
    const Str text = from(line, text_at);
    head.of_macro = head.kind == Kind::Note && (starts_with(text, str_lit("expanded from")) || starts_with(text, str_lit("it is written by a macro")));
    // "[-Werror,-Wflag]" or "[-Wflag]" at the end. An error with the second is one whatever -Werror says.
    if (text.len != 0 && text.data[text.len - 1] == ']') {
        u64 open = text.len - 1;
        while (open != 0 && text.data[open] != '[') --open;
        Str flag = {text.data + open + 1, text.len - open - 2};
        const bool by_werror = starts_with(flag, str_lit("-Werror,"));
        if (by_werror) flag = from(flag, 8);
        if (starts_with(flag, str_lit("-W")) && (by_werror || head.kind == Kind::Warning)) {
            head.flag = from(flag, 2);
            for (u64 i = 0; i < head.flag.len; ++i) {
                if (head.flag.data[i] == ',') head.flag.len = i;
            }
        }
    }
    // The place, if there is one: "clang-cl: error: ..." has none.
    if (at != 0 && line.data[at - 1] == ')') {
        u64 open = at - 1;
        while (open != 0 && line.data[open] != '(') --open;
        u64 digit = open + 1;
        const auto number = [&]() {
            u32 n = 0;
            for (; digit < at && line.data[digit] >= '0' && line.data[digit] <= '9'; ++digit) n = n * 10 + static_cast<u32>(line.data[digit] - '0');
            return n;
        };
        u64 name = open;
        while (name != 0 && line.data[name - 1] != '/' && line.data[name - 1] != '\\') --name;
        head.file = {line.data + name, open - name};
        head.line = number();
        ++digit;  // the comma
        head.column = number();
    }
    if (head.line == 0 && head.kind != Kind::Note) head.kind = Kind::Other;
    *out = head;
    return true;
}

// "2 warnings and 1 error generated."
bool is_summary(Str line) {
    const Str end = str_lit(" generated.");
    return line.len > end.len && line.data[0] >= '0' && line.data[0] <= '9' && memcmp(line.data + line.len - end.len, end.data, end.len) == 0;
}

char lower(char c) { return c >= 'A' && c <= 'Z' ? static_cast<char>(c + 32) : c; }

// What a line under a head shows after its "|": the source, or the marks under it.
Str after_bar(Str line) {
    u64 at = 0;
    while (at < line.len && (line.data[at] == ' ' || (line.data[at] >= '0' && line.data[at] <= '9'))) ++at;
    if (at >= line.len || line.data[at] != '|') return {};
    at += at + 1 < line.len && line.data[at + 1] == ' ' ? 2 : 1;
    return from(line, at);
}

bool only_marks(Str line) {
    bool any = false;
    for (u64 i = 0; i < line.len; ++i) {
        if (line.data[i] == '^' || line.data[i] == '~') any = true;
        else if (line.data[i] != ' ' && line.data[i] != '\t') return false;
    }
    return any;
}

bool of_a_word(char c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || static_cast<u8>(c) >= 0x80; }

// What the marks of `message` point out, as places in its source line: whole words.
void marked(const Message& message, u64* first, u64* end) {
    u64 a = 0;
    while (a < message.mark.len && message.mark.data[a] != '^' && message.mark.data[a] != '~') ++a;
    u64 b = message.mark.len;
    while (b > a && message.mark.data[b - 1] != '^' && message.mark.data[b - 1] != '~') --b;
    while (a != 0 && a < message.source.len && of_a_word(message.source.data[a]) && of_a_word(message.source.data[a - 1])) --a;
    while (b != 0 && b < message.source.len && of_a_word(message.source.data[b - 1]) && of_a_word(message.source.data[b])) ++b;
    *first = a;
    *end = b;
}

// Whether two messages of one line are about the same thing: what one marks is within what the other marks, or only punctuation and
// blanks are between them ("f(x)" told at "f" and at "x"). Where the source is not shown, or differs, the line has to do.
bool same_thing(const Message& a, const Message& b) {
    if (a.source.len == 0 || a.mark.len == 0 || b.mark.len == 0 || !str_eq(a.source, b.source)) return true;
    // (A directive's line is one thing: "#include" and the file it names.)
    u64 start = 0;
    while (start < a.source.len && (a.source.data[start] == ' ' || a.source.data[start] == '\t')) ++start;
    if (start < a.source.len && a.source.data[start] == '#') return true;
    u64 a_first = 0, a_end = 0, b_first = 0, b_end = 0;
    marked(a, &a_first, &a_end);
    marked(b, &b_first, &b_end);
    for (u64 i = a_end < b_end ? a_end : b_end; i < (a_first > b_first ? a_first : b_first) && i < a.source.len; ++i) {
        if (of_a_word(a.source.data[i])) return false;
    }
    return true;
}

// The file a line names: the head of a message, or "In file included from". Empty if it names none.
Str path_of(Str line) {
    u64 at = 0;
    while (at < line.len && line.data[at] == '\x1b') {
        while (at < line.len && line.data[at] != 'm') ++at;
        if (at < line.len) ++at;
    }
    if (at >= line.len || line.data[at] == ' ') return {};
    const Str included = str_lit("In file included from ");
    const bool include = starts_with(from(line, at), included);
    if (include) at += included.len;
    // (Up to ":7:" of an include, or "(7" of a head that has its ":" after the parentheses.)
    for (u64 i = at + 1; i + 1 < line.len; ++i) {
        if (line.data[i] != (include ? ':' : '(') || line.data[i + 1] < '0' || line.data[i + 1] > '9') continue;
        u64 j = i + 1;
        while (j < line.len && ((line.data[j] >= '0' && line.data[j] <= '9') || line.data[j] == ',')) ++j;
        if (j + 1 < line.len && (include ? line.data[j] == ':' : line.data[j] == ')' && line.data[j + 1] == ':')) return {line.data + at, i - at};
    }
    return {};
}

bool starts_here(Str path) { return path.len > 2 && path.data[0] == '.' && (path.data[1] == '/' || path.data[1] == '\\'); }

bool same_path(Str a, Str b) {
    if (starts_here(a)) a = from(a, 2);
    if (starts_here(b)) b = from(b, 2);
    if (a.len != b.len) return false;
    for (u64 i = 0; i < a.len; ++i) {
        const char x = a.data[i] == '\\' ? '/' : lower(a.data[i]);
        const char y = b.data[i] == '\\' ? '/' : lower(b.data[i]);
        if (x != y) return false;
    }
    return true;
}

// `part` of our text with each file written as clang-cl writes it: as it names that file, or "./" as it begins others.
void put_respelled(Array<char>* text, Str part, const Array<Str>& paths) {
    for (Str left = part; left.len != 0;) {
        const Str line = first_line(left);
        left = from(left, line.len);
        const Str path = path_of(line);
        Str as = {};
        bool slashes = false;
        for (u32 i = 0; i < paths.count && path.len != 0 && as.len == 0; ++i) {
            if (same_path(path, paths.data[i])) as = paths.data[i];
            slashes = slashes || (starts_here(paths.data[i]) && paths.data[i].data[1] == '/');
        }
        if (path.len == 0 || (as.len == 0 && !(slashes && starts_here(path)))) {
            text->append(line.data, static_cast<u32>(line.len));
            continue;
        }
        const u64 at = static_cast<u64>(path.data - line.data);
        text->append(line.data, static_cast<u32>(at));
        if (as.len != 0) {
            text->append(as.data, static_cast<u32>(as.len));
        } else {
            for (u64 i = 0; i < path.len; ++i) text->push(path.data[i] == '\\' ? '/' : path.data[i]);
        }
        text->append(line.data + at + path.len, static_cast<u32>(line.len - at - path.len));
    }
}

// The messages of `text`; what comes before the first head is one of kind Other.
void read_messages(Arena* arena, Str text, Array<Message>* out) {
    Str chain = {};
    for (Str left = text; left.len != 0;) {
        const Str line = first_line(left);
        left = from(left, line.len);
        const Str words = plain(arena, line);
        if (starts_with(words, str_lit("In file included from ")) || starts_with(words, str_lit("In module "))) {
            if (chain.len == 0) chain = {line.data, 0};
            chain.len += line.len;
            continue;
        }
        Head head = {};
        const bool is_head = read_head(words, &head);
        if (is_head && head.kind == Kind::Note && out->count != 0) {
            Message& last = out->last();
            if (last.notes.len == 0) last.notes = {chain.len != 0 ? chain.data : line.data, 0};
            last.notes.len = static_cast<u64>(line.data + line.len - last.notes.data);
            last.own_note = last.own_note || !head.of_macro;
            chain = {};
        } else if (is_head || out->count == 0 || is_summary(words)) {
            Message message = {};
            message.chain = chain;
            message.body = line;
            message.file = head.file;
            message.flag = head.flag;
            message.line = head.line;
            message.column = head.column;
            message.fatal = head.fatal;
            message.kind = is_head && head.kind != Kind::Note ? head.kind : Kind::Other;
            out->push(message);
            chain = {};
        } else {
            Message& last = out->last();
            Str* part = last.notes.len != 0 ? &last.notes : &last.body;
            const Str shown = last.notes.len == 0 ? after_bar(words) : Str{};
            if (shown.data != nullptr && only_marks(shown)) {
                if (last.mark.len == 0) last.mark = shown;
            } else if (shown.len != 0 && last.source.len == 0) {
                last.source = shown;
            }
            part->len = static_cast<u64>(line.data + line.len - part->data);
        }
    }
}

bool same_line(const Message& a, const Message& b) {
    if (a.line != b.line || a.kind != b.kind || a.kind == Kind::Other || a.file.len != b.file.len) return false;
    for (u64 i = 0; i < a.file.len; ++i) {
        if (lower(a.file.data[i]) != lower(b.file.data[i])) return false;
    }
    return true;
}

// Finds for each message of clang's one of ours of the same line, kind and flag. Where a line has several, those of the same
// column belong together.
void pair(Array<Message>* ours, Array<Message>* clangs, bool same_column) {
    for (u32 c = 0; c < clangs->count; ++c) {
        Message& theirs = clangs->data[c];
        for (u32 o = 0; o < ours->count && theirs.same == 0; ++o) {
            Message& mine = ours->data[o];
            if (mine.same != 0 || !same_line(mine, theirs) || !str_eq(mine.flag, theirs.flag) || (same_column ? mine.column != theirs.column : !same_thing(mine, theirs))) continue;
            mine.same = c + 1;
            theirs.same = o + 1;
        }
    }
}

// An error only clang-cl has, in our words where it is one that says a name or a token is wanted: what clang-cl found, as sure
// as it is. Most of what follows a mistake in the syntax is one of these.
void put_theirs(Array<char>* text, Str body) {
    static const struct {
        const char* theirs;
        const char* before;  // of what follows their words, the name first
        bool named;          // "'x'" follows, and may have "; did you mean 'y'?" after it
    } kSaid[] = {{"use of undeclared identifier ", "", true}, {"unknown type name ", "there is no type named ", true}, {"expected expression", "expected an expression", false}};
    const Str line = first_line(body);
    const u64 error = find(line, str_lit(": error: "));
    if (error < line.len) {
        const Str words = from(line, error + 9);
        for (const auto& said : kSaid) {
            const Str theirs = str_from_cstr(said.theirs);
            if (!starts_with(words, theirs)) continue;
            Str rest = from(words, theirs.len);
            u64 name = 0;
            if (said.named) {
                name = 1;
                while (name < rest.len && rest.data[name] != '\'') ++name;
                if (rest.len == 0 || rest.data[0] != '\'' || name >= rest.len) continue;
                ++name;
            }
            text->append(line.data, static_cast<u32>(error + 9));
            const Str before = str_from_cstr(said.before);
            text->append(before.data, static_cast<u32>(before.len));
            text->append(rest.data, static_cast<u32>(name));
            if (said.named && said.before[0] == 0) {
                const Str after = str_lit(" is not declared");
                text->append(after.data, static_cast<u32>(after.len));
            }
            rest = from(rest, name);
            text->append(rest.data, static_cast<u32>(rest.len));
            text->append(body.data + line.len, static_cast<u32>(body.len - line.len));
            return;
        }
    }
    text->append(body.data, static_cast<u32>(body.len));
}

// Clang's notes for an error of ours that has none: all but those about macros, which ours has.
void put_notes(Arena* arena, Array<char>* text, Str notes) {
    bool skipped = false;
    for (Str left = notes; left.len != 0;) {
        const Str line = first_line(left);
        left = from(left, line.len);
        Head head = {};
        if (read_head(plain(arena, line), &head)) skipped = head.of_macro;
        if (!skipped) text->append(line.data, static_cast<u32>(line.len));
    }
}

}  // namespace

MergedMessages merge_messages(Arena* arena, Str our_text, Str clangs_text) {
    Array<Message> ours = {};
    Array<Message> clangs = {};
    ours.init(arena, 16);
    clangs.init(arena, 16);
    read_messages(arena, our_text, &ours);
    read_messages(arena, clangs_text, &clangs);
    MergedMessages merged = {};
    Array<char> text = {};
    text.init(arena, 4096);
    const auto put = [&](Str part) { text.append(part.data, static_cast<u32>(part.len)); };
    pair(&ours, &clangs, true);
    pair(&ours, &clangs, false);
    Array<Str> paths = {};
    paths.init(arena, 16);
    for (Str left = clangs_text; left.len != 0;) {
        const Str line = first_line(left);
        left = from(left, line.len);
        const Str path = path_of(line);
        if (path.len != 0) paths.push(path);
    }
    // (Each head of clang's so far: it repeats itself, "expected '}'" once for each block open at the end.)
    Array<Str> heads = {};
    heads.init(arena, 16);
    bool fatal = false;
    for (const Message& theirs : clangs) {
        fatal = fatal || theirs.fatal;
        if (theirs.kind != Kind::Other) {
            const Str head = plain(arena, first_line(theirs.body));
            bool again = false;
            for (u32 i = 0; i < heads.count && !again; ++i) again = str_eq(heads.data[i], head);
            if (again) continue;
            heads.push(head);
        }
        const Message* same = theirs.same != 0 ? &ours.data[theirs.same - 1] : nullptr;
        if (theirs.kind == Kind::Error) ++(same != nullptr ? merged.confirmed : merged.only_clangs);
        if (same == nullptr) {
            put(theirs.chain);
            put_theirs(&text, theirs.body);
            put(theirs.notes);
            // (What we say of the line that is something else.)
            for (u32 o = 0; o < ours.count && theirs.kind != Kind::Other; ++o) {
                Message& mine = ours.data[o];
                if (mine.same != 0 || mine.told_too || !same_line(mine, theirs) || !str_eq(mine.flag, theirs.flag) || same_thing(mine, theirs)) continue;
                mine.told_too = true;
                put_respelled(&text, mine.chain, paths);
                put_respelled(&text, mine.body, paths);
                put_respelled(&text, mine.notes, paths);
            }
            continue;
        }
        // (Ours can say the same twice where clang-cl's two differ.)
        const Str ours_head = plain(arena, first_line(same->body));
        bool said = false;
        for (u32 i = 0; i < heads.count && !said; ++i) said = str_eq(heads.data[i], ours_head);
        if (said && !str_eq(ours_head, plain(arena, first_line(theirs.body)))) continue;
        put(theirs.chain);
        heads.push(ours_head);
        put_respelled(&text, same->body, paths);
        put_respelled(&text, same->notes, paths);
        if (theirs.kind == Kind::Error && !same->own_note) put_notes(arena, &text, theirs.notes);
    }
    // (After a fatal error, "too many errors" among them, clang-cl says nothing of the rest.)
    for (u32 o = 0; o < ours.count && !fatal; ++o) {
        const Message& mine = ours.data[o];
        bool told = mine.same != 0 || mine.kind != Kind::Error;
        for (u32 c = 0; c < clangs.count && !told; ++c) told = same_line(mine, clangs.data[c]);
        if (told) continue;
        if (merged.only_ours++ == 0) merged.first_only_ours = plain(arena, first_line(mine.body));
    }
    merged.text = {text.data, text.count};
    return merged;
}

}  // namespace uc::jcc
