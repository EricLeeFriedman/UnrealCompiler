// The types of declarations, read from their tokens.
//
// The parser recorded where each declaration's decl-specifiers and declarator are, and for every
// name the declaration it looked up. Reading a type here is a small parser over those tokens
// that never looks a name up again: a name's meaning is Parser::tok_ref at its token.
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

// ---- tokens ---------------------------------------------------------------------------------

u32 skip_group(const Sema* s, u32 tok, u32 end) {
    u32 depth = 0;
    for (u32 t = tok; t < end; ++t) {
        switch (tok_at(s, t).kind) {
            case Tok::LParen: case Tok::LSquare: case Tok::LBrace: ++depth; break;
            case Tok::RParen: case Tok::RSquare: case Tok::RBrace:
                if (depth <= 1) return t + 1;
                --depth;
                break;
            case Tok::Eof: return t;
            default: break;
        }
    }
    return end;
}

u32 skip_template_args(const Sema* s, u32 tok) {
    const u32* after = s->p->closers.find(tok);
    return after != nullptr ? (*after & ~kCloserSplit) : 0;
}

u32 template_args_end(const Sema* s, u32 tok) {
    const u32* after = s->p->closers.find(tok);
    if (after == nullptr) return 0;
    // A closer split off ">>" has no token: the arguments run up to the token that is left.
    return (*after & kCloserSplit) ? (*after & ~kCloserSplit) : *after - 1;
}

u32 skip_attribute(const Sema* s, u32 tok, u32 end) {
    const PpToken& t = tok_at(s, tok);
    if (t.kind == Tok::LSquare) return skip_group(s, tok, end);
    if (tok + 1 < end && tok_is(s, tok + 1, Tok::LParen)) return skip_group(s, tok + 1, end);
    return tok + 1;
}

Str ident_text(const Sema* s, u32 ident) { return strtab_get(&s->p->pp->session->idents, StrId{ident}); }

// Microsoft's __m128i and the others are unions of arrays, "x.m128i_u64[1]", where clang's are vectors: the element and the number of
// them that member `name` of a vector of `size` bytes is an array of. False where the name is not one of theirs.
bool vector_union_member(Sema* s, Str name, u32 size, QualType* element, u32* count) {
    if (name.len < 8 || name.data[0] != 'm' || size < 16) return false;
    const char* const bits = size == 16 ? "128" : size == 32 ? "256" : "512";
    if (std::memcmp(name.data + 1, bits, 3) != 0) return false;
    u32 at = 4;
    if (name.data[at] == 'i' || name.data[at] == 'd') ++at;
    if (name.data[at++] != '_') return false;
    const Str kind = {name.data + at, name.len - at};
    struct Row {
        const char* name;
        Builtin type;
        u32 size;
    };
    static constexpr Row rows[] = {
        {"i8", Builtin::Char, 1}, {"i16", Builtin::Short, 2}, {"i32", Builtin::Int, 4}, {"i64", Builtin::LongLong, 8}, {"u8", Builtin::UChar, 1},
        {"u16", Builtin::UShort, 2}, {"u32", Builtin::UInt, 4}, {"u64", Builtin::ULongLong, 8}, {"f32", Builtin::Float, 4}, {"f64", Builtin::Double, 8}};
    for (const Row& row : rows) {
        if (!str_eq(kind, str_from_cstr(row.name))) continue;
        *element = type_builtin(s, row.type);
        *count = size / row.size;
        return true;
    }
    return false;
}

// The lanes "v.xyzw", "v.rgba" or "v.s0f" (hex digits) name of an ext_vector_type vector of `lanes` lanes:
// how many, and which, up to 16. False where the name is not one of those forms.
bool vector_swizzle_lanes(Str name, u32 lanes, u32* picked, u32* count) {
    *count = 0;
    if (name.len == 0 || name.len > 16) return false;
    u64 at = 0;
    bool hex = name.data[0] == 's' || name.data[0] == 'S';
    if (hex) ++at;
    if (at >= name.len) return false;
    for (; at < name.len; ++at) {
        char ch = name.data[at];
        u32 lane = 99;
        if (hex) {
            lane = ch >= '0' && ch <= '9' ? static_cast<u32>(ch - '0') : ch >= 'a' && ch <= 'f' ? static_cast<u32>(ch - 'a' + 10) : ch >= 'A' && ch <= 'F' ? static_cast<u32>(ch - 'A' + 10) : 99;
        } else {
            lane = ch == 'x' || ch == 'r' ? 0 : ch == 'y' || ch == 'g' ? 1 : ch == 'z' || ch == 'b' ? 2 : ch == 'w' || ch == 'a' ? 3 : 99;
        }
        if (lane >= lanes) return false;
        picked[(*count)++] = lane;
    }
    return *count != 0;
}

bool token_integer(const Sema* s, u32 tok, u64* out) {
    const PpToken& t = tok_at(s, tok);
    if (t.kind != Tok::Number) return false;
    Str text = pp_spelling(s->p->pp, &s->p->arena, t);
    u64 value = 0;
    u64 i = 0;
    u32 base = 10;
    if (text.len > 2 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) {
        base = 16;
        i = 2;
    } else if (text.len > 1 && text.data[0] == '0') {
        base = 8;
        i = 1;
    }
    bool any = false;
    for (; i < text.len; ++i) {
        char c = text.data[i];
        u32 digit = 0;
        if (c == '\'') continue;
        if (c >= '0' && c <= '9') {
            digit = static_cast<u32>(c - '0');
        } else if (base == 16 && c >= 'a' && c <= 'f') {
            digit = static_cast<u32>(c - 'a' + 10);
        } else if (base == 16 && c >= 'A' && c <= 'F') {
            digit = static_cast<u32>(c - 'A' + 10);
        } else {
            break;
        }
        value = value * base + digit;
        any = true;
    }
    // Only a suffix may follow: u, l, ll, i64 and the like.
    for (; i < text.len; ++i) {
        char c = text.data[i];
        if (!(c == 'u' || c == 'U' || c == 'l' || c == 'L' || c == 'i' || c == '6' || c == '4' || c == '3' || c == '2' || c == '8' ||
              c == 'z' || c == 'Z')) {
            return false;
        }
    }
    *out = value;
    return any || base == 8;
}

namespace {

bool text_is(const Sema* s, u32 tok, const char* text) {
    const PpToken& t = tok_at(s, tok);
    if (t.kind != Tok::Identifier) return false;
    const Str name = ident_text(s, t.ident);
    return name.len != 0 && name.data[0] == text[0] && str_eq(name, str_from_cstr(text));
}

bool is_name_token(const PpToken& t) { return t.kind == Tok::Identifier && t.reserved == 0; }

}  // namespace

static bool attribute_arithmetic(Sema* s, u32* at, u32 end, Env env, u64* out, u32 depth);

// What "alignas(...)" gives whose operand, a type or a value, is `node`. False with *why if that is not known.
static bool read_alignas(Sema* s, u32 node, Env env, u32* align, Why* why) {
    const Node& n = s->p->nodes.data[node];
    if (n.kind != NodeKind::Type) {
        Value v = {};
        if (!eval_node(s, node, env, &v, why)) return false;
        *align = static_cast<u32>(v.bits);
        return true;
    }
    const QualType type = read_type_id(s, n.tok, n.extra, env);
    if (type == 0) return false;
    if (is_unresolved(s, type)) {
        *why = unresolved_why(s, type);
        return false;
    }
    u64 size = 0;
    return sema_size_align(s, type, &size, align, why);
}

u32 read_align_attributes(Sema* s, u32 first, u32 end, Env env, bool* no_unique_address, Why* why) {
    u32 align = 0;
    for (u32 t = first; t < end;) {
        const PpToken& tok = tok_at(s, t);
        Kw k = kw_of(tok);
        if (k == Kw::none && tok.kind != Tok::LSquare && tok.kind != Tok::LBrace) {
            ++t;
            continue;
        }
        if (tok.kind == Tok::LSquare && t + 1 < end && tok_is(s, t + 1, Tok::LSquare)) {
            u32 after = skip_group(s, t, end);
            for (u32 i = t; i + 2 < after; ++i) {
                if (text_is(s, i, "msvc") && tok_is(s, i + 1, Tok::ColonColon) && text_is(s, i + 2, "no_unique_address")) {
                    if (no_unique_address != nullptr) *no_unique_address = true;
                }
            }
            t = after;
            continue;
        }
        if (k == Kw::alignas_ && t + 1 < end && tok_is(s, t + 1, Tok::LParen)) {
            u32 after = skip_group(s, t + 1, end);
            const u32* node = s->p->bounds.find(t);
            if (node != nullptr) {
                // ("alignas(T...)": of each element, and nothing where there is none.)
                u32 packs[8] = {};
                u32 found = 0;
                u32 count = 0;
                const bool each = after - 2 > t + 2 && tok_is(s, after - 2, Tok::Ellipsis) && find_packs(s, t + 2, after - 2, env, packs, 8, &found, &count);
                Why reason = Why::None;
                bool known = true;
                for (u32 i = 0; i < (each ? count : 1u) && known; ++i) {
                    if (each) pack_begin(s, packs, found, env, i);
                    u32 one = 0;
                    known = read_alignas(s, *node, env, &one, &reason);
                    align = max_of(align, one);
                    if (each) pack_end(s, found);
                }
                // An alignment that is not known must not be taken for none.
                if (!known && *why == Why::None) *why = reason == Why::None ? Why::Constant : reason;
            } else if (*why == Why::None) {
                *why = Why::Syntax;
            }
            t = after;
            continue;
        }
        if ((k == Kw::declspec || k == Kw::attribute) && t + 1 < end && tok_is(s, t + 1, Tok::LParen)) {
            u32 after = skip_group(s, t + 1, end);
            for (u32 i = t + 2; i < after; ++i) {
                if (text_is(s, i, "align") || text_is(s, i, "aligned") || text_is(s, i, "__aligned__")) {
                    u64 value = 16;  // "aligned" alone: the largest alignment of any type
                    u32 at = i + 2;
                    u64 written = 0;
                    const u32* operand = s->p->bounds.find(i);
                    if (operand != nullptr) {
                        // (More than a number: "aligned(__alignof(T) * 2)", parsed.)
                        Value v = {};
                        Why reason = Why::None;
                        if (eval_number_node(s, *operand, env, &v, &reason)) {
                            value = v.bits;
                        } else if (*why == Why::None) {
                            *why = reason == Why::None ? Why::Constant : reason;
                        }
                    } else if (i + 3 < after && tok_is(s, i + 1, Tok::LParen) && attribute_arithmetic(s, &at, after - 1, env, &written, 0) && at < after - 1 && tok_is(s, at, Tok::RParen)) {
                        value = written;
                        i = at;
                    } else if (i + 1 < after && tok_is(s, i + 1, Tok::LParen) && *why == Why::None) {
                        *why = Why::Constant;  // (an operand that is not read here must not be taken for none)
                    }
                    align = max_of<u32>(align, static_cast<u32>(value));
                }
            }
            t = after;
            continue;
        }
        if ((k == Kw::class_ || k == Kw::struct_ || k == Kw::union_ || k == Kw::enum_ || k == Kw::interface_) && first != t) {
            // A class defined in the specifiers: its own attributes are its own.
            const u32* after = s->p->closers.find(t);
            if (after != nullptr && *after > t && *after <= end) {
                bool body = false;
                for (u32 i = t + 1; i < *after && !body; ++i) body = tok_is(s, i, Tok::LBrace);
                if (body) {
                    t = *after;
                    continue;
                }
                // (One only named, "typedef struct S __declspec(align(16)) T;": what stands after the name is the declaration's.
                // What stands before it says nothing, as clang ignores it.)
                ++t;
                while (t + 1 < end && (kw_at(s, t) == Kw::declspec || kw_at(s, t) == Kw::attribute) && tok_is(s, t + 1, Tok::LParen)) t = skip_group(s, t + 1, end);
                ++t;
                continue;
            }
        }
        if (tok.kind == Tok::LBrace) {
            t = skip_group(s, t, end);
            continue;
        }
        ++t;
    }
    return align;
}

// The value of an attribute's argument written of integers, + - * /, parentheses and the
// sizeof of a builtin type, "(4)*sizeof(float)": from *at, which is moved past it.

static bool attribute_factor(Sema* s, u32* at, u32 end, Env env, u64* out, u32 depth) {
    if (*at >= end || depth > 16) return false;
    if (tok_is(s, *at, Tok::LParen)) {
        ++*at;
        if (!attribute_arithmetic(s, at, end, env, out, depth + 1) || *at >= end || !tok_is(s, *at, Tok::RParen)) return false;
        ++*at;
        return true;
    }
    if ((kw_at(s, *at) == Kw::sizeof_ || kw_at(s, *at) == Kw::alignof_) && *at + 1 < end && tok_is(s, *at + 1, Tok::LParen)) {
        // (Of a type that is named: "__alignof(T)", a template's.)
        u32 close = skip_group(s, *at + 1, end);
        QualType type = close > *at + 3 && close <= end ? read_type_id(s, *at + 2, close - 1, env) : 0;
        u64 size = 0;
        u32 type_align = 0;
        Why why = Why::None;
        if (type != 0 && !is_unresolved(s, type) && sema_size_align(s, type, &size, &type_align, &why)) {
            *out = kw_at(s, *at) == Kw::sizeof_ ? size : type_align;
            *at = close;
            return true;
        }
    }
    if (kw_at(s, *at) == Kw::sizeof_ && *at + 1 < end && tok_is(s, *at + 1, Tok::LParen)) {
        // (Of a type of keywords: "sizeof(unsigned short)".)
        u32 t = *at + 2;
        u64 size = 4;
        u32 longs = 0;
        bool any = false;
        for (; t < end && !tok_is(s, t, Tok::RParen); ++t) {
            Kw k = kw_at(s, t);
            any = true;
            if (k == Kw::char_) size = 1;
            else if (k == Kw::short_) size = 2;
            else if (k == Kw::float_) size = 4;
            else if (k == Kw::double_) size = 8;
            else if (k == Kw::long_) ++longs;
            else if (k != Kw::int_ && k != Kw::unsigned_ && k != Kw::signed_) return false;
        }
        if (!any || t >= end) return false;
        if (longs >= 2) size = 8;  // (long is 4 bytes here, as int is; long double is double)
        *out = size;
        *at = t + 1;
        return true;
    }
    if (!token_integer(s, *at, out)) return false;
    ++*at;
    return true;
}

static bool attribute_term(Sema* s, u32* at, u32 end, Env env, u64* out, u32 depth) {
    if (!attribute_factor(s, at, end, env, out, depth)) return false;
    while (*at < end && (tok_is(s, *at, Tok::Star) || tok_is(s, *at, Tok::Slash))) {
        bool times = tok_is(s, *at, Tok::Star);
        ++*at;
        u64 other = 0;
        if (!attribute_factor(s, at, end, env, &other, depth) || (!times && other == 0)) return false;
        *out = times ? *out * other : *out / other;
    }
    return true;
}

static bool attribute_arithmetic(Sema* s, u32* at, u32 end, Env env, u64* out, u32 depth) {
    if (!attribute_term(s, at, end, env, out, depth)) return false;
    while (*at < end && (tok_is(s, *at, Tok::Plus) || tok_is(s, *at, Tok::Minus))) {
        bool plus = tok_is(s, *at, Tok::Plus);
        ++*at;
        u64 other = 0;
        if (!attribute_term(s, at, end, env, &other, depth)) return false;
        *out = plus ? *out + other : *out - other;
    }
    return true;
}

// The vector_size / ext_vector_type attribute among [first, end), in bytes or elements.
static bool read_vector_attribute(Sema* s, u32 first, u32 end, Env env, u32* size, bool* elements, u32* dependent_on = nullptr) {
    for (u32 t = first; t + 3 < end; ++t) {
        bool bytes = text_is(s, t, "vector_size") || text_is(s, t, "__vector_size__");
        bool count = text_is(s, t, "ext_vector_type") || text_is(s, t, "__ext_vector_type__");
        if (!(bytes || count) || !tok_is(s, t + 1, Tok::LParen)) continue;
        u64 value = 0;
        u32 at = t + 2;
        // (More than a number: "ext_vector_type(N)" of an alias template, parsed.)
        const u32* operand = s->p->bounds.find(t);
        if (operand != nullptr) {
            Value v = {};
            Why reason = Why::None;
            if (!eval_number_node(s, *operand, env, &v, &reason)) {
                // ("ext_vector_type(N)", N a template parameter alone: what a pattern matches.)
                const Node& n = s->p->nodes.data[*operand];
                if (dependent_on != nullptr && reason == Why::Dependent && n.kind == NodeKind::Name && n.ref != 0 && s->p->decls.data[n.ref].kind == DeclKind::TemplateValueParam) {
                    u32 param = n.ref;
                    TArg bound = {};
                    if (env.inst != 0 && find_binding(s, env.inst, param, &bound) && bound.kind == ArgKind::ValueParam) param = static_cast<u32>(bound.value);
                    *dependent_on = param;
                }
                *size = 0;
                *elements = count;
                return true;
            }
            value = v.bits;
        } else if (!attribute_arithmetic(s, &at, end, env, &value, 0) || at >= end || !tok_is(s, at, Tok::RParen)) {
            // ("T __attribute__((ext_vector_type(N)))" in a template argument, which the parser read no operand of.)
            const u32 param = t + 3 < end && tok_is(s, t + 3, Tok::RParen) ? s->p->tok_ref.data[t + 2] : 0;
            if (dependent_on == nullptr || param == 0 || s->p->decls.data[param].kind != DeclKind::TemplateValueParam) return false;
            *dependent_on = param;
            *size = 0;
            *elements = count;
            return true;
        }
        *size = static_cast<u32>(value);
        *elements = count;
        return true;
    }
    return false;
}

// Whether `name` is `word`, plain or as "__word__".
static bool attribute_spells(Str name, Str word) {
    if (name.len == word.len + 4 && name.data[0] == '_' && name.data[1] == '_' && name.data[name.len - 1] == '_' && name.data[name.len - 2] == '_') name = Str{name.data + 2, word.len};
    return str_eq(name, word);
}

// The first name in [first, end) that is written as an attribute of an "__attribute__((...))" and
// has a "(" after it: "mode" of "__attribute__((mode(DI)))". `end` where there is none.
static u32 gnu_attribute_in(Sema* s, u32 first, u32 end, Str word) {
    for (u32 tok = first; tok < end; ++tok) {
        if (kw_at(s, tok) != Kw::attribute) continue;
        u32 depth = 0;
        for (u32 i = tok + 1; i < end; ++i) {
            const PpToken& t = tok_at(s, i);
            if (t.kind == Tok::LParen) ++depth;
            else if (depth == 0 || (t.kind == Tok::RParen && --depth == 0)) break;
            else if (depth == 2 && t.kind == Tok::Identifier && i + 1 < end && tok_is(s, i + 1, Tok::LParen) && attribute_spells(ident_text(s, t.ident), word)) return i;
        }
    }
    return end;
}

// The words sema_writes_gnu_attribute answers for by looking, a bit each in Sema::gnu_words.
static constexpr Str kGnuWords[] = {str_lit("weak"), str_lit("internal_linkage"), str_lit("section"), str_lit("sysv_abi"), str_lit("naked"), str_lit("mode"), str_lit("noinline"), str_lit("always_inline"), str_lit("optnone"), str_lit("used"), str_lit("allocate"), str_lit("code_seg"), str_lit("retain")};
constexpr u32 kGnuWordCount = sizeof(kGnuWords) / sizeof(kGnuWords[0]);

u32 gnu_words_written(Sema* s) {
    if (s->gnu_words_built) return s->gnu_words;
    s->gnu_words_built = true;
    // (The prefix was looked through when its image was made.)
    s->gnu_words = s->p->look_gnu_words;
    const u32 count = s->p->toks.count;
    for (u32 tok = s->p->looked_tokens; tok < count; ++tok) {
        const Kw kw = kw_at(s, tok);
        if (kw != Kw::attribute && kw != Kw::declspec) continue;
        // (GNU's words are inside a second pair of parentheses, a __declspec's inside one.)
        const u32 inside = kw == Kw::attribute ? 2 : 1;
        u32 depth = 0;
        for (u32 i = tok + 1; i < count; ++i) {
            const PpToken& t = tok_at(s, i);
            if (t.kind == Tok::LParen) ++depth;
            else if (depth == 0 || (t.kind == Tok::RParen && --depth == 0)) break;
            else if (depth == inside && t.kind == Tok::Identifier) {
                Str name = ident_text(s, t.ident);
                for (u32 k = 0; k < kGnuWordCount; ++k) {
                    if (attribute_spells(name, kGnuWords[k])) s->gnu_words |= 1u << k;
                }
            }
        }
    }
    return s->gnu_words;
}

bool sema_writes_gnu_attribute(Sema* s, Str word) {
    u32 at = 0;
    while (at < kGnuWordCount && !str_eq(word, kGnuWords[at])) ++at;
    if (at == kGnuWordCount) return true;
    return (gnu_words_written(s) & (1u << at)) != 0;
}

// GNU's "__attribute__((mode(DI)))" between `first` and `end`, on the integer type `type`: the
// integer type of the mode's size, signed or not as `type` is. `type` itself where there is none.
static QualType apply_mode_attribute(Sema* s, u32 first, u32 end, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return type;
    // (Only an integer takes a mode: nothing is looked for otherwise, a class's specifiers
    // being its whole body.)
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Builtin || !builtin_is_integer(c.builtin) || c.builtin == Builtin::Bool) return type;
    if (!sema_writes_gnu_attribute(s, str_lit("mode"))) return type;
    u32 t = gnu_attribute_in(s, first, end, str_lit("mode"));
    if (t < end) {
        u32 at = t + 2;
        bool qi = text_is(s, at, "QI") || text_is(s, at, "__QI__") || text_is(s, at, "byte") || text_is(s, at, "__byte__");
        bool hi = text_is(s, at, "HI") || text_is(s, at, "__HI__");
        bool si = text_is(s, at, "SI") || text_is(s, at, "__SI__");
        bool di = text_is(s, at, "DI") || text_is(s, at, "__DI__") || text_is(s, at, "word") || text_is(s, at, "__word__") || text_is(s, at, "pointer") || text_is(s, at, "__pointer__");
        bool ti = text_is(s, at, "TI") || text_is(s, at, "__TI__");
        // (A mode not followed, "OI": the type is not known.)
        if (!(qi || hi || si || di || ti)) return type_unresolved(s, Why::Syntax, t);
        bool is_signed = builtin_is_signed(c.builtin);
        Builtin b = qi   ? (is_signed ? Builtin::SChar : Builtin::UChar)
                    : hi ? (is_signed ? Builtin::Short : Builtin::UShort)
                    : si ? (is_signed ? Builtin::Int : Builtin::UInt)
                    : di ? (is_signed ? Builtin::LongLong : Builtin::ULongLong)
                         : (is_signed ? Builtin::Int128 : Builtin::UInt128);
        return type_builtin(s, b) | (type & kQualMask);
    }
    return type;
}

u32 written_name_end(const Sema* s, u32 tok) {
    u32 end = tok;
    u32 limit = s->p->toks.count;
    if (end < limit && tok_is(s, end, Tok::ColonColon)) ++end;
    while (end < limit) {
        if (kw_at(s, end) == Kw::template_) ++end;
        if (end >= limit || tok_at(s, end).kind != Tok::Identifier) break;
        ++end;
        if (end < limit && tok_is(s, end, Tok::Less)) {
            u32 after = skip_template_args(s, end);
            if (after == 0) break;
            end = after;
        }
        if (end < limit && tok_is(s, end, Tok::ColonColon)) {
            ++end;
            continue;
        }
        break;
    }
    return end;
}

bool same_written_name(Sema* s, u32 a, u32 b) {
    u32 a_end = written_name_end(s, a);
    u32 b_end = written_name_end(s, b);
    if (a_end - a != b_end - b || a_end == a) return false;
    for (u32 i = 0; a + i < a_end; ++i) {
        const PpToken& x = tok_at(s, a + i);
        const PpToken& y = tok_at(s, b + i);
        if (x.kind != y.kind) return false;
        // "decltype(a)" and "decltype(b)" are not one name written twice.
        if (x.kind == Tok::Identifier && x.reserved != 0 && kw_of(x) != Kw::template_) return false;
        if (x.kind == Tok::Identifier) {
            if (x.ident != y.ident || s->p->tok_ref.data[a + i] != s->p->tok_ref.data[b + i]) return false;
        } else if (x.kind == Tok::Number) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(s->p->pp, &s->scratch, x), pp_spelling(s->p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
    return true;
}

bool same_type_as_written(Sema* s, QualType a, QualType b, u32 depth) {
    if (depth > 32) return false;
    QualType ca = canonical(s, a);
    QualType cb = canonical(s, b);
    if (ca == cb) return true;
    if (qt_quals(ca) != qt_quals(cb)) return false;
    const Type& ta = type_of(s, ca);
    const Type& tb = type_of(s, cb);
    if (ta.kind != tb.kind) return false;
    switch (ta.kind) {
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: return same_type_as_written(s, ta.a, tb.a, depth + 1);
        case TypeKind::Array: return ta.b == tb.b && ta.flags == tb.flags && same_type_as_written(s, ta.a, tb.a, depth + 1);
        case TypeKind::Unresolved: return same_written_name(s, ta.b, tb.b);
        default: return false;
    }
}

// ---- declarations ---------------------------------------------------------------------------

DeclInfo* info_of(Sema* s, u32 decl, u32 inst) {
    if (inst == 0) return &s->info.data[decl];
    bool added = false;
    u32* slot = s->info_index.find_or_add((u64{inst} << 32) | decl, 0, &added);
    if (added) {
        DeclInfo none = {};
        *slot = s->info.push(none);
    }
    return &s->info.data[*slot];
}


bool decl_is_dependent(const Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.flags & kDeclTemplated) return true;
    for (u32 sc = d.scope; sc > 1; sc = p->scopes.data[sc].parent) {
        if (p->scopes.data[sc].flags & kScopeTemplated) return true;
    }
    return false;
}


// Whether the tokens [first, end), but the one at `skip`, name only what depends on no template: fundamental types and classes,
// enums and typedefs that are no template's or are written without its parameters, specializations of a class template that is
// not itself inside a template, and in "decltype(...)" variables of a fixed type. `placeholder` is set where one is written.
static bool names_fixed_types(Sema* s, u32 first, u32 end, u32 skip, bool* placeholder, u32 depth) {
    const Parser* p = s->p;
    if (depth > 16) return false;
    u32 open = 0;  // parentheses open in "decltype(...)"
    for (u32 tok = first; tok < end; ++tok) {
        if (kw_at(s, tok) == Kw::auto_) *placeholder = true;
        if (kw_at(s, tok) == Kw::decltype_ && open == 0 && tok_is(s, tok + 1, Tok::LParen)) {
            open = 1;
            ++tok;
            continue;
        }
        if (open != 0) {
            if (tok_is(s, tok, Tok::LParen)) ++open;
            if (tok_is(s, tok, Tok::RParen)) --open;
        }
        if (tok == skip || p->toks.data[tok].kind != Tok::Identifier || kw_at(s, tok) != Kw::none) continue;
        const u32 decl = p->tok_ref.data[tok];
        // (A member of a specialization, "X<A>::type", is as fixed as the arguments, which are read here too.)
        u32 whole = tok;
        while (whole >= first + 2 && tok_is(s, whole - 1, Tok::ColonColon) && p->toks.data[whole - 2].kind == Tok::Identifier) whole -= 2;
        const bool of_specialization = whole >= first + 2 && tok_is(s, whole - 1, Tok::ColonColon) && tok_is(s, whole - 2, Tok::Greater);
        if (of_specialization && open == 0) {
            const DeclKind kind = p->decls.data[decl].kind;
            if (decl == 0 || kind == DeclKind::Typedef || kind == DeclKind::Class || (kind == DeclKind::ClassTemplate && tok_is(s, tok + 1, Tok::Less))) continue;
        }
        if (decl == 0) return false;
        const Decl& d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::Namespace: continue;
            case DeclKind::Class: case DeclKind::Enum:
                if (decl_is_dependent(s, decl)) return false;
                continue;
            case DeclKind::Typedef: {
                if (!decl_is_dependent(s, decl)) continue;
                const DeclSyntax* x = syntax_or_null(s, decl);
                bool inner = false;
                if (x == nullptr || x->spec_end <= x->spec_first || !names_fixed_types(s, x->spec_first, x->spec_end, d.tok, &inner, depth + 1) ||
                    !names_fixed_types(s, x->decl_first, x->decl_end, d.tok, &inner, depth + 1) || inner) {
                    return false;
                }
                continue;
            }
            case DeclKind::ClassTemplate:
                // (Without arguments it is the current instantiation, or takes them from what initializes.)
                if (!tok_is(s, tok + 1, Tok::Less)) return false;
                for (u32 sc = p->scopes.data[d.scope].parent; sc > 1; sc = p->scopes.data[sc].parent) {
                    if (p->scopes.data[sc].flags & kScopeTemplated) return false;
                }
                continue;
            case DeclKind::Var: case DeclKind::Param:
                if (open == 0 || (decl_is_dependent(s, decl) && !local_of_fixed_type(s, decl, depth + 1))) return false;
                continue;
            default: return false;
        }
    }
    return true;
}

// Whether a variable, parameter or structured binding of a template's function has a type that does not depend on the template:
// the written one names nothing that does, and neither does what a placeholder or an array of unknown bound takes it from.
bool local_of_fixed_type(Sema* s, u32 decl, u32 depth) {
    const Parser* p = s->p;
    if (depth > 16) return false;
    // (A binding is of what the whole is made of.)
    while (decl > 1 && p->decls.data[decl].kind == DeclKind::Binding) --decl;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Param && d.kind != DeclKind::Decomposition) return false;
    const ScopeKind scope = p->scopes.data[d.scope].kind;
    const DeclSyntax* x = syntax_or_null(s, decl);
    if ((scope != ScopeKind::Function && scope != ScopeKind::Block) || x == nullptr || x->spec_end <= x->spec_first) return false;
    bool from_initializer = false;
    const u32 name = d.kind == DeclKind::Decomposition ? 0 : d.tok;
    if (!names_fixed_types(s, x->spec_first, x->spec_end, name, &from_initializer, depth) ||
        !names_fixed_types(s, x->decl_first, x->decl_end, name, &from_initializer, depth)) {
        return false;
    }
    for (u32 tok = x->decl_first; tok + 1 < x->decl_end; ++tok) {
        if (d.kind != DeclKind::Decomposition && tok_is(s, tok, Tok::LSquare) && tok_is(s, tok + 1, Tok::RSquare)) from_initializer = true;
    }
    if (!from_initializer) return true;
    // (A parameter's initializer is its default argument.)
    if (d.kind == DeclKind::Param) return false;
    if (d.init != 0) return surely_independent(s, d.init, depth + 1);
    // ("for (auto x : range)": the range, told by its names alone.)
    if (!tok_is(s, x->decl_end, Tok::Colon)) return false;
    u32 open = 0;
    for (u32 tok = x->decl_end + 1; tok < p->toks.count; ++tok) {
        if (tok_is(s, tok, Tok::LParen)) ++open;
        if (tok_is(s, tok, Tok::RParen) && open-- == 0) return true;
        if (p->toks.data[tok].kind != Tok::Identifier || kw_at(s, tok) != Kw::none) continue;
        const u32 named = p->tok_ref.data[tok];
        if (named == 0) return false;
        const DeclKind kind = p->decls.data[named].kind;
        if (kind != DeclKind::Var && kind != DeclKind::Param) return false;
        if (decl_is_dependent(s, named) && !local_of_fixed_type(s, named, depth + 1)) return false;
    }
    return false;
}

// Whether a data member of a class template has a written type that names nothing of the template.
static bool member_of_a_fixed_type(Sema* s, u32 decl, u32 depth) {
    const DeclSyntax* x = syntax_or_null(s, decl);
    const u32 name = s->p->decls.data[decl].tok;
    bool placeholder = false;
    return x != nullptr && x->spec_end > x->spec_first && names_fixed_types(s, x->spec_first, x->spec_end, name, &placeholder, depth) &&
           names_fixed_types(s, x->decl_first, x->decl_end, name, &placeholder, depth);
}

// Whether "name", a static member of a class template written "X<A>::name", has arguments that depend on nothing.
static bool member_of_a_fixed_specialization(Sema* s, u32 name, u32 depth) {
    if (name < 4 || !tok_is(s, name - 1, Tok::ColonColon) || !tok_is(s, name - 2, Tok::Greater)) return false;
    u32 open = 0;
    for (u32 tok = name - 2; tok > 0; --tok) {
        if (tok_is(s, tok, Tok::Greater)) ++open;
        if (tok_is(s, tok, Tok::Less) && --open == 0) {
            bool placeholder = false;
            return names_fixed_types(s, tok - 1, name - 1, 0, &placeholder, depth) && !placeholder;
        }
    }
    return false;
}

// Whether the expression or Type `node` is told not to depend on a template's parameters, its type that is,
// [temp.dep.expr]: its value may.
bool surely_independent(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (depth > 16) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: case NodeKind::Char: case NodeKind::String: case NodeKind::Bool: case NodeKind::Nullptr:
        case NodeKind::Sizeof: case NodeKind::SizeofPack: case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::TypeTrait:
            return true;
        case NodeKind::Name: {
            if (n.ref == 0) return false;
            const Decl& d = p->decls.data[n.ref];
            if (d.kind == DeclKind::Enumerator || d.kind == DeclKind::Function || d.kind == DeclKind::Var) {
                if (!decl_is_dependent(s, n.ref) || member_of_a_fixed_specialization(s, n.tok, depth)) return true;
            }
            if (d.kind == DeclKind::FunctionTemplate) {
                // ("f<A>" of arguments that depend on nothing, or "f" given such: no member of a template.)
                for (u32 sc = d.scope; sc > 1; sc = p->scopes.data[sc].parent) {
                    if (sc != d.scope && (p->scopes.data[sc].flags & kScopeTemplated)) return false;
                    if (p->scopes.data[sc].kind == ScopeKind::Class) return false;
                }
                if (!tok_is(s, n.tok + 1, Tok::Less)) return true;
                const u32 after = skip_template_args(s, n.tok + 1);
                bool placeholder = false;
                return after != 0 && names_fixed_types(s, n.tok + 2, after - 1, 0, &placeholder, depth) && !placeholder;
            }
            // (A data member named by itself is of the type it is declared with.)
            if (d.kind == DeclKind::Field) return !decl_is_dependent(s, n.ref) || member_of_a_fixed_type(s, n.ref, depth);
            return local_of_fixed_type(s, n.ref, depth);
        }
        case NodeKind::Type: {
            bool placeholder = false;
            return names_fixed_types(s, n.tok, n.extra, 0, &placeholder, depth);
        }
        // (A cast is of the type written, whatever is cast; "auto(x)" is of what x is.)
        case NodeKind::CStyleCast: case NodeKind::NamedCast: case NodeKind::Construct: {
            if (n.first == 0) return false;
            const Node& written = p->nodes.data[n.first];
            if (written.kind != NodeKind::Type) return false;
            bool placeholder = false;
            if (!names_fixed_types(s, written.tok, written.extra, 0, &placeholder, depth)) return false;
            for (u32 c = written.next; placeholder && c != 0; c = p->nodes.data[c].next) {
                if (!surely_independent(s, c, depth + 1)) return false;
            }
            return true;
        }
        // (A member of an object of a fixed type, but a template given arguments.)
        case NodeKind::Member: return n.first != 0 && !tok_is(s, n.tok + 1, Tok::Less) && surely_independent(s, n.first, depth + 1);
        case NodeKind::Paren: case NodeKind::Unary: case NodeKind::Postfix: case NodeKind::Binary: case NodeKind::Assign: case NodeKind::Conditional:
        case NodeKind::Call: case NodeKind::InitList: case NodeKind::Subscript:
            for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) {
                if (!surely_independent(s, c, depth + 1)) return false;
            }
            return true;
        default: return false;
    }
}

u32 tag_key(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.name == 0) return decl;
    // (Declarations are not added to after parsing: what is found once stays so.)
    u32* known = &s->tag_keys.data[decl];
    if (*known != 0) return *known - 1;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    if (latest == nullptr) {
        *known = decl + 1;
        return decl;
    }
    u32 key = decl;
    u32 steps = 0;
    bool seen = false;
    for (u32 x = *latest; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& one = p->decls.data[x];
        if (one.kind == d.kind && !(one.flags & kDeclHidden) && one.scope == d.scope) {
            key = x;
            seen = true;
        }
    }
    if (!seen) key = decl;
    *known = key + 1;
    return key;
}

u32 class_key_in(Sema* s, u32 cls, u32 inst) {
    const Parser* p = s->p;
    const u32 tmpl = inst != 0 ? s->insts.data[inst].tmpl : 0;
    if (tmpl != 0 && p->decls.data[tmpl].kind == DeclKind::ClassTemplate && p->decls.data[tmpl].name == p->decls.data[cls].name &&
        p->decls.data[tmpl].scope == p->decls.data[cls].scope) {
        const u32 first = p->decls.data[template_key(s, tmpl)].target;
        if (first != 0) return first;
    }
    return tag_key(s, cls);
}

static u32 find_tag_definition(Sema* s, u32 decl);

u32 tag_definition(Sema* s, u32 decl) {
    if (s->p->decls.data[decl].flags & kDeclDefinition) return decl;
    // (Declarations are not added to after parsing: what is found once stays so.)
    u32* known = &s->tag_defs.data[decl];
    if (*known == 0) *known = find_tag_definition(s, decl) + 1;
    return *known - 1;
}

static u32 find_tag_definition(Sema* s, u32 decl) {
    const Parser* p = s->p;
    u32 key = tag_key(s, decl);
    const Decl& k = p->decls.data[key];
    if (k.flags & kDeclDefinition) return key;
    if (k.own_scope != 0) {
        u32 owner = p->scopes.data[k.own_scope].owner;
        if (owner != 0 && (p->decls.data[owner].flags & kDeclDefinition)) return owner;
    }
    if (k.name == 0) return 0;
    const u32* latest = p->names.find((u64{k.scope} << 32) | k.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& one = p->decls.data[x];
        if (one.kind == k.kind && (one.flags & kDeclDefinition) && !(one.flags & kDeclHidden)) return x;
    }
    return 0;
}

static QualType read_decl_type(Sema* s, u32 decl, u32 inst, bool as_written);
static bool in_instance_of_template(const Sema* s, u32 decl, u32 inst);


// Whether the expression is made of numbers and operators alone, no name: what does not depend on
// anything, and so is told the same wherever it is.
bool number_expression(Sema* s, u32 node) {
    const Node& n = s->p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: return true;
        case NodeKind::Paren: case NodeKind::Unary: return n.first != 0 && number_expression(s, n.first);
        case NodeKind::Binary: return n.first != 0 && s->p->nodes.data[n.first].next != 0 && number_expression(s, n.first) && number_expression(s, s->p->nodes.data[n.first].next);
        default: return false;
    }
}

namespace {

struct Reader {
    Sema* s;
    u32 pos;
    u32 end;
    u32 name_tok;  // the declaration's own name, to tell "T (x)" from "T (int)"
    Env env;
    bool ellipsis;  // read_declarator: "..." stood where the name goes
    bool local_object;  // the declarator is a block's own variable's: in C++ too, as clang has it,
                        //   an array bound that is not a constant makes a variable-length array
};

// Whether the expression at `node` reads a parameter or an automatic variable of a function.
bool names_a_local(Sema* s, u32 node, u32 depth) {
    if (node == 0 || depth > 64) return false;
    const Node& n = s->p->nodes.data[node];
    if (n.kind == NodeKind::Name && n.ref != 0) {
        const Decl& d = s->p->decls.data[n.ref];
        if (d.kind == DeclKind::Param) return true;
        if (d.kind == DeclKind::Var && d.scope != 0) {
            const ScopeKind where = s->p->scopes.data[d.scope].kind;
            return (where == ScopeKind::Block || where == ScopeKind::Function) && !has_specifier(s, n.ref, Kw::static_) && !has_specifier(s, n.ref, Kw::extern_);
        }
    }
    for (u32 child = n.first; child != 0; child = s->p->nodes.data[child].next) {
        if (names_a_local(s, child, depth + 1)) return true;
    }
    return false;
}

QualType read_declarator(Reader* r, QualType base, bool* has_name);
QualType read_specifiers(Reader* r);

QualType hidden_typedef(Sema* s, u32 decl) {
    const u32* words = s->p->keywords->words;
    u32 name = s->p->decls.data[decl].name;
    if (name == words[kWord_size_t_]) return type_typedef(s, decl, type_builtin(s, Builtin::ULongLong), 0);
    // __builtin_va_list and its relatives are "char *" on x64 Windows.
    return type_typedef(s, decl, type_pointer(s, type_builtin(s, Builtin::Char)), 0);
}

// ---- names ----------------------------------------------------------------------------------

enum class NamedKind : u8 { None, Type, Namespace, Template, Value };

// What a name stands for.
struct Named {
    NamedKind kind;
    bool late;      // None: the declaration found is inside a template that the instance does not
                    // instantiate (a base's): the name has to be looked up again in the instance
    QualType type;  // Type: the type. None: an Unresolved type that says why.
    u32 decl;       // Template: its key. Namespace, Value: the declaration.
    u32 inst;       // Template: the instance it is a member of. Value: the instance it is in.
    u32 ttp;        // Template: the template template parameter it stands for here, 0 if none
};

Named named_none(Sema* s, Why why, u32 tok) {
    Named n = {};
    n.type = type_unresolved(s, why, tok);
    return n;
}

Named named_late(Sema* s, u32 tok) {
    Named n = named_none(s, Why::Template, tok);
    n.late = true;
    return n;
}

Named named_type(Sema* s, QualType type, u32 tok) {
    if (type == 0) return named_none(s, Why::Syntax, tok);
    Named n = {};
    if (type_of(s, type).kind == TypeKind::Unresolved) {
        n.type = type;
        return n;
    }
    n.kind = NamedKind::Type;
    n.type = type;
    return n;
}

Named named_template(u32 key, u32 parent) {
    Named n = {};
    n.kind = NamedKind::Template;
    n.decl = key;
    n.inst = parent;
    return n;
}

bool is_type_like(DeclKind kind) {
    switch (kind) {
        case DeclKind::Class: case DeclKind::Enum: case DeclKind::Typedef: case DeclKind::UsingDecl: case DeclKind::TemplateTypeParam:
        case DeclKind::TemplateTemplateParam: case DeclKind::ClassTemplate: case DeclKind::AliasTemplate: case DeclKind::Namespace:
        case DeclKind::NamespaceAlias: return true;
        default: return false;
    }
}

// Whether "typename T::x", where `decl` of instance `inst` is what the class declares of the name x, certainly names no type: `member`
// is what it was read as, `scoped` that a "::" follows, before which only what can stand there counts, and `args` that arguments do.
static bool typename_names_none(Sema* s, const Named& member, u32 decl, u32 inst, u32 after, bool args) {
    const Parser* p = s->p;
    const bool scoped = tok_is(s, after, Tok::ColonColon);
    if (member.kind == NamedKind::Template && !args) {
        // (A template without its arguments. One whose arguments an initializer tells, "typename T::x{a}", stays.)
        return !tok_is(s, after, Tok::LParen) && !tok_is(s, after, Tok::LBrace) && !tok_is(s, after, Tok::Identifier);
    }
    if (member.kind == NamedKind::Type && args && !is_unresolved(s, member.type)) return true;  // ("typename T::template x<int>" of a type)
    u32 found = 0;
    u32 found_inst = 0;
    if (p->decls.data[decl].kind == DeclKind::UsingDecl && used_base_member(s, decl, inst, &found, &found_inst) == Found::Yes) decl = found;
    bool other = false;
    for (u32 x = decl, steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != p->decls.data[decl].scope) continue;
        const bool value = d.kind == DeclKind::Field || d.kind == DeclKind::Var || d.kind == DeclKind::Function ||
                           d.kind == DeclKind::FunctionTemplate || d.kind == DeclKind::VarTemplate || d.kind == DeclKind::Enumerator;
        if (value && !scoped) return true;
        other = other || !value;
    }
    return !other;
}

Named read_name(Reader* r, bool* single_param);
Named resolve_decl(Sema* s, u32 decl, u32 inst, u32 tok, bool with_args);

// "using Q::name;" in a class, where Q depends on the instance: the member `name` of Q there.
Named resolve_using(Sema* s, u32 decl, u32 inst, u32 tok, bool with_args) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    u32 name_tok = d.tok;
    if (name_tok < 2 || !tok_is(s, name_tok - 1, Tok::ColonColon) || d.name == 0 || d.name >= kNameSpecial) return named_none(s, Why::Syntax, tok);
    u32 first = name_tok;
    u32 nested = 0;  // closing brackets passed, of template arguments or decltype(...)
    for (u32 steps = 0; first > 0 && steps < 4096; ++steps) {
        Kw k = kw_at(s, first - 1);
        Tok kind = tok_at(s, first - 1).kind;
        // (Or the comma before a later name of one declaration, "using a::h, a::less;", but not
        // one between template arguments, "using B<int, char>::f;".)
        if (k == Kw::using_ || k == Kw::typename_ || (kind == Tok::Comma && nested == 0)) break;
        nested += kind == Tok::RParen ? 1 : angles_closed(tok_at(s, first - 1));
        if ((kind == Tok::Less || kind == Tok::LParen) && nested > 0) --nested;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace) return named_none(s, Why::Syntax, tok);
        --first;
    }
    bool outside = false;
    u32 owner = owner_inst(s, decl, inst, &outside);
    if (outside) return named_late(s, tok);
    // ("using ::S;": the global namespace's, which the parser found.)
    if (first + 1 == name_tok && d.target != 0) return resolve_decl(s, d.target, inst, tok, with_args);
    Reader q = {s, first, name_tok - 1, 0, Env{owner, decl}, false};
    bool single = false;
    Named base = read_name(&q, &single);
    // "using typename T::type...;" where T is a pack of the class: the name is found in each
    // element, and one of them stands for it here.
    if (base.kind == NamedKind::None && tok_is(s, name_tok + 1, Tok::Ellipsis) && first + 2 == name_tok && owner != 0) {
        u32 cls = s->insts.data[owner].tmpl != 0 ? s->insts.data[owner].tmpl : 0;
        u32 params[16];  // plain-data-ok: template_params fills `count`
        u32 count = cls != 0 ? template_params(s, cls, params, 16) : 0;
        for (u32 i = 0; i < count && i < 16; ++i) {
            const Decl& pd = p->decls.data[params[i]];
            TArg arg = {};
            if (pd.kind != DeclKind::TemplateTypeParam || !(pd.flags & kDeclPack) || pd.name != tok_at(s, first).ident) continue;
            if (find_binding(s, owner, params[i], &arg) && arg.kind == ArgKind::Pack && pack_count(arg) != 0) {
                const TArg& one = s->targs.data[pack_first(arg)];
                if (one.kind == ArgKind::Type) {
                    base = named_type(s, one.type, tok);
                }
            }
            break;
        }
    }
    // ("using G::M;" in a template's body: the member of a namespace the parser found.)
    if (base.kind == NamedKind::Namespace && d.target != 0) return resolve_decl(s, d.target, inst, tok, with_args);
    if (base.kind != NamedKind::Type) return base.kind == NamedKind::None ? base : named_none(s, Why::Syntax, tok);
    if (is_unresolved(s, base.type)) return named_none(s, unresolved_why(s, base.type), tok);
    const Type& ct = canonical_type(s, base.type);
    if (ct.kind != TypeKind::Record) return named_none(s, Why::Substitution, tok);
    u32 found = 0;
    u32 found_inst = 0;
    Why why = Why::None;
    switch (lookup_in_class(s, ct.a, ct.d, d.name, &found, &found_inst, &why, 0)) {
        case Found::Yes: return resolve_decl(s, found, found_inst, tok, with_args);
        case Found::Unknown: return named_none(s, why, tok);
        default: return named_none(s, Why::Substitution, tok);
    }
}

// What a declaration found by lookup stands for, read in `inst`.
Named resolve_decl(Sema* s, u32 decl, u32 inst, u32 tok, bool with_args) {
    const Parser* p = s->p;
    // A function or variable may hide a class of the same name; where a type is asked for, the
    // class is meant.
    if (decl != 0 && !is_type_like(p->decls.data[decl].kind)) {
        u32 steps = 0;
        for (u32 x = p->decls.data[decl].prev_named; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            if (is_type_like(p->decls.data[x].kind)) {
                decl = x;
                break;
            }
        }
    }
    for (u32 steps = 0; steps < 32; ++steps) {
        if (decl == 0) return named_none(s, Why::UnknownName, tok);
        const Decl& d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::Class: {
                u32 cls = decl;
                bool injected = false;
                if (d.flags & kDeclHidden) {
                    if (d.target == 0) return named_type(s, type_record(s, decl, 0), tok);  // type_info, _GUID
                    cls = d.target;
                    injected = true;
                }
                u16 flags = p->decls.data[cls].flags;
                if (flags & (kDeclTemplated | kDeclSpecialization)) {
                    // The class of a template or of a specialization, by its own name inside
                    // itself: the instance being read, or the template again if arguments follow.
                    u32 found = 0;
                    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
                        if (s->insts.data[i].pattern == cls) {
                            found = i;
                            break;
                        }
                    }
                    if (found == 0 && is_explicit_specialization(s, cls)) found = specialization_inst(s, cls);
                    if (with_args) {
                        u32 tmpl = template_of_class(s, cls);
                        if (tmpl == 0) return named_none(s, Why::Template, tok);
                        if (found != 0) return named_template(tmpl, s->insts.data[found].parent);
                        bool outside = false;
                        u32 owner = owner_inst(s, tmpl, inst, &outside);
                        if (outside) return named_late(s, tok);
                        return named_template(tmpl, owner);
                    }
                    if (found != 0) {
                        const Inst& in = s->insts.data[found];
                        return named_type(s, type_record(s, p->decls.data[in.tmpl].target, found), tok);
                    }
                    if (injected && inst == 0 && s->own_pattern != 0 && tag_key(s, cls) == tag_key(s, s->own_pattern)) {
                        // (In a class template's constructor read as a guide, its own name is
                        // the template given its own parameters, which the guide deduces from an
                        // object of a specialization: "deque(const deque&, const _Alloc&)".)
                        u32 tmpl = template_of_class(s, cls);
                        u32 params[16];  // plain-data-ok: template_params fills `count`
                        // (The parameters of its definition, which the guide deduces: those of a friend declaration in another template, where
                        // that is the first of it, are a level deeper.)
                        const u32 head = tmpl != 0 ? template_definition(s, tmpl) : 0;
                        u32 count = head != 0 ? template_params(s, head, params, 16) : 0;
                        TArg own[16] = {};
                        bool plain = count != 0 && count <= 16;
                        for (u32 i = 0; i < count && plain; ++i) {
                            const Decl& pd = p->decls.data[params[i]];
                            const bool pack = (pd.flags & kDeclPack) != 0;
                            plain = pd.kind == DeclKind::TemplateTypeParam || (pd.kind == DeclKind::TemplateValueParam && !pack);
                            if (pd.kind == DeclKind::TemplateTypeParam) {
                                own[i].kind = ArgKind::Type;
                                own[i].type = type_param(s, params[i]);
                                if (pack) {  // ("Tuple<T...>")
                                    TArg expansion = {};
                                    expansion.kind = ArgKind::Expansion;
                                    expansion.value = s->targs.count;
                                    s->targs.push(own[i]);
                                    own[i] = expansion;
                                }
                            } else {
                                own[i].kind = ArgKind::ValueParam;
                                own[i].value = params[i];
                            }
                        }
                        bool outside = false;
                        u32 owner = plain ? owner_inst(s, tmpl, inst, &outside) : 0;
                        QualType made = plain && !outside ? apply_template(s, tmpl, owner, own, count, tok) : 0;
                        // (A specialization with parameters for arguments: dependent, as "deque<_Ty, _Alloc>" written is.)
                        if (made != 0 && (!is_unresolved(s, made) || unresolved_why(s, made) == Why::Dependent)) return named_type(s, made, tok);
                    }
                    if (inst != 0 || !injected) return named_late(s, tok);
                    return named_none(s, Why::Dependent, tok);
                }
                bool outside = false;
                u32 owner = owner_inst(s, cls, inst, &outside);
                // (In one defined for an instance of a partial specialization, "template <> struct C<int*>::N": that instance.)
                if (outside && injected) {
                    owner = owner_inst(s, decl, inst, &outside);
                    if (!outside) return named_type(s, member_class_type(s, cls, owner), tok);
                }
                if (outside) return named_late(s, tok);
                return named_type(s, type_record(s, tag_key(s, cls), owner), tok);
            }
            case DeclKind::Enum: {
                bool outside = false;
                u32 owner = owner_inst(s, decl, inst, &outside);
                if (outside) return named_late(s, tok);
                return named_type(s, type_enum(s, tag_key(s, decl), owner), tok);
            }
            case DeclKind::Typedef: {
                if (d.flags & kDeclTemplated) return named_none(s, Why::Template, tok);
                if (d.flags & kDeclHidden) return named_type(s, hidden_typedef(s, decl), tok);
                bool outside = false;
                u32 owner = owner_inst(s, decl, inst, &outside);
                // One declared in a function's body is read with the arguments its body is.
                if ((d.flags & kDeclLocal) && inst != 0 && (owner == 0 || outside)) {
                    owner = inst;
                    outside = false;
                }
                if (outside && inst == 0 && s->own_pattern != 0 && s->p->scopes.data[d.scope].owner == s->own_pattern) {
                    // (In a class template's constructor read as a guide, one of its own that is
                    // just a parameter of the template, "typedef InElementType ElementType;": that
                    // parameter, which the guide deduces, "TArray(const ElementType* Ptr, SizeType Count)".)
                    QualType under = read_decl_type(s, decl, 0, true);
                    const Type ut = under != 0 ? type_of(s, canonical(s, under)) : Type{};
                    if (ut.kind == TypeKind::Param && qt_quals(canonical(s, under)) == 0 && s->p->decls.data[ut.a].kind == DeclKind::TemplateTypeParam &&
                        !(s->p->decls.data[ut.a].flags & kDeclPack)) {
                        return named_type(s, type_typedef(s, decl, under, 0), tok);
                    }
                    // (Or a pointer or reference to one, "using const_pointer = const _Elem*;",
                    // "basic_string_view(const const_pointer)".)
                    QualType pointee = under;
                    for (u32 level = 0; level < 4 && pointee != 0; ++level) {
                        const Type pt = type_of(s, canonical(s, pointee));
                        if (pt.kind != TypeKind::Pointer && pt.kind != TypeKind::LValueRef && pt.kind != TypeKind::RValueRef) break;
                        pointee = pt.a;
                    }
                    const Type et = pointee != under && pointee != 0 ? type_of(s, canonical(s, pointee)) : Type{};
                    if (et.kind == TypeKind::Param && s->p->decls.data[et.a].kind == DeclKind::TemplateTypeParam && !(s->p->decls.data[et.a].flags & kDeclPack)) {
                        return named_type(s, type_typedef(s, decl, under, 0), tok);
                    }
                    // (Or a specialization of another template with the parameters for its
                    // arguments, "using VectorType = UE::Math::TVector<T>;", which the guide
                    // deduces them from.)
                    if (ut.kind == TypeKind::Record && ut.d != 0 && s->insts.data[ut.d].tmpl != 0) {
                        return named_type(s, type_typedef(s, decl, under, 0), tok);
                    }
                }
                if (outside) return named_late(s, tok);
                // (One declared in a lambda with "auto" parameters that names them, "using FType =
                // typename decltype(Policy)::FType;", is read again while they are bound to a
                // call's types: see read_decl_type.)
                QualType under = decl_type(s, decl, owner);
                if (under == 0) return named_none(s, Why::Syntax, tok);
                if (type_of(s, under).kind == TypeKind::Unresolved) return named_type(s, under, tok);
                return named_type(s, type_typedef(s, decl, under, owner), tok);
            }
            case DeclKind::UsingDecl:
                // ("using typename B<false>::Rt;" in a class that is not a template: the parser
                // found Rt in the template B, which only the instance B<false> gives a type.)
                if (d.target != 0 && !decl_is_dependent(s, decl) && !decl_is_dependent(s, d.target)) {
                    decl = d.target;
                    continue;
                }
                return resolve_using(s, decl, inst, tok, with_args);
            case DeclKind::TemplateTypeParam: {
                TArg arg = {};
                if (find_binding(s, inst, decl, &arg)) {
                    if (arg.kind == ArgKind::Type) return named_type(s, arg.type, tok);
                    return named_none(s, Why::Dependent, tok);  // a pack that is not expanded here
                }
                return named_type(s, type_param(s, decl), tok);
            }
            case DeclKind::TemplateTemplateParam: {
                TArg arg = {};
                if (find_binding(s, inst, decl, &arg)) {
                    if (arg.kind == ArgKind::Template) {
                        Named bound = named_template(static_cast<u32>(arg.value), static_cast<u32>(arg.value >> 32));
                        bound.ttp = decl;
                        return bound;
                    }
                    return named_none(s, Why::Dependent, tok);
                }
                return named_template(decl, 0);
            }
            case DeclKind::ClassTemplate:
            case DeclKind::AliasTemplate: {
                if (d.flags & kDeclHidden) return named_template(decl, 0);  // __make_integer_seq and its kind
                bool outside = false;
                u32 owner = owner_inst(s, decl, inst, &outside);
                if (outside) return named_late(s, tok);
                return named_template(template_key(s, decl), owner);
            }
            case DeclKind::Namespace: {
                Named n = {};
                n.kind = NamedKind::Namespace;
                n.decl = decl;
                return n;
            }
            case DeclKind::NamespaceAlias:
                decl = d.target;
                continue;
            default: {
                Named n = {};
                n.kind = NamedKind::Value;
                n.decl = decl;
                n.inst = inst;
                return n;
            }
        }
    }
    return named_none(s, Why::UnknownName, tok);
}

bool is_name_at(const Sema* s, u32 tok) { return is_name_token(tok_at(s, tok)); }

// The base of class `cls` (in `inst`), or of its bases, that is a specialization of class
// template `tmpl`: its type, or 0 if none is or two are.
static QualType specialization_among_bases(Sema* s, u32 cls, u32 inst, u32 tmpl, u32 depth) {
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    // (Read where the class is defined: "cls" may be a declaration of it ahead of that.)
    u32 def = 0;
    u32 env = 0;
    if (depth > kMostLevels || !class_pattern(s, cls, inst, &def, &env, &why)) return 0;
    if ((info_of(s, def, env)->state & kInfoBasesBusy) || !class_bases(s, def, env, &bases, &count, &why)) return 0;
    QualType found = 0;
    for (u32 i = 0; i < count; ++i) {
        const BaseSpec base = bases[i];
        QualType one = 0;
        // (A member class of a specialization, "struct s : sched", has the specialization's instance but is not it.)
        if (base.inst != 0 && s->insts.data[base.inst].tmpl == tmpl && template_of_class(s, base.decl) == tmpl) {
            one = type_record(s, base.decl, base.inst);
        } else {
            one = specialization_among_bases(s, base.decl, base.inst, tmpl, depth + 1);
        }
        if (one == 0) continue;
        if (found != 0 && found != one) return 0;
        found = one;
    }
    return found;
}

// "TFilterCollection::Add" in a member of a class whose base is a specialization of that
// template: the name injected into the base is that specialization (which the parser, not
// looking into the bases, did not find).
static QualType inherited_specialization(Sema* s, Env env, u32 tmpl) {
    const Parser* p = s->p;
    if (env.of == 0) return 0;
    for (u32 sc = p->decls.data[env.of].scope, steps = 0; sc > 1 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind != ScopeKind::Class || scope.owner == 0) continue;
        u32 cls = scope.owner;
        // (Only a class outside every template here: in one, its bases depend on the instance.)
        if (p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) return 0;
        bool outside = false;
        u32 cls_inst = owner_inst(s, cls, env.inst, &outside);
        if (outside || cls_inst != 0 || decl_is_dependent(s, cls)) return 0;
        // (None among this class's bases: the classes around it are looked in next, "Base" in a member of a class nested in one.)
        const QualType found = specialization_among_bases(s, cls, 0, tmpl, 0);
        if (found != 0) return found;
    }
    return 0;
}

// [::] name [<args>] :: ... name [<args>]: what it names. Stops after the last component.
// *single_param is set if the whole name is one template parameter.
// In a member of a partial specialization defined outside it, "Result" of Q<R, V<N, R>,
// V<N, R>>::operator(): the parser placed the body among the class template's own and found the
// name there, in another specialization of the template. The partial specialization's instance
// around `env`, when `named` is a member of another class of the same template; else 0.
static u32 partial_instance_for(Sema* s, Env env, u32 named) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[named];
    if (d.parent == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return 0;
    const Decl& owner = p->decls.data[d.parent];
    if (owner.kind != DeclKind::Class || !(owner.flags & (kDeclTemplated | kDeclSpecialization))) return 0;
    for (u32 i = env.inst, depth = 0; i != 0 && depth < 4; i = s->insts.data[i].parent, ++depth) {
        const Inst& in = s->insts.data[i];
        if (in.pattern == 0 || in.pattern == d.parent || in.tmpl == 0 || p->decls.data[in.pattern].kind != DeclKind::Class ||
            !(p->decls.data[in.pattern].flags & kDeclSpecialization) || is_explicit_specialization(s, in.pattern)) {
            continue;
        }
        if (p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || tag_key(s, p->decls.data[in.tmpl].target) != tag_key(s, d.parent)) continue;
        return i;
    }
    return 0;
}

// Whether what a class template's parameters take is told by what is written alone: it is no member
// of a template, whose own arguments its parameters may name, and no parameter is "auto".
static bool parameters_tell(Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[tmpl];
    if (d.scope == 0 || (p->scopes.data[d.scope].flags & kScopeTemplated)) return false;
    for (u32 tok = d.tok, steps = 0; tok > 0 && steps < 256; --tok, ++steps) {
        const Kw k = kw_at(s, tok - 1);
        if (k == Kw::auto_ || k == Kw::decltype_) return false;
        if (k == Kw::template_) return true;
    }
    return false;
}

// Whether the name at token `first` is an elaborated one, "class T::X".
static bool follows_class_key(Sema* s, u32 first) {
    if (first == 0) return false;
    const Kw k = kw_at(s, first - 1);
    return k == Kw::class_ || k == Kw::struct_ || k == Kw::union_;
}

// Whether `member`, found in class `cls` by its name in the declaration of function `of`, is that class's own name in itself.
static bool names_own_constructor(Sema* s, u32 member, u32 cls, u32 of) {
    const Decl& d = s->p->decls.data[member];
    const DeclKind in = of != 0 ? s->p->decls.data[of].kind : DeclKind::None;
    return (in == DeclKind::Function || in == DeclKind::FunctionTemplate) && d.kind == DeclKind::Class && (d.flags & kDeclHidden) && d.target != 0 && tag_key(s, d.target) == tag_key(s, cls);
}

// "Ts...[N]" (C++26), `dots` at the "..." after the name of a pack: the pack's N-th type in `cur`, in place of the pack.
// The token after the "]", or `dots` where the name before them is no pack.
static u32 read_pack_index(Reader* r, u32 dots, Named* cur) {
    Sema* s = r->s;
    const Parser* p = s->p;
    const u32 param = p->tok_ref.data[dots - 1];
    if (param == 0 || p->decls.data[param].kind != DeclKind::TemplateTypeParam || !(p->decls.data[param].flags & kDeclPack)) return dots;
    const u32 close = skip_group(s, dots + 1, r->end);
    const u32* node = p->bounds.find(dots + 1);
    TArg pack = {};
    Value index = {};
    Why why = Why::None;
    if (node == nullptr || !eval_number_node(s, *node, r->env, &index, &why) || !find_binding(s, r->env.inst, param, &pack) || pack.kind != ArgKind::Pack) {
        *cur = named_none(s, why == Why::None ? Why::Dependent : why, dots);
        return close;
    }
    // (An index past the end, or a negative one: a substitution that fails.)
    const TArg* one = index.bits < pack_count(pack) ? &s->targs.data[pack_first(pack) + static_cast<u32>(index.bits)] : nullptr;
    *cur = one != nullptr && one->kind == ArgKind::Type ? named_type(s, one->type, dots - 1) : named_none(s, Why::Substitution, dots);
    return close;
}

Named read_name(Reader* r, bool* single_param) {
    Sema* s = r->s;
    u32 first = r->pos;
    u32 t = r->pos;
    *single_param = false;
    if (t < r->end && tok_is(s, t, Tok::ColonColon)) ++t;
    Named super = {};
    if (t < r->end && kw_at(s, t) == Kw::super) {
        // __super::name: a member of the class's own bases.
        ++t;
        if (t < r->end && tok_is(s, t, Tok::ColonColon)) ++t;
        if (t < r->end && is_name_token(tok_at(s, t))) {
            const u32 name_tok = t;
            Entity found[kMostSuperBases] = {};
            u32 count = 0;
            Why why = Why::None;
            const Found any = lookup_super(s, r->env, tok_at(s, t).ident, found, kMostSuperBases, &count, &why);
            // (Of several bases, the first: a type two of them name is an error, unless it is one type.)
            if (any == Found::Yes) super = resolve_decl(s, found[0].decl, found[0].inst, name_tok, t + 1 < r->end && tok_is(s, t + 1, Tok::Less));
            if (super.late) super = Named{};
        }
        while (super.kind == NamedKind::None && t < r->end) {
            if (!is_name_at(s, t)) break;
            ++t;
            if (t < r->end && tok_is(s, t, Tok::Less)) {
                u32 after = skip_template_args(s, t);
                if (after == 0 || after > r->end) break;
                t = after;
            }
            if (t + 1 < r->end && tok_is(s, t, Tok::ColonColon)) {
                ++t;
                continue;
            }
            break;
        }
        if (super.kind == NamedKind::None) {
            r->pos = t;
            return named_none(s, Why::Dependent, first);
        }
    }
    Named cur = {};
    bool have = false;
    u32 components = 0;
    if (t < r->end && kw_at(s, t) == Kw::decltype_ && t + 1 < r->end && tok_is(s, t + 1, Tok::LParen)) {
        // "decltype(x)::Iterator": the members of the class x's type is, its references and
        // qualifiers dropped.
        u32 after = skip_group(s, t + 1, r->end);
        if (after == 0 || after + 1 >= r->end || !tok_is(s, after, Tok::ColonColon)) {
            r->pos = t;
            return named_none(s, Why::Syntax, first);
        }
        bool invalid = false;
        QualType operand = decltype_type(s, t, r->env, &invalid);
        Type c = operand != 0 && !is_unresolved(s, operand) ? canonical_type(s, operand) : Type{};
        QualType bare = operand != 0 ? canonical(s, operand) & ~kQualMask : 0;
        if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) {
            bare = canonical(s, c.a) & ~kQualMask;
            c = canonical_type(s, c.a);
        }
        if (c.kind != TypeKind::Record && c.kind != TypeKind::Enum) {
            r->pos = after;
            const bool memberless = operand != 0 && !is_unresolved(s, operand);  // "void::value"
            return named_none(s, invalid || memberless ? Why::Substitution : Why::Decltype, first);
        }
        // (Or of the enumeration: "decltype(f())::Value".)
        cur = named_type(s, c.kind == TypeKind::Record ? type_record(s, c.a, c.d) : bare, first);
        have = true;
        t = after + 1;
    }
    while (t < r->end) {
        if (kw_at(s, t) == Kw::template_) ++t;
        if (t >= r->end || !is_name_at(s, t)) {
            r->pos = t;
            return named_none(s, Why::Syntax, first);
        }
        u32 name_tok = t++;
        u32 ident = tok_at(s, name_tok).ident;
        u32 less = 0;
        if (t < r->end && tok_is(s, t, Tok::Less)) {
            u32 after = skip_template_args(s, t);
            if (after != 0 && after <= r->end) {
                less = t;
                t = after;
            }
        }
        ++components;
        bool failed = false;
        if (super.kind != NamedKind::None && components == 1) {
            cur = super;
        } else if (!have) {
            u32 decl = s->p->tok_ref.data[name_tok];
            if (decl != 0) cur = resolve_decl(s, decl, r->env.inst, name_tok, less != 0);
            if (u32 partial = decl != 0 && is_name_token(tok_at(s, name_tok)) ? partial_instance_for(s, r->env, decl) : 0; partial != 0) {
                u32 found = 0;
                u32 found_inst = 0;
                Why why = Why::None;
                if (lookup_in_class(s, s->insts.data[partial].pattern, partial, ident, &found, &found_inst, &why, 0) == Found::Yes) {
                    Named own = resolve_decl(s, found, found_inst, name_tok, less != 0);
                    if (!own.late) cur = own;
                }
            }
            if (decl != 0 && !cur.late && is_name_token(tok_at(s, name_tok)) && in_other_specialization(s, decl, r->env.of)) {
                u32 found = 0;
                u32 found_inst = 0;
                Why why = Why::None;
                if (lookup_inherited(s, r->env, ident, &found, &found_inst, &why) == Found::Yes && found != decl) {
                    Named own = resolve_decl(s, found, found_inst, name_tok, less != 0);
                    if (!own.late) cur = own;
                }
            }
            if (decl == 0 || cur.late) {
                // Nothing the parser could see declares it, or a base that is a template's
                // specialization does: look in the bases as they are in this instance.
                u32 found = 0;
                u32 found_inst = 0;
                Why why = Why::None;
                switch (lookup_inherited(s, r->env, ident, &found, &found_inst, &why)) {
                    case Found::Yes:
                        cur = resolve_decl(s, found, found_inst, name_tok, less != 0);
                        if (cur.late) cur = named_none(s, Why::Template, first);
                        break;
                    case Found::Unknown: cur = named_none(s, why, first); break;
                    default: cur = named_none(s, decl == 0 ? Why::UnknownName : (r->env.inst != 0 ? Why::Template : Why::Dependent), first); break;
                }
            }
            if (cur.kind != NamedKind::Type && less == 0 && decl != 0) {
                // "TFilterCollection::Add" in a class outside every template whose base is a
                // specialization of it: the name injected into the base, which is that
                // specialization.
                const Decl& named = s->p->decls.data[decl];
                u32 tmpl = 0;
                if (named.kind == DeclKind::Class && (named.flags & kDeclHidden) && named.target != 0 && (s->p->decls.data[named.target].flags & kDeclTemplated)) {
                    tmpl = template_of_class(s, named.target);
                }
                // (Or alone, "void add(State& s)". What may be an argument for a template
                // template parameter, "Of<State>", stays the template.)
                if (named.kind == DeclKind::ClassTemplate && t < s->p->toks.count) {
                    const Tok after = tok_at(s, t).kind;
                    if (after == Tok::ColonColon || after == Tok::Amp || after == Tok::AmpAmp || after == Tok::Star || after == Tok::Identifier || after == Tok::RParen) tmpl = template_key(s, decl);
                }
                QualType base = tmpl != 0 ? inherited_specialization(s, r->env, tmpl) : 0;
                if (base != 0) cur = named_type(s, base, name_tok);
            }
            if (components == 1 && cur.kind == NamedKind::Type && decl != 0 && s->p->decls.data[decl].kind == DeclKind::TemplateTypeParam) {
                *single_param = true;
            }
        } else if (cur.kind == NamedKind::Namespace) {
            *single_param = false;
            cur = resolve_decl(s, s->p->tok_ref.data[name_tok], r->env.inst, name_tok, less != 0);
            if (cur.late) cur = named_none(s, Why::Template, first);
        } else if (cur.kind == NamedKind::Type) {
            *single_param = false;
            if (is_unresolved(s, cur.type)) {
                cur = named_none(s, unresolved_why(s, cur.type), first);
            } else {
                const Type& ct = canonical_type(s, cur.type);
                if (ct.kind == TypeKind::Record) {
                    u32 cls = ct.a;
                    u32 cls_inst = ct.d;
                    Named member = {};
                    bool resolved = false;
                    u32 parsed = s->p->tok_ref.data[name_tok];
                    if (cls_inst == 0 && parsed != 0 && !in_other_specialization(s, parsed, cls)) {
                        member = resolve_decl(s, parsed, 0, name_tok, less != 0);
                        resolved = !member.late;
                        // ("C::TA" of a base's name injected into a template, "Ort::Session::Base"
                        // of detail::Base<OrtSession>: what it is is the base's instance, which
                        // the lookup in C finds.)
                        const Decl& pd = s->p->decls.data[parsed];
                        if (member.kind == NamedKind::None && pd.kind == DeclKind::Class && (pd.flags & kDeclHidden) && pd.target != 0) resolved = false;
                    }
                    if (!resolved) {
                        u32 found = 0;
                        u32 found_inst = 0;
                        Why why = Why::None;
                        if (cls_inst != 0) names_member_of(s, cls, cls_inst);
                        switch (lookup_in_class(s, cls, cls_inst, ident, &found, &found_inst, &why, 0)) {
                            case Found::Yes:
                                member = resolve_decl(s, found, found_inst, name_tok, less != 0);
                                if (member.late) member = named_none(s, Why::Template, first);
                                // ("typename T::x" of an x that is a data member, a function or a template.)
                                else if ((kw_at(s, first - 1) == Kw::typename_ || (tok_is(s, t, Tok::ColonColon) && r->env.inst != 0)) &&
                                         typename_names_none(s, member, found, found_inst, t, less != 0))
                                    member = named_none(s, Why::Substitution, first);
                                // (A type that is not accessible where it is named: no such member for the name written, as in
                                // "typename Traits::comparison_category" tried by a template that is not the class's own.)
                                else if (member_type_hidden(s, r->env.of, found, Entity{cls, cls_inst})) member = named_none(s, Why::Substitution, first);
                                // ("typename T::X" of a class X itself names its constructor, [class.qual]/2: no type for a function template
                                // tried with it. Elsewhere clang takes it for the class, with a warning; "class T::X" names the class.)
                                else if (s->deducing != 0 && less == 0 && !tok_is(s, t, Tok::ColonColon) && !follows_class_key(s, first) && names_own_constructor(s, found, cls, r->env.of)) member = named_none(s, Why::Substitution, first);
                                // (Nor one that two bases declare, each another type.)
                                else if (member.kind == NamedKind::Type && s->incomplete_count == 0 && member_in_unrelated_bases(s, cls, cls_inst, ident)) member = named_none(s, Why::Substitution, first);
                                break;
                            case Found::Unknown: member = named_none(s, why, first); break;
                            default: member = named_none(s, Why::Substitution, first); break;
                        }
                    }
                    cur = member;
                } else if (ct.kind == TypeKind::Enum) {
                    // An enumerator, not a type; or nothing, if no declaration of the enum
                    // has one of that name ("E::type", of an enum only declared too).
                    const Parser* p = s->p;
                    bool has = false;
                    const u32* latest = p->names.find((u64{p->decls.data[ct.a].scope} << 32) | p->decls.data[ct.a].name);
                    for (u32 x = latest != nullptr ? *latest : ct.a, steps = 0; x != 0 && !has && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                        if (p->decls.data[x].kind != DeclKind::Enum || tag_key(s, x) != tag_key(s, ct.a)) continue;
                        for (u32 child = p->decls.data[x].first_child; child != 0; child = p->decls.data[child].next) {
                            if (p->decls.data[child].kind == DeclKind::Enumerator && p->decls.data[child].name == ident) has = true;
                        }
                    }
                    cur = named_none(s, has ? Why::Syntax : Why::Substitution, first);
                } else {
                    cur = named_none(s, Why::Substitution, first);  // "int::type"
                }
            }
        } else {
            failed = true;
        }
        if (failed) {
            if (cur.kind != NamedKind::None) cur = named_none(s, cur.kind == NamedKind::Template ? Why::Template : Why::Syntax, first);
        } else if (less != 0) {
            if (cur.kind == NamedKind::Template) {
                Temp temp = temp_begin(&s->scratch);
                Array<TArg> args = {};
                args.init(&s->scratch, 8);
                Why why = Why::None;
                if (read_template_args(s, less, r->env, &args, &why)) {
                    QualType type = apply_template(s, cur.decl, cur.inst, args.data, args.count, name_tok);
                    if (cur.ttp != 0 && is_unresolved(s, type)) {
                        // (Fewer arguments than the template template parameter declares: its defaults
                        // are given, "IntervalMap<int>" of "template<class T, class Traits = int> class IntervalMap".)
                        Array<TArg> filled = {};
                        filled.init(&s->scratch, 8);
                        if (ttp_default_args(s, cur.ttp, r->env.inst, args.data, args.count, &filled)) {
                            QualType again = apply_template(s, cur.decl, cur.inst, filled.data, filled.count, name_tok);
                            if (!is_unresolved(s, again)) type = again;
                        }
                    }
                    // (Arguments all known that the template cannot take: too many or too few, a type for a value,
                    // or constraints they do not satisfy. Said where a declaration that is no template writes it.)
                    if (is_unresolved(s, type) && unresolved_why(s, type) == Why::Substitution && cur.ttp == 0 && cur.inst == 0 && template_args_known(s, args.data, args.count) &&
                        parameters_tell(s, cur.decl)) {
                        s->bad_template_ids.put(name_tok, 1);
                    } else if (!is_unresolved(s, type) && cur.ttp == 0 && cur.inst == 0 && s->p->decls.data[cur.decl].kind == DeclKind::ClassTemplate && template_args_known(s, args.data, args.count) &&
                               template_value_refused(s, cur.decl, cur.inst, args.data, args.count)) {
                        s->bad_template_ids.put(name_tok, 1);
                    }
                    // ("X<Id<int&>*>": an argument that is no type, made through an alias or written so.)
                    for (u32 i = 0; i < args.count; ++i) {
                        if (args.data[i].kind == ArgKind::Type && cannot_be_formed(s, args.data[i].type)) s->bad_template_ids.put(name_tok, 2);
                    }
                    cur = named_type(s, type, first);
                } else {
                    cur = named_none(s, why, first);
                }
                temp_end(temp);
            } else if (cur.kind != NamedKind::None) {
                cur = named_none(s, Why::Syntax, first);
            }
        }
        have = true;
        if (t + 1 < r->end && t > first && tok_is(s, t, Tok::Ellipsis) && tok_is(s, t + 1, Tok::LSquare)) {
            t = read_pack_index(r, t, &cur);
            *single_param = false;
        }
        if (t + 1 < r->end && tok_is(s, t, Tok::ColonColon) && (is_name_at(s, t + 1) || kw_at(s, t + 1) == Kw::template_)) {
            // If what is before "::" is not known, the rest of the name is only stepped over.
            ++t;
            continue;
        }
        break;
    }
    r->pos = t;
    return cur;
}

// A name where a type stands. `written_first`, if not 0, is where the type's own tokens start:
// a "typename" before the name.
QualType read_name_type(Reader* r, u32 written_first = 0) {
    Sema* s = r->s;
    u32 first = written_first != 0 ? written_first : r->pos;
    bool single_param = false;
    Named n = read_name(r, &single_param);
    switch (n.kind) {
        case NamedKind::Type:
            // A template parameter stands for its argument, and prints as it; any other name
            // prints as it is written.
            if (single_param) return n.type;
            return type_written(s, n.type, first, r->pos, r->env.inst);
        case NamedKind::None: return n.type != 0 ? n.type : type_unresolved(s, Why::Syntax, first);
        case NamedKind::Template: return type_unresolved(s, Why::Template, first);
        default: return type_unresolved(s, Why::Syntax, first);
    }
}

bool is_calling_convention(Kw k) {
    return k == Kw::cdecl_ || k == Kw::stdcall_ || k == Kw::fastcall_ || k == Kw::thiscall_ || k == Kw::vectorcall_ || k == Kw::regcall_ || k == Kw::pascal_;
}

// A class or enum specifier at `t`, ending at `after`: whether it has a body.
bool specifier_has_body(const Sema* s, u32 t, u32 after) {
    for (u32 i = t + 1; i < after;) {
        const PpToken& tok = tok_at(s, i);
        if (tok.kind == Tok::LBrace) return true;
        if (tok.kind == Tok::Less) {
            u32 skip = skip_template_args(s, i);
            if (skip != 0 && skip <= after) {
                i = skip;
                continue;
            }
        }
        if (tok.kind == Tok::LParen || tok.kind == Tok::LSquare) {
            i = skip_group(s, i, after);
            continue;
        }
        ++i;
    }
    return false;
}

// decl-specifiers: the type they name with its qualifiers, or 0 if they name none (a
// constructor). Stops at the first token that cannot continue them, and at a name once a type
// has been seen: that name is the declarator's.
// What one of clang's type-transform builtins ("__remove_cvref(T)", "__add_pointer(T)") makes of
// the operand type; 0 where the operand is not one it applies to.
static QualType apply_type_transform(Sema* s, Str name, QualType operand) {
    auto is = [&](const char* spelling) { return str_eq(name, str_from_cstr(spelling)); };
    QualType whole = canonical(s, operand);
    const Type ct = canonical_type(s, operand);
    const bool is_ref = ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef;
    QualType referred = is_ref ? canonical(s, ct.a) : whole;
    const Type rt = canonical_type(s, referred);
    if (is("__remove_const")) return without_quals(s, whole, kQualConst);
    if (is("__remove_volatile")) return without_quals(s, whole, kQualVolatile);
    if (is("__remove_cv")) return without_quals(s, whole, kQualConst | kQualVolatile);
    if (is("__remove_reference") || is("__remove_reference_t")) return referred;
    if (is("__remove_cvref")) return without_quals(s, referred, kQualConst | kQualVolatile);
    if (is("__remove_pointer")) return ct.kind == TypeKind::Pointer ? canonical(s, ct.a) : whole;
    if (is("__remove_extent")) return ct.kind == TypeKind::Array ? canonical(s, ct.a) : whole;
    if (is("__remove_all_extents")) {
        QualType x = whole;
        for (u32 steps = 0; steps < 16 && type_of(s, x).kind == TypeKind::Array; ++steps) x = canonical(s, type_of(s, x).a);
        return x;
    }
    if (is("__add_lvalue_reference") || is("__add_rvalue_reference")) {
        const bool rvalue = is("__add_rvalue_reference");
        if (is_ref) return ct.kind == TypeKind::LValueRef || !rvalue ? type_reference(s, canonical(s, ct.a), false) : whole;
        if (rt.kind == TypeKind::Builtin && rt.builtin == Builtin::Void) return whole;
        if (rt.kind == TypeKind::Function && (rt.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue))) return whole;
        return type_reference(s, whole, rvalue);
    }
    if (is("__add_pointer")) {
        if (rt.kind == TypeKind::Function && (rt.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue))) return referred;
        return type_pointer(s, referred);
    }
    if (is("__decay")) {
        if (rt.kind == TypeKind::Array) return type_pointer(s, canonical(s, rt.a));
        if (rt.kind == TypeKind::Function) {
            // (One no pointer can point to, "int(int) const", is itself.)
            return rt.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue) ? referred : type_pointer(s, referred);
        }
        return referred & ~(kQualConst | kQualVolatile);
    }
    if (is("__make_signed") || is("__make_unsigned")) {
        const bool to_unsigned = is("__make_unsigned");
        if (rt.kind != TypeKind::Builtin) return 0;
        Builtin result = Builtin::None;
        switch (rt.builtin) {
            case Builtin::Char: case Builtin::SChar: case Builtin::UChar: result = to_unsigned ? Builtin::UChar : Builtin::SChar; break;
            case Builtin::Short: case Builtin::UShort: result = to_unsigned ? Builtin::UShort : Builtin::Short; break;
            case Builtin::Int: case Builtin::UInt: result = to_unsigned ? Builtin::UInt : Builtin::Int; break;
            // (The character types: the integer of the same size, wchar_t's 16 bits as on Windows.)
            case Builtin::Char8: result = to_unsigned ? Builtin::UChar : Builtin::SChar; break;
            case Builtin::WChar: case Builtin::Char16: result = to_unsigned ? Builtin::UShort : Builtin::Short; break;
            case Builtin::Char32: result = to_unsigned ? Builtin::UInt : Builtin::Int; break;
            case Builtin::Long: case Builtin::ULong: result = to_unsigned ? Builtin::ULong : Builtin::Long; break;
            case Builtin::LongLong: case Builtin::ULongLong: result = to_unsigned ? Builtin::ULongLong : Builtin::LongLong; break;
            case Builtin::Int128: case Builtin::UInt128: result = to_unsigned ? Builtin::UInt128 : Builtin::Int128; break;
            default: return 0;
        }
        return type_builtin(s, result) | (qt_quals(referred) & (kQualConst | kQualVolatile));
    }
    return 0;
}

// Whether the identifier at token `t` is the name of a type, as the parser found it: a variable, a parameter
// or a name not declared is not.
static bool names_a_type(const Sema* s, u32 t) {
    u32 ref = t < s->p->tok_ref.count ? s->p->tok_ref.data[t] : 0;
    if (ref == 0) return false;
    switch (s->p->decls.data[ref].kind) {
        case DeclKind::Var: case DeclKind::Param: case DeclKind::Field: case DeclKind::Property: case DeclKind::Function: case DeclKind::Enumerator: return false;
        default: return true;
    }
}

QualType read_specifiers(Reader* r) {
    Sema* s = r->s;
    u32 quals = 0;
    u32 longs = 0;
    u32 shorts = 0;
    bool is_signed = false;
    bool is_unsigned = false;
    bool saw_int = false;
    u32 bit_int_width = 0;  // _BitInt(N): N, once read; 0 if the type is not one
    u32 bit_int_tok = 0;    // its keyword
    bool saw_bit_int = false;
    bool complex = false;  // "_Complex double"
    Builtin base = Builtin::None;
    QualType named = 0;
    while (r->pos < r->end) {
        u32 t = r->pos;
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::LSquare && t + 1 < r->end && tok_is(s, t + 1, Tok::LSquare)) {
            r->pos = skip_attribute(s, t, r->end);
            continue;
        }
        if (tok.kind == Tok::Identifier && tok.reserved != 0) {
            Kw k = kw_of(tok);
            switch (k) {
                case Kw::const_: quals |= kQualConst; break;
                case Kw::volatile_: quals |= kQualVolatile; break;
                case Kw::restrict_: quals |= kQualRestrict; break;
                case Kw::unaligned: case Kw::ptr32: case Kw::ptr64: case Kw::sptr: case Kw::uptr: case Kw::w64: case Kw::cdecl_:
                case Kw::stdcall_: case Kw::fastcall_: case Kw::thiscall_: case Kw::vectorcall_: case Kw::regcall_: case Kw::pascal_: case Kw::typedef_: case Kw::static_:
                case Kw::extern_: case Kw::inline_: case Kw::virtual_: case Kw::friend_: case Kw::constexpr_: case Kw::consteval_:
                case Kw::constinit_: case Kw::mutable_: case Kw::register_: case Kw::thread_local_: case Kw::thread:
                case Kw::forceinline: case Kw::noreturn_: case Kw::extension:
                    break;
                case Kw::typename_:
                    // "typename A<T>::B": the keyword is part of how the type is written.
                    if (named == 0 && base == Builtin::None && t + 1 < r->end && (tok_is(s, t + 1, Tok::ColonColon) || is_name_at(s, t + 1))) {
                        r->pos = t + 1;
                        named = read_name_type(r, t);
                        continue;
                    }
                    break;
                case Kw::explicit_:
                    if (t + 1 < r->end && tok_is(s, t + 1, Tok::LParen)) {
                        r->pos = skip_group(s, t + 1, r->end);
                        continue;
                    }
                    break;
                case Kw::declspec:
                case Kw::attribute:
                case Kw::alignas_: r->pos = skip_attribute(s, t, r->end); continue;
                case Kw::bitint: {
                    // C23's "_BitInt(N)": N is the constant the parser kept for the keyword.
                    const u32* width_node = s->p->decltypes.find(t);
                    if (width_node == nullptr || t + 1 >= r->end || !tok_is(s, t + 1, Tok::LParen)) {
                        r->pos = r->end;
                        return type_unresolved(s, Why::Syntax, t);
                    }
                    r->pos = skip_group(s, t + 1, r->end);
                    Value v = {};
                    Why why = Why::None;
                    if (!eval_number_node(s, *width_node, r->env, &v, &why)) return type_unresolved(s, why == Why::None ? Why::Constant : why, t);
                    saw_bit_int = true;
                    bit_int_tok = t;
                    bit_int_width = v.bits > 0xFFFFFFFFull ? 0xFFFFFFFFu : static_cast<u32>(v.bits);
                    continue;
                }
                case Kw::void_: base = Builtin::Void; break;
                case Kw::bool_: base = Builtin::Bool; break;
                case Kw::char_: base = Builtin::Char; break;
                case Kw::char8_t_: base = Builtin::Char8; break;
                case Kw::char16_t_: base = Builtin::Char16; break;
                case Kw::char32_t_: base = Builtin::Char32; break;
                case Kw::wchar_t_: base = Builtin::WChar; break;
                case Kw::float_: base = Builtin::Float; break;
                case Kw::double_: base = Builtin::Double; break;
                case Kw::int_: saw_int = true; break;
                case Kw::short_: ++shorts; break;
                case Kw::long_: ++longs; break;
                case Kw::signed_: is_signed = true; break;
                case Kw::unsigned_: is_unsigned = true; break;
                case Kw::int8: base = Builtin::Char; break;
                case Kw::int16: base = Builtin::Short; break;
                case Kw::int32: base = Builtin::Int; break;
                case Kw::int64: base = Builtin::LongLong; break;
                case Kw::int128: base = Builtin::Int128; break;
                case Kw::int128_t: base = Builtin::Int128; break;
                case Kw::uint128_t: base = Builtin::Int128; is_unsigned = true; break;
                case Kw::float16: base = Builtin::Float16; break;
                case Kw::float128: base = Builtin::Float128; break;
                case Kw::bf16: base = Builtin::BFloat16; break;
                case Kw::class_:
                case Kw::struct_:
                case Kw::union_:
                case Kw::interface_:
                case Kw::enum_: {
                    if (named != 0 || base != Builtin::None) {
                        r->pos = r->end;
                        return type_unresolved(s, Why::Syntax, t);
                    }
                    const u32* after = s->p->closers.find(t);
                    if (after == nullptr || *after <= t) {
                        r->pos = r->end;
                        return type_unresolved(s, Why::Syntax, t);
                    }
                    u32 spec_end = *after;
                    r->pos = spec_end;
                    Named found = {};
                    if (specifier_has_body(s, t, spec_end)) {
                        // A definition: the class or enum the parser declared for it.
                        found = resolve_decl(s, s->p->tok_ref.data[t], r->env.inst, t, false);
                    } else {
                        // "struct N::X<int>": the name is read like any other.
                        u32 at = t + 1;
                        if (k == Kw::enum_ && at < spec_end && (kw_at(s, at) == Kw::class_ || kw_at(s, at) == Kw::struct_)) ++at;
                        while (at < spec_end) {
                            Kw a = kw_at(s, at);
                            if (a == Kw::declspec || a == Kw::attribute || a == Kw::alignas_ ||
                                (tok_is(s, at, Tok::LSquare) && at + 1 < spec_end && tok_is(s, at + 1, Tok::LSquare))) {
                                at = skip_attribute(s, at, spec_end);
                            } else {
                                break;
                            }
                        }
                        Reader sub = {s, at, spec_end, 0, r->env, false};
                        bool single = false;
                        // (In C the tag may be of another block than the typedef of its name: the parser found it.)
                        const u32 tag_found = s->p->lang_c ? s->p->tok_ref.data[t] : 0;
                        const DeclKind tag_kind = s->p->decls.data[tag_found].kind;
                        const bool c_tag = tag_kind == DeclKind::Class || tag_kind == DeclKind::Enum;
                        found = c_tag ? resolve_decl(s, tag_found, r->env.inst, t, false) : read_name(&sub, &single);
                        if (!c_tag && found.kind == NamedKind::Type && at + 1 == spec_end && found.type != 0 && type_of(s, found.type).kind == TypeKind::Typedef) {
                            // "struct S" beside "typedef struct S S;": the tag, not the typedef's name for it, which may have attributes of its own.
                            const Decl& tdef = s->p->decls.data[type_of(s, found.type).a];
                            const u32* head = s->p->names.find((u64{tdef.scope} << 32) | tdef.name);
                            for (u32 x = head != nullptr ? *head : 0, steps = 0; x != 0 && steps < 64; x = s->p->decls.data[x].prev_named, ++steps) {
                                const Decl& xd = s->p->decls.data[x];
                                if (xd.scope != tdef.scope || (xd.kind != DeclKind::Class && xd.kind != DeclKind::Enum) || (xd.flags & kDeclHidden)) continue;
                                Named tag = resolve_decl(s, x, r->env.inst, t, false);
                                if (tag.kind == NamedKind::Type) found = tag;
                                break;
                            }
                        }
                        if (found.kind != NamedKind::Type) {
                            // "struct X" where nothing reads as a name: what the parser found.
                            Named parsed = resolve_decl(s, s->p->tok_ref.data[t], r->env.inst, t, false);
                            if (parsed.kind == NamedKind::Type || found.kind != NamedKind::None) found = parsed;
                        }
                    }
                    if (found.kind == NamedKind::Type) {
                        // "struct X" is printed as written, a definition by its name.
                        named = type_written(s, found.type, t, spec_end, r->env.inst);
                    } else if (found.kind == NamedKind::None && found.type != 0) {
                        named = found.type;
                    } else {
                        named = type_unresolved(s, found.kind == NamedKind::Template ? Why::Template : Why::UnknownName, t);
                    }
                    continue;
                }
                case Kw::decltype_: {
                    // (After "int" and the like it is the class of a pointer to member, "int decltype(x)::*".)
                    if (named != 0 || base != Builtin::None || saw_int || longs || shorts || is_signed || is_unsigned) goto done;
                    u32 after = skip_group(s, t + 1, r->end);
                    bool null = after == t + 4 && kw_at(s, t + 2) == Kw::nullptr_;
                    r->pos = after;
                    if (r->pos < r->end && tok_is(s, r->pos, Tok::ColonColon)) {
                        // "decltype(x)::Iterator": a member of x's class.
                        Reader sub = *r;
                        sub.pos = t;
                        bool single = false;
                        Named member = read_name(&sub, &single);
                        r->pos = sub.pos;
                        named = member.kind == NamedKind::Type || member.kind == NamedKind::None ? member.type : 0;
                        if (named == 0) named = type_unresolved(s, Why::Decltype, t);
                        continue;
                    }
                    if (null) {
                        named = type_written(s, type_builtin(s, Builtin::NullPtr), t, after, r->env.inst);
                    } else {
                        bool invalid = false;
                        QualType operand = r->pos == after ? decltype_type(s, t, r->env, &invalid) : 0;
                        named = operand != 0 && !invalid ? operand : type_unresolved(s, invalid ? Why::Substitution : Why::Decltype, t);
                    }
                    continue;
                }
                case Kw::auto_: {
                    if (named != 0 || base != Builtin::None) goto done;
                    if (s->p->lang_c && t + 1 < r->end) {
                        // ("auto int x;" of C before C23: a storage class, as the parser read it.)
                        Kw after = kw_at(s, t + 1);
                        if (after == Kw::void_ || after == Kw::bool_ || after == Kw::char_ || after == Kw::short_ || after == Kw::int_ || after == Kw::long_ || after == Kw::signed_ ||
                            after == Kw::unsigned_ || after == Kw::float_ || after == Kw::double_ || after == Kw::struct_ || after == Kw::union_ || after == Kw::enum_) {
                            r->pos = t + 1;
                            continue;
                        }
                    }
                    // A parameter of an abbreviated function template, "void f(auto x)": the
                    // template parameter the parser invented for it.
                    u32 invented = s->p->tok_ref.data[t];
                    if (invented != 0 && s->p->decls.data[invented].kind == DeclKind::TemplateTypeParam) {
                        TArg arg = {};
                        if (find_binding(s, r->env.inst, invented, &arg)) {
                            named = arg.kind == ArgKind::Type ? arg.type : type_unresolved(s, Why::Dependent, t);
                        } else {
                            named = type_param(s, invented);
                        }
                        break;
                    }
                    named = type_unresolved(s, Why::Auto, t);
                    break;
                }
                case Kw::type_transform: {
                    if (named != 0 || base != Builtin::None) goto done;
                    if (!(t + 1 < r->end && tok_is(s, t + 1, Tok::LParen))) {
                        r->pos = t + 1;
                        named = type_unresolved(s, Why::Syntax, t);
                        continue;
                    }
                    u32 close = skip_group(s, t + 1, r->end);
                    r->pos = close;
                    QualType operand = read_type_id(s, t + 2, close - 1, r->env);
                    if (operand == 0) {
                        named = type_unresolved(s, Why::Syntax, t);
                    } else if (is_unresolved(s, operand)) {
                        named = type_unresolved(s, unresolved_why(s, operand), t);
                    } else {
                        QualType made = apply_type_transform(s, ident_text(s, tok_at(s, t).ident), operand);
                        named = made != 0 ? made : type_unresolved(s, Why::Substitution, t);
                    }
                    continue;
                }
                case Kw::underlying_type: {
                    if (named != 0 || base != Builtin::None) goto done;
                    if (!(t + 1 < r->end && tok_is(s, t + 1, Tok::LParen))) {
                        r->pos = t + 1;
                        named = type_unresolved(s, Why::Syntax, t);
                        continue;
                    }
                    u32 close = skip_group(s, t + 1, r->end);
                    r->pos = close;
                    QualType operand = read_type_id(s, t + 2, close - 1, r->env);
                    if (operand == 0) {
                        named = type_unresolved(s, Why::Syntax, t);
                    } else if (is_unresolved(s, operand)) {
                        named = type_unresolved(s, unresolved_why(s, operand), t);
                    } else {
                        const Type& ct = canonical_type(s, operand);
                        if (ct.kind == TypeKind::Enum) {
                            u32 def = enum_definition_in(s, ct.a, ct.d);
                            QualType under = decl_type(s, def != 0 ? def : ct.a, ct.d);
                            // Printed as it is written, with the operand's type in it.
                            named = under != 0 ? type_written(s, canonical(s, under), t, close, r->env.inst) : type_unresolved(s, Why::Incomplete, t);
                        } else {
                            if (r->env.inst == 0) sema_report(s, t, DiagSeverity::Error, DiagCode::UnderlyingTypeOfNoEnum);
                            named = type_unresolved(s, Why::Substitution, t);
                        }
                    }
                    continue;
                }
                case Kw::complex_:
                    // "_Complex double", "float _Complex", "__complex__ int": made of two of the
                    // type the other specifiers name.
                    complex = true;
                    r->pos = t + 1;
                    continue;
                case Kw::typeof_:
                case Kw::atomic_:
                    if (k == Kw::atomic_ && !(t + 1 < r->end && tok_is(s, t + 1, Tok::LParen))) {
                        // "_Atomic T": T, atomic.
                        quals |= kQualAtomic;
                        r->pos = t + 1;
                        continue;
                    }
                    if (named != 0 || base != Builtin::None) goto done;
                    r->pos = t + 1 < r->end && tok_is(s, t + 1, Tok::LParen) ? skip_group(s, t + 1, r->end) : t + 1;
                    if (k == Kw::typeof_) {
                        // "typeof x", "typeof(f)(1)": the operand ends where the parser says.
                        const u32* operand_end = s->p->decltypes.find(t) != nullptr ? s->p->closers.find(t) : nullptr;
                        if (operand_end != nullptr && *operand_end > t + 1 && *operand_end <= r->end) {
                            bool invalid = false;
                            QualType operand = decltype_type(s, t, r->env, &invalid);
                            if (operand != 0 && !invalid && !is_unresolved(s, operand)) {
                                const Type& ct = type_of(s, operand);
                                if (ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef) operand = ct.a;
                            }
                            if (operand != 0 && !invalid && !is_unresolved(s, operand) && str_eq(ident_text(s, tok_at(s, t).ident), str_lit("typeof_unqual"))) operand = without_quals(s, canonical(s, operand), kQualMask | kQualAtomic);
                            r->pos = *operand_end;
                            named = operand != 0 && !invalid ? operand : type_unresolved(s, invalid ? Why::Substitution : Why::Decltype, t);
                            continue;
                        }
                    }
                    if (k != Kw::complex_ && r->pos > t + 3) {
                        // "_Atomic(T)" is T, laid out the same here; "typeof(T)" is T, and
                        // "typeof(x)" the type of x without a reference (the parser kept x as
                        // decltype's operand).
                        bool invalid = false;
                        QualType operand = 0;
                        if (k == Kw::typeof_ && s->p->decltypes.find(t) != nullptr) {
                            operand = decltype_type(s, t, r->env, &invalid);
                            if (operand != 0 && !invalid && !is_unresolved(s, operand)) {
                                const Type& ct = type_of(s, operand);
                                if (ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef) operand = ct.a;
                            }
                        } else {
                            operand = read_type_id(s, t + 2, r->pos - 1, r->env);
                        }
                        // ("typeof_unqual": without its "const", "volatile" and "_Atomic".)
                        if (k == Kw::typeof_ && operand != 0 && !invalid && !is_unresolved(s, operand) && str_eq(ident_text(s, tok_at(s, t).ident), str_lit("typeof_unqual")))
                            operand = without_quals(s, canonical(s, operand), kQualMask | kQualAtomic);
                        named = operand != 0 && !invalid ? operand : type_unresolved(s, invalid ? Why::Substitution : Why::Decltype, t);
                        // ("_Atomic(T)": T, atomic.)
                        if (k == Kw::atomic_) quals |= kQualAtomic;
                        continue;
                    }
                    named = type_unresolved(s, Why::Decltype, t);
                    continue;
                case Kw::super:
                    if (named != 0 || base != Builtin::None || saw_int || longs || shorts || is_signed || is_unsigned) goto done;
                    named = read_name_type(r);
                    continue;
                default: goto done;
            }
            ++r->pos;
            continue;
        }
        if (tok.kind == Tok::Identifier || tok.kind == Tok::ColonColon) {
            // A name is the type only if there is none yet; otherwise it is the declarator's.
            // (In C "_Complex z" is of double: z is the declarator's.)
            if (named != 0 || base != Builtin::None || saw_int || longs || shorts || is_signed || is_unsigned || (complex && s->p->lang_c)) break;
            if (s->p->lang_c && tok.kind == Tok::Identifier && !names_a_type(s, t)) break;  // (C89's implicit int: "register m", "const n".)
            {
                // A type-constraint, "std::same_as<int> auto x": the concept's name (and its
                // arguments) before the placeholder, which is the type.
                u32 at = t;
                u32 last = 0;
                while (at < r->end && (tok_is(s, at, Tok::ColonColon) || (tok_at(s, at).kind == Tok::Identifier && tok_at(s, at).reserved == 0))) {
                    if (tok_at(s, at).kind == Tok::Identifier) last = at;
                    ++at;
                }
                if (at < r->end && last != 0 && tok_is(s, at, Tok::Less)) at = skip_template_args(s, at);
                if (at != 0 && at < r->end && named_concept(s->p, last != 0 ? s->p->tok_ref.data[last] : 0) != 0 &&
                    (kw_at(s, at) == Kw::auto_ || kw_at(s, at) == Kw::decltype_)) {
                    r->pos = at;
                    continue;
                }
            }
            named = read_name_type(r);
            continue;
        }
        break;
    }
done:
    QualType result = 0;
    if (saw_bit_int) {
        // (A signed one has a bit for the sign and one more at least.)
        if (s->p->lang_c && bit_int_width < (is_unsigned ? 1u : 2u)) sema_report(s, bit_int_tok, DiagSeverity::Error, DiagCode::BitIntWidth);
        result = type_bit_int(s, bit_int_width, !is_unsigned);
    } else if (named != 0) {
        result = named;
    } else {
        Builtin b = base;
        switch (base) {
            case Builtin::Char: b = is_unsigned ? Builtin::UChar : is_signed ? Builtin::SChar : Builtin::Char; break;
            case Builtin::Double: b = longs != 0 ? Builtin::LongDouble : Builtin::Double; break;
            case Builtin::Short: b = is_unsigned ? Builtin::UShort : Builtin::Short; break;
            case Builtin::Int: b = is_unsigned ? Builtin::UInt : Builtin::Int; break;
            case Builtin::LongLong: b = is_unsigned ? Builtin::ULongLong : Builtin::LongLong; break;
            case Builtin::Int128: b = is_unsigned ? Builtin::UInt128 : Builtin::Int128; break;
            case Builtin::None:
                if (shorts != 0) {
                    b = is_unsigned ? Builtin::UShort : Builtin::Short;
                } else if (longs >= 2) {
                    b = is_unsigned ? Builtin::ULongLong : Builtin::LongLong;
                } else if (longs == 1) {
                    b = is_unsigned ? Builtin::ULong : Builtin::Long;
                } else if (saw_int || is_signed || is_unsigned) {
                    b = is_unsigned ? Builtin::UInt : Builtin::Int;
                }
                break;
            default: break;
        }
        // ("_Complex" alone is of double, as GCC has it.)
        if (b == Builtin::None && complex) b = Builtin::Double;
        // (C89's implicit int: "static x;", "const y = 1;", "f() { ... }".)
        if (b == Builtin::None && s->p->lang_c) b = Builtin::Int;
        if (b == Builtin::None) return 0;
        result = type_builtin(s, b);
    }
    if (complex) result = type_complex(s, result);
    return add_quals(s, result, quals);
}

bool member_pointer_at(Reader* r, u32* cls_end, u32* after);

// Skips a declarator-id: a possibly qualified name, an operator name, a destructor name.
void skip_declarator_id(Reader* r) {
    Sema* s = r->s;
    if (r->pos < r->end && tok_is(s, r->pos, Tok::ColonColon)) ++r->pos;
    while (r->pos < r->end) {
        u32 t = r->pos;
        if (kw_at(s, t) == Kw::template_) {
            ++r->pos;
            continue;
        }
        if (tok_is(s, t, Tok::Tilde)) {
            r->pos = t + 2;
            if (r->pos < r->end && tok_is(s, r->pos, Tok::Less)) {
                u32 after = skip_template_args(s, r->pos);
                if (after != 0) r->pos = after;
            }
            return;
        }
        if (kw_at(s, t) == Kw::operator_) {
            u32 n = t + 1;
            const PpToken& op = tok_at(s, n);
            Kw k = kw_of(op);
            if (op.kind == Tok::LParen || op.kind == Tok::LSquare) {
                r->pos = n + 2;
            } else if (k == Kw::new_ || k == Kw::delete_) {
                r->pos = n + 1;
                if (r->pos + 1 < r->end && tok_is(s, r->pos, Tok::LSquare) && tok_is(s, r->pos + 1, Tok::RSquare)) r->pos += 2;
            } else if (k == Kw::co_await_) {
                r->pos = n + 1;
            } else if (op.kind == Tok::StringLiteral) {
                r->pos = n + 1;
                // (Its suffix may be spelled as a keyword: operator""if.)
                if (r->pos < r->end && tok_at(s, r->pos).kind == Tok::Identifier) ++r->pos;
            } else if (op.kind != Tok::Identifier && op.kind != Tok::ColonColon) {
                r->pos = n + 1;
            } else {
                // A conversion function: operator T*&. (Or "operator ::UINT()", which Unreal's
                // "#define UINT ::UINT" writes.)
                Reader sub = {s, n, r->end, 0, r->env, false};
                read_specifiers(&sub);
                while (sub.pos < sub.end) {
                    const PpToken& x = tok_at(s, sub.pos);
                    Kw xk = kw_of(x);
                    u32 cls_end = 0;
                    if (x.kind == Tok::Star || x.kind == Tok::Amp || x.kind == Tok::AmpAmp || xk == Kw::const_ || xk == Kw::volatile_ ||
                        xk == Kw::restrict_ || xk == Kw::unaligned || xk == Kw::ptr32 || xk == Kw::ptr64 || xk == Kw::sptr || xk == Kw::uptr) {
                        ++sub.pos;
                    } else if ((x.kind == Tok::Identifier || x.kind == Tok::ColonColon) && member_pointer_at(&sub, &cls_end, &sub.pos)) {
                        continue;  // ("operator int A::*()")
                    } else {
                        break;
                    }
                }
                r->pos = sub.pos;
            }
            if (r->pos < r->end && tok_is(s, r->pos, Tok::Less)) {
                u32 after = skip_template_args(s, r->pos);
                if (after != 0) r->pos = after;
            }
            return;
        }
        if (!is_name_token(tok_at(s, t))) return;
        r->pos = t + 1;
        if (r->pos < r->end && tok_is(s, r->pos, Tok::Less)) {
            u32 after = skip_template_args(s, r->pos);
            if (after != 0 && after <= r->end) r->pos = after;
        }
        if (r->pos + 1 < r->end && tok_is(s, r->pos, Tok::ColonColon) && !tok_is(s, r->pos + 1, Tok::Star)) {
            ++r->pos;
            continue;
        }
        return;
    }
}

// At a name: if it is "X::*" (a pointer to member), the position after the class's name and
// the position after "*".
bool member_pointer_at(Reader* r, u32* cls_end, u32* after) {
    Sema* s = r->s;
    u32 t = r->pos;
    if (tok_is(s, t, Tok::ColonColon)) ++t;
    while (t < r->end) {
        if (kw_at(s, t) == Kw::template_ && t + 1 < r->end) ++t;
        if (!is_name_token(tok_at(s, t))) return false;
        ++t;
        if (t < r->end && tok_is(s, t, Tok::Less)) {
            u32 a = skip_template_args(s, t);
            if (a == 0) return false;
            t = a;
        }
        if (t + 1 < r->end && tok_is(s, t, Tok::ColonColon)) {
            if (tok_is(s, t + 1, Tok::Star)) {
                *cls_end = t;
                *after = t + 2;
                return true;
            }
            ++t;
            continue;
        }
        return false;
    }
    return false;
}

// Whether a function-type suffix could follow `close`: the parentheses are then a parameter list
// ("T (U) const", "T (U) -> R"), where a lone name in them is a type.
static bool is_unresolved_name_ahead(Sema* s, u32 close, u32 end) {
    if (close >= end) return false;
    Kw k = kw_at(s, close);
    return k == Kw::const_ || k == Kw::volatile_ || k == Kw::noexcept_ || tok_is(s, close, Tok::Arrow) || tok_is(s, close, Tok::Amp) || tok_is(s, close, Tok::AmpAmp);
}

bool is_grouping(Reader* r) {
    Sema* s = r->s;
    u32 n = r->pos + 1;
    if (n >= r->end) return false;
    const PpToken& t = tok_at(s, n);
    if (t.kind == Tok::Star || t.kind == Tok::Amp || t.kind == Tok::AmpAmp || t.kind == Tok::Caret) return true;
    Kw k = kw_of(t);
    if (is_calling_convention(k) || k == Kw::declspec || k == Kw::attribute) return true;
    if (k == Kw::decltype_ && n + 1 < r->end && tok_is(s, n + 1, Tok::LParen)) {
        // ("int (decltype(x)::*)()")
        u32 after = skip_group(s, n + 1, r->end);
        if (after != 0 && after + 1 < r->end && tok_is(s, after, Tok::ColonColon) && tok_is(s, after + 1, Tok::Star)) return true;
    }
    if (t.kind == Tok::LSquare && n + 1 < r->end && tok_is(s, n + 1, Tok::LSquare)) return true;
    u32 close = skip_group(s, r->pos, r->end);
    if (r->name_tok > r->pos && r->name_tok < close) return true;
    // (Or one that names a variable, "int f(int (a))" in a function with a variable "a": no type.)
    u32 found = t.kind == Tok::Identifier && n < s->p->tok_ref.count ? s->p->tok_ref.data[n] : 0;
    bool variable = found != 0 && (s->p->decls.data[found].kind == DeclKind::Var || s->p->decls.data[found].kind == DeclKind::Param);
    if (t.kind == Tok::Identifier && t.reserved == 0 && close == n + 2 && close <= r->end && (s->p->tok_ref.data[n] == 0 || variable) && !is_unresolved_name_ahead(s, close, r->end)) {
        // "void f(auto (x))": a name that no declaration is found for, where a parameter's type
        // would be one: it is the declaration's own name, in parentheses.
        return true;
    }
    if (t.kind == Tok::Identifier && close == n + 2 && close < r->end && tok_is(s, close, Tok::LSquare)) {
        // "V(Transform)[3]": the name a declaration declares, in parentheses of its own, then
        // an array's bound (no function type is followed by one).
        return true;
    }
    if (t.kind == Tok::Identifier || t.kind == Tok::ColonColon) {
        Reader probe = *r;
        probe.pos = n;
        u32 cls = 0;
        u32 after = 0;
        return member_pointer_at(&probe, &cls, &after);
    }
    return false;
}

// (`width`: where __ptr32 may be, the flags of the pointer it makes, see type_pointer.)
u32 read_pointer_quals(Reader* r, u16* width = nullptr) {
    Sema* s = r->s;
    u32 quals = 0;
    while (r->pos < r->end) {
        Kw k = kw_at(s, r->pos);
        if (k == Kw::const_) {
            quals |= kQualConst;
        } else if (k == Kw::volatile_) {
            quals |= kQualVolatile;
        } else if (k == Kw::restrict_) {
            quals |= kQualRestrict;
        } else if (k == Kw::atomic_ && !tok_is(s, r->pos + 1, Tok::LParen)) {
            quals |= kQualAtomic;  // ("int* _Atomic p")
        } else if (k == Kw::ptr32) {
            if (width != nullptr) *width |= kTypePointer32;
        } else if (k == Kw::uptr) {
            if (width != nullptr) *width |= kTypePointerUnsigned;
        } else if (k == Kw::ptr64 || k == Kw::unaligned || k == Kw::sptr || is_calling_convention(k)) {
        } else if (k == Kw::declspec || k == Kw::attribute ||
                   (tok_is(s, r->pos, Tok::LSquare) && r->pos + 1 < r->end && tok_is(s, r->pos + 1, Tok::LSquare))) {
            r->pos = skip_attribute(s, r->pos, r->end);
            continue;
        } else {
            break;
        }
        ++r->pos;
    }
    return quals;
}

}  // namespace

// A parameter's type as the function type has it: arrays and functions become pointers. Its
// top-level qualifiers stay, as clang prints them; the canonical function type drops them.
QualType adjust_parameter(Sema* s, QualType t) {
    const Type& c = canonical_type(s, t);
    if (c.kind == TypeKind::Array) {
        // (The element as written: the name shows what qualifies the parameters of a function it points to.)
        Type own = type_of(s, t);
        for (u32 steps = 0; steps < 32 && (own.kind == TypeKind::Typedef || own.kind == TypeKind::Written); ++steps)
            own = type_of(s, own.kind == TypeKind::Typedef ? own.b : own.a);
        QualType element = own.kind == TypeKind::Array ? own.a : c.a;
        // (Const, which a mangled name shows: "void f(int a[4])" is "?f@@YAXQEAH@Z".)
        return type_pointer(s, element) | kQualConst;
    }
    if (c.kind == TypeKind::Function) return type_pointer(s, t & ~kQualMask);
    return t;
}

namespace {

static bool is_plain_void(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type) || qt_quals(canonical(s, type)) != 0) return false;
    const Type c = canonical_type(s, type);
    return c.kind == TypeKind::Builtin && c.builtin == Builtin::Void;
}

// Whether a "..." stands between `tok` and `end` that is in no brackets or template arguments of those tokens.
static bool ellipsis_outside_brackets(Sema* s, u32 tok, u32 end) {
    for (; tok < end; ++tok) {
        const Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Ellipsis) return true;
        if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
            tok = skip_group(s, tok, end) - 1;
        } else if (kind == Tok::Less) {
            const u32 after = skip_template_args(s, tok);
            if (after != 0 && after <= end) tok = after - 1;
        }
    }
    return false;
}

// Whether the tokens [start, stop) of a parameter are the name of a type, "V", "N::V" or "Id<void>", and declare no name.
static bool names_type_alone(const Sema* s, u32 start, u32 stop) {
    bool named = false;
    for (u32 t = start; t < stop; ++t) {
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::ColonColon) {
            named = false;
        } else if (tok.kind == Tok::Less) {
            const u32 after = skip_template_args(s, t);
            if (after == 0 || after > stop) return false;
            t = after - 1;
        } else if (tok.kind == Tok::Identifier && !named) {
            named = kw_of(tok) == Kw::none;
        } else {
            return false;
        }
    }
    return named;
}

// One parameter written in [start, stop): its type. *expands is set if "..." follows the
// type: a pack expansion ("Ts... args"), or a C variadic function written without a comma.
QualType read_parameter(Reader* r, u32 start, u32 stop, bool* expands) {
    Sema* s = r->s;
    Reader sub = {s, start, stop, 0, r->env, false};
    QualType spec = read_specifiers(&sub);
    if (spec == 0) return type_unresolved(s, Why::Syntax, start);
    bool named = false;
    QualType type = read_declarator(&sub, spec, &named);
    type = apply_mode_attribute(s, start, stop, type);
    // (GNU's "float __attribute__((vector_size(16))) v": a vector of the number type.)
    // (Of a type not known, "T __attribute__((vector_size(2 * sizeof(T)))) v": not the type itself.)
    {
        u32 size = 0;
        bool elements = false;
        bool plain = !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Builtin && canonical_type(s, type).builtin != Builtin::Void;
        u32 count_param = 0;
        const bool written = read_vector_attribute(s, start, stop, r->env, &size, &elements, &count_param);
        if (written && count_param != 0) {
            type = type_dependent_vector(s, type, count_param, !elements);
        } else if (written && !plain) {
            return type_unresolved(s, Why::Syntax, start);
        } else if (written) {
            u32 bytes = size;
            if (elements) {
                u64 element = 0;
                u32 element_align = 0;
                Why why = Why::None;
                bytes = sema_size_align(s, type, &element, &element_align, &why) ? static_cast<u32>(element * size) : 0;
            }
            type = bytes != 0 ? type_vector(s, type, bytes) : type_unresolved(s, Why::Syntax, start);
        }
    }
    if (sub.pos < stop && tok_is(s, sub.pos, Tok::Ellipsis) && sub.pos + 1 == stop) {
        // "int..." is a C variadic function written without a comma; "Ts..." a pack.
        *expands = true;
        return type;
    }
    if (sub.ellipsis) {
        *expands = true;
        return type;
    }
    if (sub.pos != stop) return type_unresolved(s, Why::Syntax, sub.pos);
    return type;
}

// The parameters between "(" at `open` and ")" at `close`.
QualType read_function(Reader* r, u32 open, u32 close, QualType ret, u16 flags) {
    Sema* s = r->s;
    if (const u32* knr = s->p->lang_c ? s->p->knr_lists.find(open) : nullptr) {
        // "f(a, b) int a; char* b; {...}": the parameters' types are their declarations' (K&R).
        // The function has no prototype: a call may pass other arguments. (Within the translation
        // unit callers see these types; a caller elsewhere passes the promoted arguments.)
        const Parser* p = s->p;
        Temp temp = temp_begin(&s->scratch);
        u32 count = 0;
        for (u32 c = p->decls.data[*knr].first_child; c != 0; c = p->decls.data[c].next) count += p->decls.data[c].kind == DeclKind::Param;
        QualType* params = push_array<QualType>(&s->scratch, count + 1);
        count = 0;
        for (u32 c = p->decls.data[*knr].first_child; c != 0; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind != DeclKind::Param) continue;
            // (Passed promoted, as a call with no prototype passes it: a char or short as an int,
            // a float as a double. The body converts it to the parameter's own type.)
            QualType type = adjust_parameter(s, decl_type(s, c, r->env.inst));
            const Type t = canonical_type(s, type);
            if (t.kind == TypeKind::Builtin) {
                switch (t.builtin) {
                    case Builtin::Bool: case Builtin::Char: case Builtin::SChar: case Builtin::UChar:
                    case Builtin::Short: case Builtin::UShort: type = type_builtin(s, Builtin::Int); break;
                    case Builtin::Float: type = type_builtin(s, Builtin::Double); break;
                    default: break;
                }
            }
            params[count++] = type;
        }
        QualType result = type_function(s, ret, params, count, flags | kTypeNoProto);
        temp_end(temp);
        return result;
    }
    Temp temp = temp_begin(&s->scratch);
    const u32 cap = 256;
    QualType* params = push_array<QualType>(&s->scratch, cap);
    u32 count = 0;
    u32 first = open + 1;
    if (close == first) {
        // "()": in C, no prototype (C17 6.7.6.3): a call may pass any arguments, promoted.
        // In C23 it means "(void)".
        if (s->p->lang_c && !s->p->c23) flags |= kTypeNoProto;
    } else if (close == first + 1 && kw_at(s, first) == Kw::void_) {
        // "(void)"
    } else {
        u32 start = first;
        u32 depth = 0;
        for (u32 t = first; t <= close; ++t) {
            const PpToken& tok = tok_at(s, t);
            bool at_end = t == close;
            if (!at_end) {
                if (tok.kind == Tok::LParen || tok.kind == Tok::LSquare || tok.kind == Tok::LBrace) {
                    ++depth;
                    continue;
                }
                if (tok.kind == Tok::RParen || tok.kind == Tok::RSquare || tok.kind == Tok::RBrace) {
                    --depth;
                    continue;
                }
                if (tok.kind == Tok::Less) {
                    u32 after = skip_template_args(s, t);
                    if (after != 0 && after <= close) t = after - 1;
                    continue;
                }
                if (!(tok.kind == Tok::Comma && depth == 0)) continue;
            }
            // One parameter: [start, t). (An explicit object parameter, "this S& self": from its type.)
            if (t > start && kw_at(s, start) == Kw::this_) ++start;
            if (t == start + 1 && tok_is(s, start, Tok::Ellipsis)) {
                flags |= kTypeVariadic;
            } else if (t > start) {
                u32 stop = t;
                u32 d2 = 0;
                for (u32 i = start; i < t; ++i) {
                    const PpToken& x = tok_at(s, i);
                    if (x.kind == Tok::LParen || x.kind == Tok::LSquare || x.kind == Tok::LBrace) ++d2;
                    if (x.kind == Tok::RParen || x.kind == Tok::RSquare || x.kind == Tok::RBrace) --d2;
                    if (x.kind == Tok::Less && d2 == 0) {
                        u32 after = skip_template_args(s, i);
                        if (after != 0 && after <= t) i = after - 1;
                        continue;
                    }
                    if (x.kind == Tok::Equal && d2 == 0) {
                        stop = i;
                        break;
                    }
                }
                // ("A......": the pack's expansion, and then "..." with no comma before it.)
                if (stop == t && t > start + 2 && tok_is(s, t - 1, Tok::Ellipsis) && ellipsis_outside_brackets(s, start, t - 1)) {
                    --stop;
                    flags |= kTypeVariadic;
                }
                bool expands = false;
                QualType type = read_parameter(r, start, stop, &expands);
                // (One alone with no name whose type is void by another name, "f(V)" of "typedef void V;": no parameters, [dcl.fct]/4.
                // Not where that depends on a template: there a parameter of type void is an error.)
                if (!expands && count == 0 && start == first && stop == close && is_plain_void(s, type) && names_type_alone(s, start, stop)) {
                    Reader written = *r;
                    written.env.inst = 0;
                    const QualType outside = r->env.inst == 0 ? type : read_parameter(&written, start, stop, &expands);
                    if (is_plain_void(s, outside)) break;
                }
                if (!expands) {
                    if (count < cap) params[count++] = adjust_parameter(s, type);
                } else {
                    u32 packs[8] = {};
                    u32 found = 0;
                    u32 elements = 0;
                    if (find_packs(s, start, stop, r->env, packs, 8, &found, &elements)) {
                        // A pack with arguments: one parameter for each.
                        for (u32 i = 0; i < elements; ++i) {
                            pack_begin(s, packs, found, r->env, i);
                            bool again = false;
                            QualType one = read_parameter(r, start, stop, &again);
                            pack_end(s, found);
                            if (count < cap) params[count++] = adjust_parameter(s, one);
                        }
                    } else if (found == 0 && !is_unresolved(s, type)) {
                        // No pack: "int..." is the C form.
                        if (count < cap) params[count++] = adjust_parameter(s, type);
                        flags |= kTypeVariadic;
                    } else {
                        // (A pack given another's expansion, "Fn<T, X...>" of "using Fn = R (*)(A...)": the parameters for the arguments
                        // before it, and the expansion of what it stands for.)
                        u32 leading = 0;
                        const bool forwarded = packs_forwarded(s, packs, found, r->env, &leading);
                        for (u32 i = 0; i < leading; ++i) {
                            pack_begin(s, packs, found, r->env, i);
                            bool again = false;
                            const QualType one = read_parameter(r, start, stop, &again);
                            pack_end(s, found);
                            if (count < cap) params[count++] = adjust_parameter(s, one);
                        }
                        if (forwarded) {
                            forwarded_begin(s, packs, found, r->env);
                            bool again = false;
                            type = read_parameter(r, start, stop, &again);
                            pack_end(s, found);
                        }
                        if (count < cap) params[count++] = type_pack_expansion(s, adjust_parameter(s, type));
                    }
                }
            }
            start = t + 1;
        }
    }
    // ("void (*)(T)" given void for T: no parameter is of type void, the same. What is written "(void)" has no parameter here.)
    bool takes_void = false;
    for (u32 i = 0; i < count && r->env.inst != 0; ++i)
        takes_void = takes_void || is_plain_void(s, without_quals(s, canonical(s, params[i]), kQualMask));
    QualType result = type_function(s, ret, params, count, flags);
    temp_end(temp);
    if (takes_void) return type_unresolved(s, Why::Substitution, open);
    // ("T (*)(U)" given an array or a function for T: no function returns one, [temp.deduct.general]/11.)
    if (r->env.inst != 0 && ret != 0 && !is_unresolved(s, ret)) {
        const TypeKind kind = canonical_type(s, ret).kind;
        if (kind == TypeKind::Array || kind == TypeKind::Function) return type_unresolved(s, Why::Substitution, open);
    }
    return result;
}

struct Suffix {
    u32 open;       // "[" or "("
    u32 close;      // the token after the matching closer
    u16 flags;      // a function's qualifiers
    QualType trailing;
    u32 noexcept_tok;  // "noexcept" written with a condition, whose value says if the type is
};

// Whether the parentheses that open at `open` begin a declarator of a pointer or a reference: "(*", "(__vectorcall S::*", "(&".
static bool opens_pointer(const Sema* s, u32 open) {
    u32 t = open + 1;
    while (kw_of(tok_at(s, t)) == Kw::vectorcall_ || kw_of(tok_at(s, t)) == Kw::cdecl_) ++t;
    while (tok_at(s, t).kind == Tok::Identifier && tok_at(s, t + 1).kind == Tok::ColonColon) t += 2;
    const Tok kind = tok_at(s, t).kind;
    return kind == Tok::Star || kind == Tok::Amp || kind == Tok::AmpAmp;
}

// Whether "__vectorcall" is written for the function whose parameters open at `open`: before it
// back to where the declaration starts, "float __vectorcall f(", or in the parentheses of the
// declarator before it, "(__vectorcall *p)(". Not one written in a type the declaration names,
// "__typeof__(int (__vectorcall *)())* f(" or "S<int (__vectorcall *)()> f(". Of a declaration of several, the one written
// before the first declarator is every one's, "float __vectorcall a(float), b(float);", and one written straight after a
// comma, "int c(), __vectorcall d();", is nothing's, as clang has it.
static bool written_vectorcall(const Sema* s, u32 open) {
    u32 depth = 0;
    u32 angles = 0;
    bool declarator = false;  // in the parentheses just before `open`
    bool found = false;
    // A comma was passed: `found` is what was told before it, and `first` says whether one stands before the first declarator.
    bool listed = false;
    bool first = false;
    for (u32 t = open, steps = 0; t > 1 && steps < 64; ++steps) {
        const PpToken& tok = tok_at(s, --t);
        // ("operator>(" and "operator<(" are names.)
        const bool named = kw_of(tok_at(s, t - 1)) == Kw::operator_;
        if (depth == 0 && !named && (tok.kind == Tok::Greater || tok.kind == Tok::GreaterGreater)) {
            angles += tok.kind == Tok::Greater ? 1 : 2;
        } else if (depth == 0 && !named && tok.kind == Tok::Less) {
            // (A template's argument starts here: what is before it is another type's.)
            if (angles == 0) return found;
            --angles;
        } else if (tok.kind == Tok::RParen) {
            if (depth == 0) declarator = t + 1 == open;
            ++depth;
        } else if (tok.kind == Tok::LParen) {
            // ("(__vectorcall *d(int))(char)" and "(*__vectorcall d(int))(char)": it is of the pointer d returns, not of d.)
            // (A comma that was passed before this was between parameters, not between declarators.)
            if (depth == 0) return found && (listed || !opens_pointer(s, t));
            --depth;
        } else if (depth == 0 && angles == 0 && tok.kind == Tok::Comma && !named) {
            listed = true;
            first = false;
        } else if (depth == 0 && (tok.kind == Tok::Semi || tok.kind == Tok::LBrace || tok.kind == Tok::RBrace || (tok.kind == Tok::Arrow && !named))) {
            return found || first;
        } else if (kw_of(tok) == Kw::vectorcall_ && angles == 0) {
            const PpToken& after = tok_at(s, t + 1);
            if (depth == 0 && tok_is(s, t - 1, Tok::Comma) && after.kind == Tok::Identifier && after.reserved == 0) continue;
            if (depth != 0 && declarator) return true;
            if (depth == 0) (listed ? first : found) = true;
        }
    }
    return found || first;
}

// Whether what is read is of a template's instance, where a type that cannot be fails the substitution. (Not in a pattern a pack is
// expanded in, "Args*...", whose pack may be empty.)
static bool substituting(const Reader* r) { return (r->env.inst != 0 || r->s->pack_subs.count != 0) && !tok_is(r->s, r->pos, Tok::Ellipsis); }

// Whether there is no member of type `type`, nor an array's element: a reference or void, and as an element a function.
static bool no_element(const Sema* s, QualType type, bool element) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type& t = canonical_type(s, type);
    return t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef || (t.kind == TypeKind::Builtin && t.builtin == Builtin::Void) || (element && t.kind == TypeKind::Function);
}

// Whether the bound in the brackets at `open` is the first of a new-expression's type, "new T[n]", which may be 0.
static bool bound_of_new(Sema* s, u32 open) {
    u32 inside = 0;
    for (u32 at = open; at-- > s->requirement;) {
        const Tok k = tok_at(s, at).kind;
        if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) {
            if (k == Tok::RSquare && at + 1 == open) return false;
            ++inside;
        } else if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) {
            if (inside == 0) return false;
            --inside;
        } else if (inside == 0 && (k == Tok::Comma || kw_at(s, at) == Kw::new_)) {
            return k != Tok::Comma;
        }
    }
    return false;
}

// Whether the bound in the brackets at `open` stands where a type that cannot be formed is an answer and no error: in the requirement being
// judged, or, naming a parameter of its template, in the declaration of the function template that is weighed for a call, outside its body.
static bool in_immediate_context(Sema* s, u32 open, u32 close, Env env) {
    const Parser* p = s->p;
    if (s->requirement != 0 && open > s->requirement) {
        u32 at = s->requirement;
        while (at < open && !tok_is(s, at, Tok::Semi)) ++at;
        if (at == open) return !bound_of_new(s, open);
    }
    if (s->deducing == 0 || env.inst == 0 || env.of == 0) return false;
    const Decl& d = p->decls.data[env.of];
    const u32 tmpl = d.kind == DeclKind::FunctionTemplate ? env.of : d.parent;
    if (tmpl == 0 || p->decls.data[tmpl].kind != DeclKind::FunctionTemplate) return false;
    if (d.kind == DeclKind::Function && d.init != 0 && open >= p->nodes.data[d.init].tok) return false;
    u32 params[32];  // plain-data-ok: template_params fills `count`
    const u32 count = template_params(s, tmpl, params, 32);
    for (u32 at = open; at < close; ++at) {
        if (!tok_is(s, at, Tok::Identifier)) continue;
        for (u32 i = 0; i < count && i < 32; ++i) {
            if (p->decls.data[params[i]].name == tok_at(s, at).ident) return true;
        }
    }
    return false;
}

QualType read_declarator(Reader* r, QualType base, bool* has_name) {
    Sema* s = r->s;
    // Pointer operators, applied in order.
    while (r->pos < r->end) {
        u32 t = r->pos;
        const PpToken& tok = tok_at(s, t);
        Kw k = kw_of(tok);
        if (tok.kind == Tok::Star) {
            ++r->pos;
            // (A pointer to a function with a qualifier, "void() const", or to a reference, "T*" of a T that is one: no type, in a
            // substitution a failure. The latter not in a pattern a pack is expanded in, as below; outside a substitution it is kept, for
            // the check of declarations to report.)
            const Type& pointee = canonical_type(s, base);
            const bool to_ref = substituting(r) && (pointee.kind == TypeKind::LValueRef || pointee.kind == TypeKind::RValueRef);
            if (!is_unresolved(s, base) && (to_ref || (pointee.kind == TypeKind::Function && (pointee.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue))))) {
                base = type_unresolved(s, Why::Substitution, t);
                read_pointer_quals(r);
                continue;
            }
            u16 width = 0;
            const u32 quals = read_pointer_quals(r, &width);
            base = add_quals(s, type_pointer(s, base, width & kTypePointer32 ? width : u16{0}), quals);
            continue;
        }
        if (tok.kind == Tok::Amp || tok.kind == Tok::AmpAmp) {
            ++r->pos;
            // (A reference to void, "T&" of a T that is void: no type; in a substitution a failure. Not of a pattern a pack is expanded
            // in, "Args&&...", whose pack may be empty, nor of a parameter written with a name, "_Callable&& _Obj" of a
            // function template's own parameter, which deduction decides.)
            const Type& referee = canonical_type(s, base);
            const bool abominable = referee.kind == TypeKind::Function && (referee.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue));
            if (!is_unresolved(s, base) && ((referee.kind == TypeKind::Builtin && referee.builtin == Builtin::Void) || abominable) && !tok_is(s, r->pos, Tok::Ellipsis)) base = type_unresolved(s, Why::Substitution, t);
            else base = type_reference(s, base, tok.kind == Tok::AmpAmp);
            read_pointer_quals(r);
            continue;
        }
        if (tok.kind == Tok::Caret) {
            ++r->pos;
            base = type_unresolved(s, Why::Syntax, t);
            continue;
        }
        if (k == Kw::ptr32 || k == Kw::ptr64 || k == Kw::unaligned || is_calling_convention(k) || k == Kw::const_ || k == Kw::volatile_) {
            if (k == Kw::const_) base = add_quals(s, base, kQualConst);
            if (k == Kw::volatile_) base = add_quals(s, base, kQualVolatile);
            ++r->pos;
            continue;
        }
        if (k == Kw::declspec || k == Kw::attribute || (tok.kind == Tok::LSquare && t + 1 < r->end && tok_is(s, t + 1, Tok::LSquare))) {
            r->pos = skip_attribute(s, t, r->end);
            continue;
        }
        if (k == Kw::decltype_ && t + 1 < r->end && tok_is(s, t + 1, Tok::LParen)) {
            // A pointer to a member of the class decltype(x) is, "int decltype(s)::*p": its references and qualifiers dropped.
            u32 close = skip_group(s, t + 1, r->end);
            if (close != 0 && close + 1 < r->end && tok_is(s, close, Tok::ColonColon) && tok_is(s, close + 1, Tok::Star)) {
                bool invalid = false;
                QualType operand = decltype_type(s, t, r->env, &invalid);
                QualType cls = 0;
                if (operand != 0 && !invalid && !is_unresolved(s, operand)) {
                    QualType bare = canonical(s, operand) & ~kQualMask;
                    Type c = canonical_type(s, bare);
                    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) {
                        bare = canonical(s, c.a) & ~kQualMask;
                        c = canonical_type(s, c.a);
                    }
                    if (c.kind == TypeKind::Record) cls = bare;
                }
                r->pos = close + 2;
                base = cls != 0 ? type_member_pointer(s, base, cls) : type_unresolved(s, invalid ? Why::Substitution : Why::Decltype, t);
                base = add_quals(s, base, read_pointer_quals(r));
                continue;
            }
        }
        if (is_name_token(tok) || tok.kind == Tok::ColonColon) {
            u32 cls_end = 0;
            u32 after = 0;
            if (member_pointer_at(r, &cls_end, &after)) {
                Reader name = {s, r->pos, cls_end, 0, r->env, false};
                QualType cls = read_name_type(&name);
                r->pos = after;
                // (To a member of what is no class, or a reference or void as the member: in a substitution a failure.)
                const TypeKind of = cls != 0 && !is_unresolved(s, cls) ? canonical_type(s, cls).kind : TypeKind::Record;
                if (substituting(r) && ((of != TypeKind::Record && of != TypeKind::Closure) || no_element(s, base, false))) {
                    base = type_unresolved(s, Why::Substitution, t);
                    read_pointer_quals(r);
                    continue;
                }
                base = type_member_pointer(s, base, cls);
                base = add_quals(s, base, read_pointer_quals(r));
                continue;
            }
        }
        break;
    }
    // The name, or a declarator in parentheses.
    u32 inner_first = 0;
    u32 inner_end = 0;
    if (r->pos < r->end && tok_is(s, r->pos, Tok::Ellipsis)) {
        ++r->pos;
        r->ellipsis = true;
    }
    if (r->pos < r->end && tok_is(s, r->pos, Tok::LParen) && is_grouping(r)) {
        u32 close = skip_group(s, r->pos, r->end);
        inner_first = r->pos + 1;
        inner_end = close - 1;
        r->pos = close;
    } else if (r->pos < r->end) {
        const PpToken& tok = tok_at(s, r->pos);
        Kw k = kw_of(tok);
        if (is_name_token(tok) || tok.kind == Tok::ColonColon || tok.kind == Tok::Tilde || k == Kw::operator_) {
            skip_declarator_id(r);
            *has_name = true;
        }
    }
    // Array bounds and parameter lists, applied from the last.
    Suffix suffixes[16];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    while (r->pos < r->end && count < 16) {
        u32 t = r->pos;
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::LSquare && !(t + 1 < r->end && tok_is(s, t + 1, Tok::LSquare))) {
            u32 close = skip_group(s, t, r->end);
            suffixes[count++] = Suffix{t, close, 0, 0};
            r->pos = close;
            continue;
        }
        if (tok.kind == Tok::LParen) {
            u32 close = skip_group(s, t, r->end);
            Suffix one = {t, close, 0, 0};
            r->pos = close;
            while (r->pos < r->end) {
                u32 q = r->pos;
                const PpToken& x = tok_at(s, q);
                Kw k = kw_of(x);
                if (k == Kw::const_) {
                    one.flags |= kTypeConst;
                    ++r->pos;
                } else if (k == Kw::volatile_) {
                    one.flags |= kTypeVolatile;
                    ++r->pos;
                } else if (x.kind == Tok::Amp) {
                    one.flags |= kTypeRefLValue;
                    ++r->pos;
                } else if (x.kind == Tok::AmpAmp) {
                    one.flags |= kTypeRefRValue;
                    ++r->pos;
                } else if (k == Kw::noexcept_ || k == Kw::throw_) {
                    u32 spec = r->pos++;
                    bool condition = r->pos < r->end && tok_is(s, r->pos, Tok::LParen);
                    if (condition) r->pos = skip_group(s, r->pos, r->end);
                    if (k == Kw::throw_) {
                        if (condition && r->pos == spec + 3) one.flags |= kTypeNoexcept;  // ("throw()")
                    } else if (!condition) {
                        one.flags |= kTypeNoexcept;
                    } else {
                        one.noexcept_tok = spec;
                    }
                } else if (k == Kw::restrict_ || k == Kw::unaligned || k == Kw::declspec || k == Kw::attribute ||
                           (x.kind == Tok::LSquare && q + 1 < r->end && tok_is(s, q + 1, Tok::LSquare))) {
                    r->pos = (k == Kw::restrict_ || k == Kw::unaligned) ? q + 1 : skip_attribute(s, q, r->end);
                } else if (x.kind == Tok::Arrow) {
                    ++r->pos;
                    // (The parameters are substituted before the result, [temp.deduct]/7: where one fails the
                    // result is not looked at, "auto f(typename enable_if<(I>=0)>::type* = 0) -> typename
                    // count<I>::type" for I = -1 would otherwise instantiate count<-1>, count<-2>...)
                    QualType probe = read_function(r, one.open, one.close - 1, type_builtin(s, Builtin::Void), one.flags);
                    // (A function with a parameter that is unresolved is itself marked so: its kind is still its own.)
                    const Type pt = canonical_type(s, probe);
                    // (Not where a pack is written: "auto (Args...) -> R" is unresolved only until its pack has elements.)
                    bool has_pack = false;
                    for (u32 tk = one.open; tk < one.close && !has_pack; ++tk) has_pack = tok_is(s, tk, Tok::Ellipsis);
                    bool failed = !has_pack && pt.kind == TypeKind::Unresolved && (static_cast<Why>(pt.a) == Why::Substitution || static_cast<Why>(pt.a) == Why::Incomplete);
                    for (u32 pi = 0; !has_pack && pt.kind == TypeKind::Function && pi < pt.c && !failed; ++pi) {
                        QualType param = s->type_lists.data[pt.b + pi];
                        // (Under pointers, references and arrays: "typename enable_if<false>::type *".)
                        for (u32 peel = 0; peel < 8 && param != 0; ++peel) {
                            const Type inner = canonical_type(s, param);
                            if (inner.kind != TypeKind::Pointer && inner.kind != TypeKind::LValueRef && inner.kind != TypeKind::RValueRef && inner.kind != TypeKind::Array) break;
                            param = inner.a;
                        }
                        const Type last = param != 0 ? canonical_type(s, param) : Type{};
                        failed = last.kind == TypeKind::Unresolved && (static_cast<Why>(last.a) == Why::Substitution || static_cast<Why>(last.a) == Why::Incomplete);
                    }
                    if (failed) {
                        one.trailing = type_unresolved(s, Why::Substitution, q);
                        r->pos = r->end;
                    } else {
                        Reader sub = {s, r->pos, r->end, 0, r->env, false};
                        QualType spec = read_specifiers(&sub);
                        bool named = false;
                        one.trailing = spec != 0 ? read_declarator(&sub, spec, &named) : type_unresolved(s, Why::Syntax, q);
                        r->pos = sub.pos;
                    }
                } else {
                    break;
                }
            }
            suffixes[count++] = one;
            continue;
        }
        if (tok.kind == Tok::LSquare || kw_of(tok) == Kw::declspec || kw_of(tok) == Kw::attribute) {
            r->pos = skip_attribute(s, t, r->end);
            continue;
        }
        break;
    }
    for (u32 i = count; i-- > 0;) {
        const Suffix& one = suffixes[i];
        if (tok_is(s, one.open, Tok::LSquare)) {
            // (An array of functions, of references, of void or of an abstract class: in a substitution a failure, "const T(&)[3]" of a T that is a
            // function.)
            if (substituting(r) && (no_element(s, base, true) || (base != 0 && canonical_type(s, base).kind == TypeKind::Record &&
                                                                  class_is_abstract(s, canonical(s, base) & ~kQualMask)))) {
                base = type_unresolved(s, Why::Substitution, one.open);
                continue;
            }
            const u32* node = s->p->bounds.find(one.open);
            if (node == nullptr) {
                // ("[]", and C99's "[*]", "[const]" and "[restrict *]" of a parameter.)
                bool none = true;
                for (u32 t = one.open + 1; t + 1 < one.close && none; ++t) {
                    const Kw k = kw_at(s, t);
                    none = s->p->lang_c &&
                           (k == Kw::const_ || k == Kw::volatile_ || k == Kw::restrict_ || (tok_is(s, t, Tok::Star) && t + 2 == one.close));
                }
                if (none) {
                    base = type_array(s, base, 0, true);
                } else {
                    base = type_unresolved(s, Why::Constant, one.open);
                }
                continue;
            }
            // ("int x[1.5];", "char s["s"];": no whole number.)
            // ("int x[2+1.5];": nor is a sum, a difference, a product or a quotient of numbers of which one is none.)
            bool arithmetic = !s->p->lang_c && one.close > one.open + 2;
            bool fraction = false;
            for (u32 t = one.open + 1; t + 1 < one.close && arithmetic; ++t) {
                const bool number = tok_at(s, t).kind == Tok::Number;
                fraction = fraction || (number && not_a_whole_number_literal(s, t));
                arithmetic = number || tok_is(s, t, Tok::Plus) || tok_is(s, t, Tok::Minus) || tok_is(s, t, Tok::Star) || tok_is(s, t, Tok::Slash) || tok_is(s, t, Tok::LParen) || tok_is(s, t, Tok::RParen);
            }
            if ((arithmetic && fraction) || (!s->p->lang_c && one.close == one.open + 3 && not_a_whole_number_literal(s, one.open + 1))) {
                sema_report(s, one.open + 1, DiagSeverity::Error, DiagCode::ArraySizeNotInteger);
                base = type_unresolved(s, Why::Substitution, one.open);
                continue;
            }
            Value v = {};
            Why why = Why::None;
            // (A bound is a number, so the addresses of a block's own arrays may be met on the way, "int b[end(a) - a];".)
            ++s->local_addresses;
            const bool bounded = eval_number_node(s, *node, r->env, &v, &why);
            --s->local_addresses;
            if (!bounded) {
                // ("char (*)[sizeof(declval<int>().x)]": what cannot be formed fails the substitution, as it does anywhere else.)
                if (why != Why::Dependent && r->env.inst != 0 && !s->p->lang_c) {
                    bool invalid = false;
                    unevaluated_expr(s, *node, r->env, &invalid);
                    if (invalid) why = Why::Substitution;
                }
                if (why == Why::Dependent) {
                    // "T[N]" with N a parameter: what a partial specialization matches.
                    const Node& n = s->p->nodes.data[*node];
                    u32 param = 0;
                    if (n.kind == NodeKind::Name && n.ref != 0 && s->p->decls.data[n.ref].kind == DeclKind::TemplateValueParam) param = n.ref;
                    // (One an alias template's parameter stands for another's: "b<c>" of "template <long a> using b = const char[a];".)
                    TArg bound = {};
                    if (param != 0 && r->env.inst != 0 && find_binding(s, r->env.inst, param, &bound) && bound.kind == ArgKind::ValueParam) param = static_cast<u32>(bound.value);
                    base = type_dependent_array(s, base, param);
                } else if ((s->p->lang_c || r->local_object || names_a_local(s, *node, 0)) && why != Why::Substitution) {
                    // C: a bound that is not a constant makes a variable-length array. C++, as clang has it, too: a
                    // variable's, a typedef's, or a type's that reads one of the function's own, "sizeof(int[n])".
                    base = type_variable_array(s, base, *node);
                } else {
                    base = type_unresolved(s, why == Why::None ? Why::Constant : why, one.open);
                }
                continue;
            }
            // ("int a[E::e];" of a scoped enumeration, "constexpr float n = 3; int a[n];".)
            if (!s->p->lang_c && v.type != 0 && v.object == 0 && !is_unresolved(s, v.type)) {
                const Type of = canonical_type(s, v.type);
                if ((of.kind == TypeKind::Enum && expr_is_scoped_enum(s, of)) || (of.kind == TypeKind::Builtin && (of.builtin == Builtin::Float || of.builtin == Builtin::Double || of.builtin == Builtin::LongDouble))) {
                    if (r->env.inst == 0) sema_report(s, one.open + 1, DiagSeverity::Error, DiagCode::ArraySizeNotInteger);
                    base = type_unresolved(s, Why::Substitution, one.open);
                    continue;
                }
            }
            if (!v.is_unsigned && value_signed(v) < 0) {
                // A negative bound: no type, "int(&)[!!B * 2 - 1]" failing to substitute. Written
                // with numbers alone, "int a[-1];", it is an error whatever the context.
                if (!s->p->lang_c && number_expression(s, *node)) sema_report(s, one.open, DiagSeverity::Error, DiagCode::NegativeArraySize);
                base = type_unresolved(s, Why::Substitution, one.open);
                continue;
            }
            // (Nor is there one whose value overflows, "int[N * 1073741824 + 4]", which is no constant.)
            if (r->env.inst != 0 && s->p->nodes.data[*node].kind == NodeKind::Binary && !s->p->lang_c && never_constant_node(s, *node, r->env) == kNeverArithmetic) {
                base = type_unresolved(s, Why::Substitution, one.open);
                continue;
            }
            // (An unsigned bound past what an address space holds, "T[sizeof(T) - 5]": too large, as a negative one is.)
            if (v.is_unsigned && v.bits >= (u64{1} << 62) && !s->p->lang_c) {
                base = type_unresolved(s, Why::Substitution, one.open);
                continue;
            }
            // (None of no elements either where a template's arguments are tried: MSVC's extension is no answer there.)
            if (v.bits == 0 && !s->p->lang_c && !number_expression(s, *node) && in_immediate_context(s, one.open, one.close, r->env)) {
                base = type_unresolved(s, Why::Substitution, one.open);
                continue;
            }
            base = type_array(s, base, v.bits, false);
        } else {
            QualType ret = one.trailing != 0 ? one.trailing : base;
            u16 function_flags = one.flags;
            u32 noexcept_param = 0;
            if (one.noexcept_tok != 0 && !s->p->lang_c && tok_is(s, one.noexcept_tok + 1, Tok::LParen) && tok_is(s, one.noexcept_tok + 3, Tok::RParen) &&
                (kw_at(s, one.noexcept_tok + 2) == Kw::true_ || kw_at(s, one.noexcept_tok + 2) == Kw::false_)) {
                // ("noexcept(true)" and "noexcept(false)", the C library's: told without a value worked out.)
                if (kw_at(s, one.noexcept_tok + 2) == Kw::true_) function_flags |= kTypeNoexcept;
            } else if (one.noexcept_tok != 0 && !s->p->lang_c) {
                // "noexcept(condition)": a function type that does not throw where it holds.
                const u32* kept = s->p->noexcepts.find(one.noexcept_tok);
                Value v = {};
                Why why = Why::None;
                if (kept != nullptr && *kept != 0 && !unevaluated_too_deep(s)) {
                    if (eval_noexcept(s, *kept, r->env, &v, &why)) {
                        if (v.bits != 0) function_flags |= kTypeNoexcept;
                    } else if (s->p->nodes.data[*kept].kind == NodeKind::Name && s->p->nodes.data[*kept].ref != 0 &&
                               s->p->decls.data[s->p->nodes.data[*kept].ref].kind == DeclKind::TemplateValueParam) {
                        // ("noexcept(E)" of a template's parameter E: a type that says which, for deduction.)
                        noexcept_param = s->p->nodes.data[*kept].ref;
                        function_flags |= kTypeNoexceptParam;
                    } else if (s->deducing != 0 && r->env.inst != 0 && never_constant_node(s, *kept, r->env) == kNeverConstant) {
                        return type_unresolved(s, Why::Substitution, one.noexcept_tok);  // (no constant, with these arguments)
                    }
                }
            }
            if (!s->p->lang_c && written_vectorcall(s, one.open)) function_flags |= kTypeVectorcall;
            base = read_function(r, one.open, one.close - 1, ret, function_flags);
            if (noexcept_param != 0) {
                const Type made = type_of(s, canonical(s, base));
                if (made.kind == TypeKind::Function) base = type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags & ~kTypeUnresolvedPart), noexcept_param);
            }
        }
    }
    if (inner_first != 0) {
        Reader inner = {s, inner_first, inner_end, r->name_tok, r->env, false};
        base = read_declarator(&inner, base, has_name);
        if (inner.ellipsis) r->ellipsis = true;
    }
    return base;
}

}  // namespace

QualType read_type_id(Sema* s, u32 first, u32 end, Env env) {
    Reader r = {s, first, end, 0, env, false};
    QualType spec = read_specifiers(&r);
    if (spec == 0) return 0;
    // (GNU's "(__attribute__((vector_size(16))) float){...}": a vector of the type.)
    u32 vector_size = 0;
    bool elements = false;
    u32 count_param = 0;
    // (Written before the type, or after it: "T __attribute__((ext_vector_type(N)))".)
    // (Looked for only where the type may be an element: the tokens of a class's arguments are many.)
    const TypeKind element_kind = canonical_type(s, spec).kind;
    const bool may_be_element = element_kind == TypeKind::Builtin || element_kind == TypeKind::Param;
    if (may_be_element && (read_vector_attribute(s, first, r.pos, env, &vector_size, &elements, &count_param) ||
                           (r.pos < end && kw_at(s, r.pos) == Kw::attribute && read_vector_attribute(s, r.pos, end, env, &vector_size, &elements, &count_param)))) {
        if (count_param != 0) {
            spec = type_dependent_vector(s, spec, count_param, !elements);
        } else if (!is_unresolved(s, spec) && canonical_type(s, spec).kind == TypeKind::Builtin && vector_size != 0) {
            u64 element = 1;
            u32 align = 0;
            Why why = Why::None;
            if (!elements || sema_size_align(s, spec, &element, &align, &why)) spec = type_vector(s, spec, static_cast<u32>((elements ? element : 1) * vector_size));
        }
    }
    bool named = false;
    spec = apply_mode_attribute(s, first, r.pos, spec);
    QualType type = read_declarator(&r, spec, &named);
    if (r.pos < end) return type_unresolved(s, Why::Syntax, r.pos);
    return type;
}

bool read_class_template_name(Sema* s, u32 first, u32 end, Env env, u32* key, u32* owner) {
    Reader r = {s, first, end, 0, env, false};
    if (r.pos < end && kw_at(s, r.pos) == Kw::typename_) ++r.pos;
    bool single_param = false;
    Named n = read_name(&r, &single_param);
    if (r.pos != end || n.kind != NamedKind::Template || n.decl == 0) return false;
    if (s->p->decls.data[n.decl].kind != DeclKind::ClassTemplate && s->p->decls.data[n.decl].kind != DeclKind::AliasTemplate) return false;
    *key = n.decl;
    *owner = n.inst;
    return true;
}

QualType read_type_name_at(Sema* s, u32* pos, u32 end, Env env) {
    Reader r = {s, *pos, end, 0, env, false};
    if (r.pos < end && kw_at(s, r.pos) == Kw::typename_) ++r.pos;
    QualType t = 0;
    if (r.pos < end && kw_at(s, r.pos) == Kw::decltype_) {
        t = read_specifiers(&r);
    } else {
        t = read_name_type(&r);
    }
    *pos = r.pos;
    return t;
}

bool read_qualifier(Sema* s, u32 first, u32 end, Env env, QualType* type, bool* is_namespace, Why* why) {
    *type = 0;
    *is_namespace = false;
    Reader r = {s, first, end, 0, env, false};
    if (r.pos < end && kw_at(s, r.pos) == Kw::typename_) ++r.pos;
    if (r.pos < end && kw_at(s, r.pos) == Kw::decltype_ && r.pos + 1 < end && tok_is(s, r.pos + 1, Tok::LParen) && skip_group(s, r.pos + 1, end) != end) {
        // "decltype(x)::KeyFuncsType::m": a type named in the class x's type is, read as a
        // declaration reads it.
        u32 at = r.pos;
        QualType named = read_type_name_at(s, &at, end, env);
        Type c = named != 0 && at == end && !is_unresolved(s, named) ? canonical_type(s, named) : Type{};
        if (c.kind != TypeKind::Record && c.kind != TypeKind::Enum) {
            // "decltype(x)::type::m" where x's type is known and has no members is a substitution failure.
            bool invalid = false;
            QualType operand = decltype_type(s, r.pos, env, &invalid);
            Type o = operand != 0 && !is_unresolved(s, operand) ? canonical_type(s, operand) : Type{};
            if (o.kind == TypeKind::LValueRef || o.kind == TypeKind::RValueRef) o = canonical_type(s, o.a);
            bool memberless = operand != 0 && !is_unresolved(s, operand) && o.kind != TypeKind::Record && o.kind != TypeKind::Enum && o.kind != TypeKind::Closure;
            *why = invalid || memberless ? Why::Substitution : Why::Decltype;
            return false;
        }
        *type = c.kind == TypeKind::Record ? type_record(s, c.a, c.d) : canonical(s, named) & ~kQualMask;
        return true;
    }
    if (r.pos < end && kw_at(s, r.pos) == Kw::decltype_) {
        // "decltype(x)::m": the class x's type is, its references and qualifiers dropped.
        bool invalid = false;
        QualType operand = r.pos + 1 < end && tok_is(s, r.pos + 1, Tok::LParen) && skip_group(s, r.pos + 1, end) == end ? decltype_type(s, r.pos, env, &invalid) : 0;
        Type c = operand != 0 && !is_unresolved(s, operand) ? canonical_type(s, operand) : Type{};
        QualType bare = operand != 0 ? canonical(s, operand) & ~kQualMask : 0;
        if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) {
            bare = canonical(s, c.a) & ~kQualMask;
            c = canonical_type(s, c.a);
        }
        // (Or a lambda's closure, "decltype(f)::operator()".)
        if (c.kind != TypeKind::Record && c.kind != TypeKind::Enum && c.kind != TypeKind::Closure) {
            // A type that is known and has no members, "void::value", is a substitution failure.
            *why = invalid || (operand != 0 && !is_unresolved(s, operand)) ? Why::Substitution : Why::Decltype;
            return false;
        }
        *type = c.kind == TypeKind::Record ? type_record(s, c.a, c.d) : bare;
        return true;
    }
    bool single = false;
    Named n = read_name(&r, &single);
    if (r.pos != end) {
        *why = Why::Syntax;
        return false;
    }
    switch (n.kind) {
        case NamedKind::Namespace:
            *is_namespace = true;
            return true;
        case NamedKind::Type:
            *type = n.type;
            return true;
        case NamedKind::None:
            *why = n.type != 0 ? unresolved_why(s, n.type) : Why::Syntax;
            if (*why == Why::None) *why = Why::Syntax;
            return false;
        default:
            *why = Why::Syntax;
            return false;
    }
}

bool read_template_name(Sema* s, u32 first, u32 end, Env env, u32* tmpl, u32* parent) {
    // Only names: [::] name (:: name)*, the last without arguments.
    u32 t = first;
    if (t < end && tok_is(s, t, Tok::ColonColon)) ++t;
    if (t >= end || !is_name_token(tok_at(s, end - 1))) return false;
    u32 last = end - 1;
    u32 found = s->p->tok_ref.data[last];
    if (found != 0) {
        DeclKind kind = s->p->decls.data[found].kind;
        bool injected = kind == DeclKind::Class && (s->p->decls.data[found].flags & kDeclHidden) && s->p->decls.data[found].target != 0 &&
                        (s->p->decls.data[s->p->decls.data[found].target].flags & (kDeclTemplated | kDeclSpecialization));
        if (kind != DeclKind::ClassTemplate && kind != DeclKind::AliasTemplate && kind != DeclKind::TemplateTemplateParam && !injected &&
            kind != DeclKind::UsingDecl) {
            return false;
        }
        // Inside a class template its own name is the class, unless it stands where only a
        // template can: that is decided by the parameter it is given to, so say what it could be.
        if (injected) {
            u32 key = template_of_class(s, s->p->decls.data[found].target);
            if (key == 0) return false;
            bool outside = false;
            *tmpl = key;
            *parent = owner_inst(s, key, env.inst, &outside);
            return !outside;
        }
    }
    Reader r = {s, first, end, 0, env, false};
    bool single = false;
    Named n = read_name(&r, &single);
    if (r.pos != end || n.kind != NamedKind::Template) return false;
    *tmpl = n.decl;
    *parent = n.inst;
    return true;
}

// decl_type's work. With `as_written`, for a declaration inside a template that has no
// arguments: its type is read all the same, and comes out whole if it does not depend on the
// template's parameters; nothing is remembered in the declaration's DeclInfo.
// Whether template parameter `param` is a lambda's own, "[]<typename T>(T)": its list opens
// right after the "]".
static bool lambda_own_param(Sema* s, u32 param) {
    i32 depth = 0;
    for (u32 tok = s->p->decls.data[param].tok, steps = 0; tok > 1 && steps < 256; --tok, ++steps) {
        Tok kind = tok_at(s, tok - 1).kind;
        depth += static_cast<i32>(angles_closed(tok_at(s, tok - 1)));
        if (kind == Tok::Less) {
            if (depth == 0) return tok >= 2 && tok_is(s, tok - 2, Tok::RSquare);
            --depth;
        }
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace) return false;
    }
    return false;
}

// Whether the declaration of `decl` writes a pack expansion, "...".
static bool expands_a_pack(Sema* s, u32 decl) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    for (u32 tok = sx->spec_first; tok < sx->decl_end; ++tok) {
        if (tok_is(s, tok, Tok::Ellipsis)) return true;
    }
    return false;
}

// A function declared by a call (kSyntaxImplicitC, parse_expr.cpp): with `library` 0, C's
// "int f()"; else the C library's function c_library_signature(library - 1) spells.
static QualType implicit_function_type(Sema* s, u32 library) {
    const char* spelled = library != 0 ? c_library_signature(library - 1) : nullptr;
    if (spelled == nullptr) return type_function(s, type_builtin(s, Builtin::Int), nullptr, 0, kTypeNoProto);
    QualType types[8] = {};
    u32 count = 0;
    u16 flags = 0;
    for (const char* c = spelled; *c != 0;) {
        if (*c == '.') {
            flags |= kTypeVariadic;
            ++c;
            continue;
        }
        Builtin b = Builtin::Void;
        switch (*c++) {
            case 'c': b = Builtin::Char; break;
            case 'i': b = Builtin::Int; break;
            case 'l': b = Builtin::Long; break;
            case 'L': b = Builtin::LongLong; break;
            case 'z': b = Builtin::ULongLong; break;
            case 'd': b = Builtin::Double; break;
            case 'f': b = Builtin::Float; break;
            case 'e': b = Builtin::LongDouble; break;
            default: break;
        }
        QualType type = type_builtin(s, b);
        if (*c == 'C') {
            type |= kQualConst;
            ++c;
        }
        for (; *c == '*'; ++c) type = type_pointer(s, type);
        if (count < 8) types[count++] = type;
    }
    return type_function(s, types[0], types + 1, count - 1, flags);
}

static QualType read_decl_type_in(Sema* s, u32 decl, u32 inst, bool as_written);

// Whether `decl` is read as part of the instance `inst` of a template, its arguments all known.
static bool in_instance_of_template(const Sema* s, u32 decl, u32 inst) {
    return inst != 0 && (s->p->decls.data[decl].flags & kDeclDefinition) && !(s->insts.data[inst].flags & (kInstDependent | kInstRaw));
}

// Whether the enumeration `decl` is written with a type, or is an "enum class", which has one (int) all the same.
bool enum_type_written(const Sema* s, u32 decl) {
    const DeclSyntax* syntax = syntax_or_null(s, decl);
    return (s->p->decls.data[decl].flags & kDeclScoped) != 0 || (syntax != nullptr && syntax->spec_first != 0);
}

// Whether the enumeration `decl` has a type of its own and not by its values. (Microsoft's int, outside templates, is one.)
bool enum_type_is_fixed(Sema* s, u32 decl, u32 inst) { return !in_instance_of_template(s, decl, inst) || enum_type_written(s, decl); }

// Whether function `decl` of type `type` was declared before, in its scope, with an attribute that says it does not throw: "__declspec(nothrow) void
// f(); void f() {}".
bool nothrow_before(Sema* s, u32 decl, u32 inst, QualType type) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    // ("noexcept(false)" written here says otherwise.)
    if (d.name == 0 || d.name >= kNameSpecial || (d.flags & (kDeclTemplated | kDeclSpecialization)) || declared_may_throw(s, decl)) return false;
    // (A block's "void f();" is the function declared around it, "__declspec(nothrow) void f(); void g() { void f(); }".)
    u32 around = d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Block ? d.scope : 0;
    for (u32 steps = 0; around != 0 && steps < 64 && p->scopes.data[around].kind != ScopeKind::Namespace; ++steps) around = p->scopes.data[around].parent;
    const u32* named = around != 0 && around != d.scope ? p->names.find((u64{around} << 32) | d.name) : nullptr;
    const u32 starts[2] = {d.prev_named, named != nullptr ? *named : 0};
    for (u32 from = 0; from < 2; ++from) {
        const u32 scope = from == 0 ? d.scope : around;
        u32 steps = 0;
        for (u32 x = starts[from]; x != 0 && steps < 32; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& o = p->decls.data[x];
            if (o.kind != DeclKind::Function || o.scope != scope || o.tok >= d.tok || (o.flags & (kDeclTemplated | kDeclSpecialization)) || !declared_nothrow_spec(s, x)) continue;
            const QualType other = decl_type(s, x, inst);
            if (other != 0 && !is_unresolved(s, other) && type_without_noexcept(s, other) == type_without_noexcept(s, type)) return true;
        }
    }
    return false;
}

static QualType read_decl_type(Sema* s, u32 decl, u32 inst, bool as_written) {
    // (Most are asked of a declaration of no template's instance whose type is kept, with no pack
    // bound: answered here, without setting up the reading.)
    if (inst == 0 && !as_written && s->pack_subs.count == 0 && decl != 0 && decl < s->p->decls.count) {
        const DeclInfo& kept = s->info.data[decl];
        if (kept.state & kInfoTypeDone) return kept.type;
    }
    if (inst == 0 || decl == 0 || decl >= s->p->decls.count) return read_decl_type_in(s, decl, inst, as_written);
    if (!instance_begin(s, decl)) return type_unresolved(s, Why::Cycle, s->p->decls.data[decl].tok);
    const QualType type = read_decl_type_in(s, decl, inst, as_written);
    instance_end(s);
    return type;
}

static QualType read_decl_type_in(Sema* s, u32 decl, u32 inst, bool as_written) {
    if (decl == 0 || decl >= s->p->decls.count) return 0;
    DeclInfo* info = info_of(s, decl, inst);
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Typedef && (d.flags & kDeclLocal) && expands_a_pack(s, decl)) {
        // (A local alias that expands a pack, "using C = common_type_t<decltype(Sizes)...>;", read
        // inside an expansion of that pack, "static_cast<C>(Sizes)...": the whole pack, as where
        // it is declared, and not the one element bound for the expansion.)
        u32 count = s->pack_subs.count;
        for (u32 i = 0; i < count; ++i) {
            const PackSub whole = s->pack_subs.data[i];
            if (whole.arg.kind != ArgKind::Pack) continue;
            bool element_later = false;
            bool pack_later = false;
            for (u32 k = i + 1; k < count; ++k) {
                if (s->pack_subs.data[k].param != whole.param) continue;
                if (s->pack_subs.data[k].arg.kind == ArgKind::Pack) pack_later = true;
                else element_later = true;
            }
            if (element_later && !pack_later) s->pack_subs.push(whole);
        }
        if (s->pack_subs.count != count) {
            QualType type = read_decl_type(s, decl, inst, as_written);
            s->pack_subs.truncate(count);
            return type;
        }
    }
    // (A local variable or alias read while a lambda's "auto" parameters are bound for one
    // call's types (Sema::pack_subs) may name them: what it is for those types is not
    // remembered as its type, and what is remembered is not used.)
    bool bound = false;
    if ((d.kind == DeclKind::Var || d.kind == DeclKind::Typedef) && (d.flags & kDeclLocal)) {
        // (Or its own template parameters, "[]<typename T>(T) { using AT = T; }".)
        for (u32 i = 0; i < s->pack_subs.count && !bound; ++i) {
            DeclKind kind = p->decls.data[s->pack_subs.data[i].param].kind;
            bound = kind == DeclKind::Param || ((kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam) && lambda_own_param(s, s->pack_subs.data[i].param));
            // (Or, for an alias, one element of a template parameter pack that is being expanded:
            // "([&] { using ArgumentType = TArgument<Args>; ... }(), ...)" names a different type
            // for each. Not one that expands the pack itself, "Seq<Is...>", which is the same.)
            bound = bound || (d.kind == DeclKind::Typedef && (kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam) &&
                              (p->decls.data[s->pack_subs.data[i].param].flags & kDeclPack) && s->pack_subs.data[i].arg.kind != ArgKind::Pack &&
                              !expands_a_pack(s, decl));
        }
    }
    // (Or a parameter that names a pack with no "..." of its own, "requires (Types t)" in a fold
    // over Types: what it is for one element.)
    if (d.kind == DeclKind::Param && !(d.flags & kDeclPack) && s->pack_subs.count != 0 && !bound) {
        const DeclSyntax* written = syntax_or_null(s, decl);
        for (u32 tok = written != nullptr ? written->spec_first : 0; tok != 0 && tok < d.tok && !bound; ++tok) {
            const u32 named = p->tok_ref.data[tok];
            if (named == 0 || p->decls.data[named].kind != DeclKind::TemplateTypeParam || !(p->decls.data[named].flags & kDeclPack)) continue;
            for (u32 i = s->pack_subs.count; i-- > 0 && !bound;) bound = s->pack_subs.data[i].param == named && s->pack_subs.data[i].arg.kind != ArgKind::Pack;
        }
    }
    u32 type_cuts = 0;
    u32 value_cuts = 0;
    if (!as_written && !bound) {
        if (info->state & kInfoTypeDone) return info->type;
        // (An enumeration's, asked for by one of the values that tell it, "enum E { a, b = sizeof(a) };": up to its closing brace an int's.)
        if ((info->state & kInfoTypeBusy) && d.kind == DeclKind::Enum && in_instance_of_template(s, decl, inst) && !enum_type_written(s, decl)) return type_builtin(s, Builtin::Int);
        if ((info->state & kInfoTypeBusy) && d.kind == DeclKind::Function && d.name == kNameConstructor && inst != 0 && s->deducing != 0) {
            // (A constructor template's, whose enable_if asks whether its argument converts to the class: by the constructors but this one.)
            ++s->models_cut;
            ++s->value_cuts;
            return type_unresolved(s, Why::Substitution, d.tok);
        }
        if (info->state & kInfoTypeBusy) return type_unresolved(s, Why::Cycle, d.tok);
        info->state |= kInfoTypeBusy;
        type_cuts = s->depth_cuts;
        value_cuts = s->value_cuts;
    }
    // (A type that is remembered is the declaration's in its instance, and not the elements of
    // packs being expanded where it is first asked for: those may be the same template's own,
    // "(indirectly_readable<_Its> && ...)" in indirect_result_t's requires-clause reading the
    // indirect_result_t<_Proj&, _It> a projected iterator's operator* returns.)
    bool aside_packs = !as_written && !bound && s->pack_subs.count != 0;
    PacksAside aside = {};
    if (aside_packs) aside = packs_aside_begin(s);
    // (In a class of a generic lambda's body: the types its call has for the lambda's parameters, "decltype(x) Member;".)
    const u32 call_subs = bind_call_subs(s, inst);
    QualType result = 0;
    u32 align = 0;
    const DeclSyntax* syntax = syntax_or_null(s, decl);
    Env env = {inst, decl};
    // (One that names the lambda's own template parameters is not dependent while they are bound.)
    bool dependent = !as_written && !bound && inst == 0 && decl_is_dependent(s, decl);
    switch (d.kind) {
        case DeclKind::Class:
            if ((d.flags & kDeclHidden) && d.target != 0) {
                result = decl_type(s, d.target, inst);
            } else if (dependent || (d.flags & (kDeclTemplated | kDeclSpecialization))) {
                result = type_unresolved(s, (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent, d.tok);
            } else {
                result = type_record(s, tag_key(s, decl), inst);
            }
            break;
        case DeclKind::Enum:
            if (syntax != nullptr && syntax->spec_first != 0) {
                Reader r = {s, syntax->spec_first, syntax->spec_end, 0, env, false};
                result = read_specifiers(&r);
                if (result == 0) result = type_unresolved(s, Why::Syntax, syntax->spec_first);
            } else {
                // Without a fixed type, Microsoft's enums are int: but not in an instance of a template.
                result = in_instance_of_template(s, decl, inst) && !enum_type_written(s, decl) ? instance_enum_type(s, decl, inst) : type_builtin(s, Builtin::Int);
            }
            break;
        case DeclKind::Decomposition:
            // (A structured binding's object outside a function is a variable of its namespace.
            // One in a function is typed where its body is.)
            if (p->scopes.data[d.scope].kind == ScopeKind::Namespace && !(d.flags & kDeclLocal)) {
                Typer t = {};
                body_begin_variable(s, &t, decl);
                result = body_auto_type(&t, decl);
            }
            break;
        case DeclKind::Binding:
            // (A name of a structured binding of a tuple-like class outside a function is a
            // variable too: a reference to what "get<i>" gives, [dcl.struct.bind].)
            if (p->scopes.data[d.scope].kind == ScopeKind::Namespace && !(d.flags & kDeclLocal)) {
                Typer t = {};
                body_begin_variable(s, &t, decl);
                BindingOf b = {};
                if (binding_of(&t, decl, &b) && b.kind == kBindTuple && b.element != 0) result = type_reference(s, b.element, b.got.category != kLvalue);
            }
            break;
        case DeclKind::Var:
        case DeclKind::Param:
        case DeclKind::Field:
        case DeclKind::Property:
        case DeclKind::Function:
        case DeclKind::Typedef:
        case DeclKind::TemplateValueParam: {
            if (dependent) {
                result = type_unresolved(s, (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent, d.tok);
                break;
            }
            if (d.kind == DeclKind::Function && syntax != nullptr && (syntax->extra & kSyntaxImplicitC)) {
                result = implicit_function_type(s, syntax->extra >> 8);
                break;
            }
            if (syntax == nullptr || (syntax->spec_first == 0 && syntax->decl_end == 0)) {
                result = type_unresolved(s, Why::Syntax, d.tok);
                break;
            }
            // (A type alias written in a class is read where it is written, with the class
            // still incomplete: its members declared after it are not found yet.)
            const Scope& home = p->scopes.data[d.scope];
            bool in_class = d.kind == DeclKind::Typedef && !(d.flags & kDeclLocal) && home.kind == ScopeKind::Class && home.owner != 0 &&
                            s->incomplete_count < kMaxIncomplete;
            if (in_class) s->incomplete[s->incomplete_count++] = IncompleteClass{home.owner, inst, d.tok};
            Reader r = {s, syntax->spec_first, syntax->spec_end, 0, env, false};
            QualType base = read_specifiers(&r);
            if (base == 0) {
                if (in_class) --s->incomplete_count;
                if (d.kind != DeclKind::Function) {
                    result = type_unresolved(s, Why::Syntax, syntax->spec_first);
                    break;
                }
                base = type_builtin(s, Builtin::Void);  // a constructor, destructor or conversion
            }
            bool no_unique_address = false;
            Why align_why = Why::None;
            align = read_align_attributes(s, syntax->spec_first, syntax->spec_end, env, &no_unique_address, &align_why);
            align = max_of(align, read_align_attributes(s, syntax->decl_first, syntax->decl_end, env, &no_unique_address, &align_why));
            if (d.kind == DeclKind::Typedef && d.tok != 0 && (kw_at(s, d.tok + 1) == Kw::attribute || kw_at(s, d.tok + 1) == Kw::declspec)) {
                // (An alias's, "using T __attribute__((aligned(8))) = char[3];": written before its "=".)
                u32 before = d.tok + 1;
                while (before < syntax->spec_first && !tok_is(s, before, Tok::Equal)) ++before;
                align = max_of(align, read_align_attributes(s, d.tok + 1, before, env, nullptr, &align_why));
            }
            if (no_unique_address) info_of(s, decl, inst)->facts |= kFactNoUniqueAddress;
            if (align_why != Why::None && (d.kind == DeclKind::Field || d.kind == DeclKind::Typedef)) {
                DeclInfo* unknown = info_of(s, decl, inst);
                unknown->facts |= kFactAlignUnknown;
                unknown->why = align_why;
            }
            Reader dr = {s, syntax->decl_first, syntax->decl_end, d.name != 0 ? d.tok : 0, env, false};
            // (A block's typedef names a variable-length array too, "typedef int T[n];".)
            if ((d.kind == DeclKind::Var || d.kind == DeclKind::Typedef) && d.scope != 0) {
                ScopeKind where = s->p->scopes.data[d.scope].kind;
                dr.local_object = (where == ScopeKind::Block || where == ScopeKind::Function) && !has_specifier(s, decl, Kw::static_) && !has_specifier(s, decl, Kw::extern_);
            }
            bool named = false;
            result = read_declarator(&dr, base, &named);
            if (in_class) --s->incomplete_count;
            if (d.kind == DeclKind::Param && result != 0 && !is_unresolved(s, result)) {
                // A parameter declared as an array or a function is a pointer to it.
                const Type c = canonical_type(s, result);
                // (The element as written, adjust_parameter: a mangled name shows what qualifies the parameters of a function it points to.)
                if (c.kind == TypeKind::Array) result = adjust_parameter(s, result) & ~kQualMask;
                if (c.kind == TypeKind::Function) result = type_pointer(s, result);
            }
            if (d.kind == DeclKind::Var) {
                // A constexpr variable is const, whether or not that is written.
                bool is_constexpr = false;
                for (u32 tok = syntax->spec_first; tok < syntax->spec_end && !is_constexpr; ++tok) {
                    Tok kind = tok_at(s, tok).kind;
                    if (kind == Tok::Less) break;  // inside the type: not looked at
                    if (kind == Tok::LParen) {
                        // (An attribute's or a decltype's: "[[deprecated("...")]] constexpr
                        // FLazyName HLSLSourceID = ...", UE_DEPRECATED's.)
                        tok = skip_group(s, tok, syntax->spec_end) - 1;
                        continue;
                    }
                    if (kind == Tok::LBrace) {
                        // (The body of a class defined with it, "struct A { constexpr A() {} } a;":
                        // its members'.)
                        tok = skip_group(s, tok, syntax->spec_end) - 1;
                        continue;
                    }
                    is_constexpr = kw_at(s, tok) == Kw::constexpr_;
                }
                if (is_constexpr && result != 0 && !is_unresolved(s, result)) {
                    TypeKind kind = canonical_type(s, result).kind;
                    if (kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) result = add_quals(s, result, kQualConst);
                }
                if (d.init != 0) result = array_from_initializer(s, decl, inst, result);
                if (d.init == 0 && result != 0 && !is_unresolved(s, result) && p->scopes.data[d.scope].kind == ScopeKind::Class && d.parent == p->scopes.data[d.scope].owner &&
                    canonical_type(s, result).kind == TypeKind::Array && (canonical_type(s, result).flags & kTypeIncomplete)) {
                    // A static member array of unknown bound, "static const Ch emptyString[];",
                    // has the bound its definition outside the class gives it.
                    // (An instance's own, "template <> int S<int>::i[] = {1, 2};", before the template's.)
                    u32 outside = inst != 0 ? sema_template_member_specialization(s, decl, inst) : 0;
                    if (outside == 0) outside = sema_template_member_definition(s, decl);
                    const u32* latest = outside == 0 ? p->names.find((u64{d.scope} << 32) | d.name) : nullptr;
                    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && outside == 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                        const Decl& o = p->decls.data[x];
                        if (x != decl && o.kind == DeclKind::Var && o.scope == d.scope && o.parent != d.parent && o.init != 0 && !(o.flags & kDeclSpecialization)) outside = x;
                    }
                    QualType defined = outside != 0 ? decl_type(s, outside, inst) : 0;
                    if (defined != 0 && !is_unresolved(s, defined) && canonical_type(s, defined).kind == TypeKind::Array && !(canonical_type(s, defined).flags & kTypeIncomplete)) result = defined;
                }
                if (d.kind == DeclKind::Var && d.init == 0 && d.prev_named != 0 && result != 0 && !is_unresolved(s, result) &&
                    p->scopes.data[d.scope].kind != ScopeKind::Class && canonical_type(s, result).kind == TypeKind::Array &&
                    (canonical_type(s, result).flags & kTypeIncomplete)) {
                    // A variable declared again, "extern int a[3]; extern int a[];", keeps the bound the declaration before it has.
                    u32 before = d.prev_named;
                    while (before != 0 && (p->decls.data[before].kind != DeclKind::Var || p->decls.data[before].scope != d.scope)) before = p->decls.data[before].prev_named;
                    const QualType had = before != 0 && !((p->decls.data[before].flags ^ d.flags) & (kDeclTemplated | kDeclSpecialization)) ? decl_type(s, before, inst) : 0;
                    if (had != 0 && !is_unresolved(s, had) && canonical_type(s, had).kind == TypeKind::Array && !(canonical_type(s, had).flags & kTypeIncomplete)) result = had;
                }
                // ("decltype(auto) a = (n);" too, whose initializer gives the type.)
                const bool decltype_auto = syntax->spec_end >= syntax->spec_first + 4 && kw_at(s, syntax->spec_end - 4) == Kw::decltype_ && kw_at(s, syntax->spec_end - 2) == Kw::auto_;
                if (d.init != 0 && !as_written && result != 0 && is_unresolved(s, result) &&
                    (unresolved_why(s, result) == Why::Auto || unresolved_why(s, result) == Why::Template || decltype_auto) &&
                    !(d.flags & (kDeclLocal | kDeclTemplated)) &&
                    (p->scopes.data[d.scope].kind == ScopeKind::Namespace ||
                     (p->scopes.data[d.scope].kind == ScopeKind::Class && inst == 0 && p->scopes.data[d.scope].owner != 0 &&
                      !(p->decls.data[p->scopes.data[d.scope].owner].flags & kDeclTemplated) && !decl_is_dependent(s, p->scopes.data[d.scope].owner)))) {
                    // A variable of a namespace declared "auto x = init;": what its initializer
                    // makes it, const if it is declared const or constexpr. (Declared with a class
                    // template's name, "TStaticArray X = MakeStaticArray(...)": the class its
                    // arguments are deduced to.) So too a static member of a class that is no
                    // template's, "constexpr static auto ShouldChooseDefault = [](...) {...};".
                    Typer t = {};
                    body_begin_variable(s, &t, decl);
                    QualType deduced = unresolved_why(s, result) == Why::Auto || decltype_auto ? body_auto_type(&t, decl) : deduced_class_variable(&t, decl, 0);
                    if (deduced != 0 && !is_unresolved(s, deduced)) {
                        // ("const auto* p = &x;": what p points to is const, not p.)
                        bool is_const = is_constexpr;
                        bool pointer = false;
                        for (u32 tok = syntax->decl_first; tok < d.tok; ++tok) pointer = pointer || tok_is(s, tok, Tok::Star);
                        for (u32 tok = syntax->spec_first; tok < syntax->spec_end && !is_const && !pointer; ++tok) is_const = kw_at(s, tok) == Kw::const_;
                        TypeKind kind = canonical_type(s, deduced).kind;
                        if (is_const && kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) deduced = add_quals(s, deduced, kQualConst);
                        result = deduced;
                    }
                }
                if (d.init != 0 && !as_written && inst == 0 && result != 0 && is_unresolved(s, result) && unresolved_why(s, result) == Why::Template && is_constexpr &&
                    (d.flags & kDeclLocal) && !(d.flags & kDeclTemplated) && !decl_is_dependent(s, decl)) {
                    // A constexpr local declared with a class template's name, "constexpr A a = \"ab\";": a constant
                    // expression reads it, "B<a>", with the class its arguments are deduced to.
                    QualType deduced = deduced_class_local(s, decl);
                    if (deduced != 0 && !is_unresolved(s, deduced)) result = deduced;
                }
                if (d.init != 0 && !as_written && inst != 0 && result != 0 && is_unresolved(s, result) &&
                    (unresolved_why(s, result) == Why::Auto || unresolved_why(s, result) == Why::Template) &&
                    p->scopes.data[d.scope].kind == ScopeKind::Class && !(d.flags & kDeclLocal)) {
                    // A static member of a class template's instance declared "static constexpr
                    // auto npos{static_cast<size_type>(-1)};": what its initializer makes it there.
                    // (Or with a class template's name, "constexpr static TStringLiteral Name =
                    // Literal;": the class its arguments are deduced to.)
                    Typer t = {};
                    body_begin_variable_inst(s, &t, decl, inst);
                    QualType deduced = unresolved_why(s, result) == Why::Auto ? body_auto_type(&t, decl) : deduced_class_variable(&t, decl, 0);
                    if (deduced != 0 && !is_unresolved(s, deduced)) {
                        TypeKind kind = canonical_type(s, deduced).kind;
                        if (is_constexpr && kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) deduced = add_quals(s, deduced, kQualConst);
                        result = deduced;
                    }
                }
                if (d.init != 0 && !as_written && inst != 0 && result != 0 && is_unresolved(s, result) &&
                    (unresolved_why(s, result) == Why::Auto || unresolved_why(s, result) == Why::Template || decltype_auto) &&
                    d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Namespace && !(d.flags & kDeclLocal) && s->insts.data[inst].tmpl != 0 &&
                    p->decls.data[s->insts.data[inst].tmpl].kind == DeclKind::VarTemplate) {
                    // A variable template's specialization declared "auto": what its initializer makes
                    // it there, "template <int X> constexpr auto F = [](auto& x) {...};". (Or with a class
                    // template's name, "template <class C> constexpr array A{'1', '2'};": the class its
                    // arguments are deduced to.)
                    Typer t = {};
                    body_begin_variable_inst(s, &t, decl, inst);
                    QualType deduced = body_auto_type(&t, decl);
                    if (deduced != 0 && !is_unresolved(s, deduced)) {
                        TypeKind kind = canonical_type(s, deduced).kind;
                        if (is_constexpr && kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) deduced = add_quals(s, deduced, kQualConst);
                        result = deduced;
                    }
                }
            }
            // (On a typedef, or a variable, member or parameter of a number type, GNU's
            // "__attribute__((vector_size(16))) short v;".)
            bool vectorable = d.kind == DeclKind::Typedef ||
                              ((d.kind == DeclKind::Var || d.kind == DeclKind::Field || d.kind == DeclKind::Property || d.kind == DeclKind::Param) && result != 0 && !is_unresolved(s, result) &&
                               canonical_type(s, result).kind == TypeKind::Builtin);
            if (vectorable) {
                u32 size = 0;
                bool elements = false;
                // ("using V __attribute__((vector_size(16))) = float;": the attribute is after the name.)
                u32 alias_end = 0;
                if (d.kind == DeclKind::Typedef && d.tok > 0 && kw_at(s, d.tok - 1) == Kw::using_) {
                    for (u32 tok = d.tok + 1; tok < s->p->toks.count && tok < d.tok + 256; ++tok) {
                        if (tok_is(s, tok, Tok::Equal)) {
                            alias_end = tok;
                            break;
                        }
                        if (tok_is(s, tok, Tok::Semi)) break;
                        if (tok_is(s, tok, Tok::LParen) || tok_is(s, tok, Tok::LSquare)) tok = skip_group(s, tok, s->p->toks.count) - 1;
                    }
                }
                result = apply_mode_attribute(s, syntax->spec_first, syntax->spec_end, result);
                result = apply_mode_attribute(s, syntax->decl_first, syntax->decl_end, result);
                if (alias_end != 0) result = apply_mode_attribute(s, d.tok + 1, alias_end, result);
                // (Not one among the arguments of the specialization declared, "int sz<T __attribute__((ext_vector_type(N)))> = N;".)
                const u32 named_args_end = d.tok != 0 && tok_is(s, d.tok + 1, Tok::Less) ? skip_template_args(s, d.tok + 1) : 0;
                u32 count_param = 0;
                if (read_vector_attribute(s, syntax->spec_first, syntax->spec_end, env, &size, &elements, &count_param) ||
                    read_vector_attribute(s, syntax->decl_first, named_args_end == 0 ? syntax->decl_end : d.tok, env, &size, &elements, &count_param) ||
                    (named_args_end != 0 && read_vector_attribute(s, named_args_end, syntax->decl_end, env, &size, &elements, &count_param)) ||
                    (alias_end != 0 && read_vector_attribute(s, d.tok + 1, alias_end, env, &size, &elements, &count_param))) {
                    if (count_param != 0) {
                        result = type_dependent_vector(s, result, count_param, !elements);
                    } else {
                        u32 bytes = size;
                        if (elements) {
                            u64 element = 0;
                            u32 element_align = 0;
                            Why why = Why::None;
                            bytes = sema_size_align(s, result, &element, &element_align, &why) ? static_cast<u32>(element * size) : 0;
                        }
                        result = bytes != 0 ? type_vector(s, result, bytes) : type_unresolved(s, Why::Syntax, d.tok);
                    }
                }
            }
            if (d.kind == DeclKind::Function && !p->lang_c && result != 0 && !is_unresolved(s, result)) {
                // ("__declspec(nothrow) void f();": of the type "noexcept" gives it, [except.spec] as clang has it.)
                const Type made = canonical_type(s, result);
                if (made.kind == TypeKind::Function && !(made.flags & (kTypeNoexcept | kTypeNoexceptParam)) &&
                    (declared_nothrow_spec(s, decl) || nothrow_before(s, decl, inst, result))) {
                    result = type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags | kTypeNoexcept));
                }
            }
            if (d.kind == DeclKind::Function && result != 0 && !is_unresolved(s, result) && canonical_type(s, result).kind == TypeKind::Function) {
                // (A function that returns a vector, "__attribute__((vector_size(16))) unsigned f();".)
                const Type ft = canonical_type(s, result);
                u32 size = 0;
                bool elements = false;
                if (ft.a != 0 && !is_unresolved(s, ft.a) && canonical_type(s, ft.a).kind == TypeKind::Builtin &&
                    read_vector_attribute(s, syntax->spec_first, syntax->spec_end, env, &size, &elements) && !elements && size != 0) {
                    result = type_function(s, type_vector(s, ft.a, size), s->type_lists.data + ft.b, ft.c, static_cast<u16>(ft.flags));
                }
            }
            break;
        }
        default: break;
    }
    if (d.kind == DeclKind::Function && (d.name == kNameConstructor || d.name == kNameDestructor || d.name == kNameConversion) && result != 0 && !is_unresolved(s, result)) {
        // (A constructor, destructor or conversion function has no "__vectorcall", whatever is written: clang ignores it.)
        const Type made = canonical_type(s, result);
        if (made.kind == TypeKind::Function && (made.flags & kTypeVectorcall)) {
            result = type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags & ~kTypeVectorcall));
        }
    }
    if (d.kind == DeclKind::Function && result != 0 && is_unresolved(s, result) && decl != s->undeduced_fn) {
        // "auto f() { return x; }" and "decltype(auto) f() { ... }": what the body returns.
        const Type ft = type_of(s, result);
        Type returned = ft.kind == TypeKind::Function && ft.a != 0 ? type_of(s, ft.a) : Type{};
        if (returned.kind == TypeKind::LValueRef || returned.kind == TypeKind::RValueRef || returned.kind == TypeKind::Pointer) {
            // "auto&", "const auto&", "auto&&", "auto*", "const auto*".
            const Type referred = type_of(s, returned.a);
            if (referred.kind == TypeKind::Unresolved && static_cast<Why>(referred.a) == Why::Auto) returned = referred;
        }
        Why why = returned.kind == TypeKind::Unresolved ? static_cast<Why>(returned.a) : Why::None;
        bool as_decltype = why == Why::Decltype && kw_at(s, returned.b) == Kw::decltype_ && tok_is(s, returned.b + 1, Tok::LParen) &&
                           kw_at(s, returned.b + 2) == Kw::auto_ && tok_is(s, returned.b + 3, Tok::RParen);
        if ((why == Why::Auto || as_decltype) && ft.c <= 32) {
            QualType params[32] = {};
            bool known = true;
            for (u32 i = 0; i < ft.c; ++i) {
                params[i] = s->type_lists.data[ft.b + i];
                known = known && !is_unresolved(s, params[i]);
            }
            // (While the body is read the function's type is not made yet, but its parameters'
            // types are: a parameter pack's are found there.)
            u32 outer_fn = s->deducing_fn;
            u32 outer_inst = s->deducing_inst;
            QualType outer_type = s->deducing_type;
            // (One body's result may wait on another's without end, each a new instance: not past a depth.)
            bool deep = s->deducing_depth >= 128;
            s->deducing_fn = deep ? 0 : decl;
            s->deducing_inst = deep ? 0 : inst;
            s->deducing_type = deep ? 0 : result;
            ++s->deducing_depth;
            QualType deduced = known ? deduced_return(s, decl, inst, as_decltype, ft.a) : 0;
            --s->deducing_depth;
            s->deducing_fn = outer_fn;
            s->deducing_inst = outer_inst;
            s->deducing_type = outer_type;
            if (deduced != 0 && !is_unresolved(s, deduced)) result = type_function(s, deduced, params, ft.c, static_cast<u16>(ft.flags & ~kTypeUnresolvedPart));
        }
    }
    s->pack_subs.truncate(s->pack_subs.count - call_subs);
    if (as_written || bound) return result;
    if (aside_packs) packs_aside_end(s, aside);
    // (A handler of an array or a function is one of a pointer, [except.handle]/2.)
    if (s->p->decls.data[decl].kind == DeclKind::Var && result != 0 && !is_unresolved(s, result)) {
        const DeclSyntax* handler = syntax_or_null(s, decl);
        if (handler != nullptr && (handler->extra & kSyntaxHandler)) {
            // (Not a const one, as the name of a function shows an array parameter: "catch (int a[]) { ++a; }".)
            const bool is_array = canonical_type(s, result).kind == TypeKind::Array;
            result = adjust_parameter(s, result);
            if (is_array) result &= ~kQualMask;
        }
    }
    if (s->p->decls.data[decl].kind == DeclKind::Typedef && inst == 0) {
        // (Declared again, it is aligned as its declarations before say too: "typedef int T __attribute__((aligned(64))); typedef int T;".)
        const Decl& mine = s->p->decls.data[decl];
        u32 before = mine.prev_named;
        while (before != 0 && (s->p->decls.data[before].kind != DeclKind::Typedef || s->p->decls.data[before].scope != mine.scope)) before = s->p->decls.data[before].prev_named;
        if (before != 0 && decl_type(s, before, 0) != 0) align = max_of(align, info_of(s, before, 0)->align);
    }
    info = info_of(s, decl, inst);
    info->type = result;
    info->align = max_of(info->align, align);
    info->state = static_cast<u16>((info->state & ~kInfoTypeBusy) | kInfoTypeDone);
    // (Not kept where the limit on judged operands cut it short: asked again.)
    if ((result == 0 || is_unresolved(s, result)) && (s->value_cuts != value_cuts || cut_short(s, type_cuts)))
        info->state = static_cast<u16>(info->state & ~kInfoTypeDone);
    return result;
}

QualType decl_type(Sema* s, u32 decl, u32 inst) { return read_decl_type(s, decl, inst, false); }

QualType decl_type_written(Sema* s, u32 decl) {
    if (decl == 0 || decl >= s->p->decls.count) return 0;
    DeclKind kind = s->p->decls.data[decl].kind;
    bool has_declarator = kind == DeclKind::Var || kind == DeclKind::Param || kind == DeclKind::Field || kind == DeclKind::Property || kind == DeclKind::Function || kind == DeclKind::TemplateValueParam;
    if (!has_declarator || !decl_is_dependent(s, decl)) return decl_type(s, decl, 0);
    if (const QualType* known = s->written_types.find(decl)) return *known;
    s->written_types.put(decl, type_unresolved(s, Why::Cycle, s->p->decls.data[decl].tok));
    // (As written, whatever call of a generic lambda is being generated when it is first asked for: it is kept for all of them.)
    const PacksAside aside = packs_aside_begin(s);
    QualType result = read_decl_type(s, decl, 0, true);
    packs_aside_end(s, aside);
    s->written_types.put(decl, result);
    return result;
}

QualType sema_decl_type(Sema* s, u32 decl) { return decl_type(s, decl, 0); }

QualType decl_type_fresh(Sema* s, u32 decl, u32 inst) { return read_decl_type(s, decl, inst, true); }

QualType function_type_declared(Sema* s, u32 fn) {
    const u32 around = s->undeduced_fn;
    s->undeduced_fn = fn;
    const QualType type = read_decl_type(s, fn, 0, true);
    s->undeduced_fn = around;
    return type;
}

}  // namespace uc
