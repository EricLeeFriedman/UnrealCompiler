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
    u32 line;
    u32 column;      // 0 where the columns are not told
    u32 same;        // 1 + the index of the message of the other text that says the same
    Kind kind;
    bool fatal;      // clang read no further
    bool own_note;   // a note that says more than where a macro is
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
            part->len = static_cast<u64>(line.data + line.len - part->data);
        }
    }
}

char lower(char c) { return c >= 'A' && c <= 'Z' ? static_cast<char>(c + 32) : c; }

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
            if (mine.same != 0 || !same_line(mine, theirs) || !str_eq(mine.flag, theirs.flag) || (same_column && mine.column != theirs.column)) continue;
            mine.same = c + 1;
            theirs.same = o + 1;
        }
    }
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
    bool fatal = false;
    for (const Message& theirs : clangs) {
        fatal = fatal || theirs.fatal;
        const Message* same = theirs.same != 0 ? &ours.data[theirs.same - 1] : nullptr;
        if (theirs.kind == Kind::Error) ++(same != nullptr ? merged.confirmed : merged.only_clangs);
        put(theirs.chain);
        if (same == nullptr) {
            put(theirs.body);
            put(theirs.notes);
            continue;
        }
        put(same->body);
        put(same->notes);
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
