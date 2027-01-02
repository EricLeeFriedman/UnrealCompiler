// #if expressions. Values are 64 bits wide and either signed or unsigned, as the standard
// says (intmax_t / uintmax_t); the rules follow clang's PPExpressions.cpp.
#include "pp/pp_internal.h"
#include "lex/lexer.h"

namespace uc {

namespace {

struct Value {
    u64 bits;
    bool is_unsigned;
};

struct Expr {
    Pp* pp;
    PpToken tok;  // the token not yet consumed
    bool failed;
};

void fail(Expr* e, const char* message) {
    if (!e->failed) pp_error(e->pp, e->tok.loc, message);
    e->failed = true;
}

// The next token of the expression, macros expanded. The operators that are spelled as words
// ("and", "not", ...) become the operators they stand for.
inline void advance(Expr* e) {
    pp_lex(e->pp, &e->tok, true);
    if (e->tok.kind != Tok::Identifier) return;
    switch (e->tok.ident) {
        case kPpName_and_: e->tok.kind = Tok::AmpAmp; break;
        case kPpName_or_: e->tok.kind = Tok::PipePipe; break;
        case kPpName_not_: e->tok.kind = Tok::Exclaim; break;
        case kPpName_bitand_: e->tok.kind = Tok::Amp; break;
        case kPpName_bitor_: e->tok.kind = Tok::Pipe; break;
        case kPpName_xor_: e->tok.kind = Tok::Caret; break;
        case kPpName_compl_: e->tok.kind = Tok::Tilde; break;
        case kPpName_not_eq_: e->tok.kind = Tok::ExclaimEqual; break;
        default: break;
    }
}

u32 spelling_of(Expr* e, char* out, u32 capacity) {
    const PpToken& t = e->tok;
    if (t.length > capacity) return 0;
    const char* text = pp_loc_text(e->pp, t.loc);
    // Backslash-newlines inside a number or character constant in an #if are not worth a
    // general path: drop them here.
    u32 length = 0;
    for (u32 i = 0; i < t.length; ++i) {
        if (text[i] == '\\' && (t.flags & kTokNeedsCleaning)) {
            u32 k = i + 1;
            while (k < t.length && (text[k] == ' ' || text[k] == '\t')) ++k;
            if (k < t.length && (text[k] == '\n' || text[k] == '\r')) {
                if (text[k] == '\r' && k + 1 < t.length && text[k + 1] == '\n') ++k;
                i = k;
                continue;
            }
        }
        out[length++] = text[i];
    }
    return length;
}

inline int digit_value(char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return 99;
}

Value parse_number(Expr* e) {
    char text[128];
    u32 length = spelling_of(e, text, sizeof(text));
    Value value = {};
    u32 at = 0;
    u64 radix = 10;
    if (length >= 2 && text[0] == '0' && (text[1] == 'x' || text[1] == 'X')) {
        radix = 16;
        at = 2;
    } else if (length >= 2 && text[0] == '0' && (text[1] == 'b' || text[1] == 'B')) {
        radix = 2;
        at = 2;
    } else if (length >= 1 && text[0] == '0') {
        radix = 8;
        at = 1;
    }
    bool overflow = false;
    for (; at < length; ++at) {
        if (text[at] == '\'') continue;
        int digit = digit_value(text[at]);
        if (static_cast<u64>(digit) >= radix) break;
        u64 next = value.bits * radix + static_cast<u64>(digit);
        if (value.bits > (~0ull - static_cast<u64>(digit)) / radix) overflow = true;
        value.bits = next;
    }
    // The suffix: u, l, ll, z in any order and case, or Microsoft's i8 .. i64 and ui64.
    for (; at < length; ++at) {
        char c = text[at];
        if (c == 'u' || c == 'U') {
            value.is_unsigned = true;
        } else if (c == 'l' || c == 'L' || c == 'z' || c == 'Z') {
        } else if ((c == 'i' || c == 'I') && at + 1 < length && text[at + 1] >= '0' && text[at + 1] <= '9') {
            while (at + 1 < length && text[at + 1] >= '0' && text[at + 1] <= '9') ++at;
        } else {
            fail(e, "invalid number in preprocessor expression");
            break;
        }
    }
    if (overflow) fail(e, "integer literal is too large to be represented in any integer type");
    // A literal too big for the signed type is unsigned.
    if (value.bits > 0x7FFFFFFFFFFFFFFFull) value.is_unsigned = true;
    return value;
}

// One character of a character constant, with escapes decoded. `*at` moves past it.
u64 read_char(const char* text, u32 length, u32* at) {
    u32 i = *at;
    u8 c = static_cast<u8>(text[i++]);
    u64 value = c;
    if (c == '\\' && i < length) {
        char esc = text[i++];
        u64 brace = i;
        u32 braced = 0;
        if (i < length && text[i] == '{' && read_braced_escape(esc, text, length, &brace, &braced)) {
            *at = static_cast<u32>(brace);
            return braced;
        }
        switch (esc) {
            case 'n': value = '\n'; break;
            case 't': value = '\t'; break;
            case 'r': value = '\r'; break;
            case 'a': value = 7; break;
            case 'b': value = 8; break;
            case 'f': value = 12; break;
            case 'v': value = 11; break;
            case 'e':
            case 'E':
                value = 27;
                break;
            case 'x': {
                value = 0;
                while (i < length && digit_value(text[i]) < 16) value = value * 16 + static_cast<u64>(digit_value(text[i++]));
                break;
            }
            case 'u':
            case 'U': {
                u32 digits = esc == 'u' ? 4 : 8;
                value = 0;
                for (u32 k = 0; k < digits && i < length && digit_value(text[i]) < 16; ++k) {
                    value = value * 16 + static_cast<u64>(digit_value(text[i++]));
                }
                break;
            }
            default:
                if (esc >= '0' && esc <= '7') {
                    value = static_cast<u64>(esc - '0');
                    for (u32 k = 0; k < 2 && i < length && text[i] >= '0' && text[i] <= '7'; ++k) {
                        value = value * 8 + static_cast<u64>(text[i++] - '0');
                    }
                } else {
                    value = static_cast<u8>(esc);  // \\ \' \" \? and anything unknown: itself
                }
                break;
        }
    } else if (c >= 0xC0) {
        // A UTF-8 sequence: the code point.
        u32 extra = c >= 0xF0 ? 3 : c >= 0xE0 ? 2 : 1;
        value = c & (0x3Fu >> extra);
        for (u32 k = 0; k < extra && i < length && (static_cast<u8>(text[i]) & 0xC0) == 0x80; ++k) {
            value = (value << 6) | (static_cast<u8>(text[i++]) & 0x3F);
        }
    }
    *at = i;
    return value;
}

Value parse_char(Expr* e) {
    char text[64];
    u32 length = spelling_of(e, text, sizeof(text));
    Tok kind = e->tok.kind;
    u32 at = 0;
    while (at < length && text[at] != '\'') ++at;  // the prefix
    ++at;
    Value value = {};
    u32 count = 0;
    u64 single = 0;
    while (at < length && text[at] != '\'') {
        single = read_char(text, length, &at);
        value.bits = (value.bits << 8) | (single & 0xFF);
        ++count;
    }
    if (count == 0) {
        fail(e, "empty character constant");
        return value;
    }
    if (kind == Tok::CharConstant || (kind == Tok::Utf8CharConstant && pp_before_cxx20(e->pp->options))) {  // (u8'x' is a char before C++20)
        if (count == 1) {
            value.bits = static_cast<u64>(static_cast<i64>(static_cast<i8>(single)));  // char is signed
        } else {
            value.bits = static_cast<u64>(static_cast<i64>(static_cast<i32>(value.bits)));  // multi-character: an int
        }
    } else if (kind == Tok::WideCharConstant || kind == Tok::Utf16CharConstant) {
        value.bits = single & 0xFFFF;  // wchar_t is 16 bits and unsigned on Windows
        value.is_unsigned = true;
    } else if (kind == Tok::Utf8CharConstant) {
        value.bits = single & 0xFF;
        value.is_unsigned = true;
    } else {
        value.bits = single & 0xFFFFFFFFull;
        value.is_unsigned = true;
    }
    return value;
}

Value parse_binary(Expr* e, int min_precedence, bool evaluate);

Value parse_unary(Expr* e, bool evaluate) {
    PpToken t = e->tok;
    switch (t.kind) {
        case Tok::Identifier: {
            Value value = {};
            if (t.ident == kPpName_defined) {
                // defined X  or  defined ( X ): the name is not macro expanded.
                pp_lex(e->pp, &e->tok, false);
                bool paren = e->tok.kind == Tok::LParen;
                if (paren) pp_lex(e->pp, &e->tok, false);
                if (e->tok.kind != Tok::Identifier) {
                    fail(e, "macro name must be an identifier");
                    return value;
                }
                value.bits = pp_is_macro(e->pp, e->tok.ident) ? 1 : 0;
                if (paren) {
                    pp_lex(e->pp, &e->tok, false);
                    if (e->tok.kind != Tok::RParen) {
                        fail(e, "missing ')' after 'defined'");
                        return value;
                    }
                }
                advance(e);
                return value;
            }
            if (evaluate && t.ident != kPpName_true_ && t.ident != kPpName_false_) pp_warn_undef(e->pp, t.ident);
            // true is 1 (in C++, and in C from C23 on, which has the word); every other identifier left after expansion is 0.
            value.bits = t.ident == kPpName_true_ && (!e->pp->options.lang_c || pp_is_c23(e->pp->options)) ? 1 : 0;
            advance(e);
            return value;
        }
        case Tok::Number: {
            Value value = parse_number(e);
            advance(e);
            return value;
        }
        case Tok::CharConstant:
        case Tok::WideCharConstant:
        case Tok::Utf8CharConstant:
        case Tok::Utf16CharConstant:
        case Tok::Utf32CharConstant: {
            Value value = parse_char(e);
            advance(e);
            return value;
        }
        case Tok::LParen: {
            advance(e);
            Value value = parse_binary(e, 1, evaluate);
            if (e->tok.kind != Tok::RParen) {
                fail(e, "expected ')' in preprocessor expression");
                return value;
            }
            advance(e);
            return value;
        }
        case Tok::Plus:
            advance(e);
            return parse_unary(e, evaluate);
        case Tok::Minus: {
            advance(e);
            Value value = parse_unary(e, evaluate);
            value.bits = 0 - value.bits;
            return value;
        }
        case Tok::Tilde: {
            advance(e);
            Value value = parse_unary(e, evaluate);
            value.bits = ~value.bits;
            return value;
        }
        case Tok::Exclaim: {
            advance(e);
            Value value = parse_unary(e, evaluate);
            value.bits = value.bits == 0 ? 1 : 0;
            value.is_unsigned = false;
            return value;
        }
        default:
            fail(e, t.kind == Tok::Eod ? "expected value in expression" : "invalid token at start of a preprocessor expression");
            return Value{};
    }
}

// clang's precedence levels; 0 for a token that is not a binary operator.
int precedence(Tok kind) {
    switch (kind) {
        case Tok::Comma: return 1;
        case Tok::Question: return 3;
        case Tok::PipePipe: return 4;
        case Tok::AmpAmp: return 5;
        case Tok::Pipe: return 6;
        case Tok::Caret: return 7;
        case Tok::Amp: return 8;
        case Tok::EqualEqual:
        case Tok::ExclaimEqual: return 9;
        case Tok::Less:
        case Tok::Greater:
        case Tok::LessEqual:
        case Tok::GreaterEqual: return 10;
        case Tok::LessLess:
        case Tok::GreaterGreater: return 12;
        case Tok::Plus:
        case Tok::Minus: return 13;
        case Tok::Star:
        case Tok::Slash:
        case Tok::Percent: return 14;
        default: return 0;
    }
}

Value parse_binary(Expr* e, int min_precedence, bool evaluate) {
    Value lhs = parse_unary(e, evaluate);
    for (;;) {
        if (e->failed) return lhs;
        Tok op = e->tok.kind;
        int prec = precedence(op);
        if (prec == 0 || prec < min_precedence) return lhs;
        advance(e);

        if (op == Tok::Question) {
            bool condition = lhs.bits != 0;
            Value yes = parse_binary(e, 1, evaluate && condition);
            if (e->tok.kind != Tok::Colon) {
                fail(e, "expected ':' in preprocessor expression");
                return lhs;
            }
            advance(e);
            Value no = parse_binary(e, 3, evaluate && !condition);  // right associative
            lhs.bits = condition ? yes.bits : no.bits;
            lhs.is_unsigned = yes.is_unsigned || no.is_unsigned;
            continue;
        }

        bool rhs_evaluated = evaluate;
        if (op == Tok::AmpAmp && lhs.bits == 0) rhs_evaluated = false;
        if (op == Tok::PipePipe && lhs.bits != 0) rhs_evaluated = false;
        Value rhs = parse_binary(e, prec + 1, rhs_evaluated);
        if (e->failed) return lhs;

        bool either_unsigned = lhs.is_unsigned || rhs.is_unsigned;
        i64 sl = static_cast<i64>(lhs.bits);
        i64 sr = static_cast<i64>(rhs.bits);
        Value result = {};
        result.is_unsigned = either_unsigned;
        switch (op) {
            case Tok::Star: result.bits = lhs.bits * rhs.bits; break;
            case Tok::Slash:
            case Tok::Percent:
                if (rhs.bits == 0) {
                    if (rhs_evaluated) fail(e, "division by zero in preprocessor expression");
                } else if (either_unsigned) {
                    result.bits = op == Tok::Slash ? lhs.bits / rhs.bits : lhs.bits % rhs.bits;
                } else if (sr == -1) {
                    result.bits = op == Tok::Slash ? 0 - lhs.bits : 0;  // avoids INT64_MIN / -1
                } else {
                    result.bits = static_cast<u64>(op == Tok::Slash ? sl / sr : sl % sr);
                }
                break;
            case Tok::Plus: result.bits = lhs.bits + rhs.bits; break;
            case Tok::Minus: result.bits = lhs.bits - rhs.bits; break;
            case Tok::LessLess:
            case Tok::GreaterGreater: {
                // The result has the left operand's type; a negative count shifts the other way.
                result.is_unsigned = lhs.is_unsigned;
                bool left = op == Tok::LessLess;
                u64 amount = rhs.bits;
                if (!rhs.is_unsigned && sr < 0) {
                    left = !left;
                    amount = 0 - rhs.bits;
                }
                if (left) {
                    result.bits = amount >= 64 ? 0 : lhs.bits << amount;
                } else if (lhs.is_unsigned) {
                    result.bits = amount >= 64 ? 0 : lhs.bits >> amount;
                } else {
                    result.bits = static_cast<u64>(sl >> (amount >= 64 ? 63 : amount));
                }
                break;
            }
            case Tok::Less: result.bits = either_unsigned ? lhs.bits < rhs.bits : sl < sr; result.is_unsigned = false; break;
            case Tok::Greater: result.bits = either_unsigned ? lhs.bits > rhs.bits : sl > sr; result.is_unsigned = false; break;
            case Tok::LessEqual: result.bits = either_unsigned ? lhs.bits <= rhs.bits : sl <= sr; result.is_unsigned = false; break;
            case Tok::GreaterEqual: result.bits = either_unsigned ? lhs.bits >= rhs.bits : sl >= sr; result.is_unsigned = false; break;
            case Tok::EqualEqual: result.bits = lhs.bits == rhs.bits; result.is_unsigned = false; break;
            case Tok::ExclaimEqual: result.bits = lhs.bits != rhs.bits; result.is_unsigned = false; break;
            case Tok::Amp: result.bits = lhs.bits & rhs.bits; break;
            case Tok::Caret: result.bits = lhs.bits ^ rhs.bits; break;
            case Tok::Pipe: result.bits = lhs.bits | rhs.bits; break;
            case Tok::AmpAmp: result.bits = lhs.bits != 0 && rhs.bits != 0; result.is_unsigned = false; break;
            case Tok::PipePipe: result.bits = lhs.bits != 0 || rhs.bits != 0; result.is_unsigned = false; break;
            case Tok::Comma: result = rhs; break;
            default: break;
        }
        lhs = result;
    }
}

}  // namespace

bool pp_eval_condition(Pp* pp) {
    Expr e = {};
    e.pp = pp;
    ++pp->in_condition;
    advance(&e);
    Value value = parse_binary(&e, 1, true);
    if (!e.failed && e.tok.kind != Tok::Eod) fail(&e, "token is not a valid binary operator in a preprocessor expression");
    --pp->in_condition;
    return !e.failed && value.bits != 0;
}

bool pp_eval_integer(Pp* pp, u64* value, bool* negative) {
    Expr e = {};
    e.pp = pp;
    advance(&e);
    if (e.tok.kind == Tok::Eod) fail(&e, "expected an integer constant expression");
    Value result = parse_binary(&e, 1, true);
    if (!e.failed && e.tok.kind != Tok::Eod) fail(&e, "token is not a valid binary operator in a preprocessor expression");
    *value = result.bits;
    *negative = !result.is_unsigned && static_cast<i64>(result.bits) < 0;
    return !e.failed;
}

}  // namespace uc
