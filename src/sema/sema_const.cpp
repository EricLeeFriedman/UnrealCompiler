// Integer constant expressions: array bounds, enumerator values, bit-field widths.
//
// Evaluates the syntax tree the parser built, with the usual arithmetic conversions of the
// integer types of x64 Windows (int and long are 32 bits). What it cannot evaluate (a call of a
// constexpr function, a template parameter) fails, and the type that needed it is Unresolved.
#include "sema/sema_internal.h"

namespace uc {

namespace {

Value make_value(u64 bits, u8 width, bool is_unsigned) {
    Value v = {};
    v.width = width;
    v.is_unsigned = is_unsigned;
    v.bits = width == 64 ? bits : (bits & 0xFFFFFFFFull);
    return v;
}

Value int_value(i64 x) { return make_value(static_cast<u64>(x), 32, false); }

// The value with the width and sign the usual arithmetic conversions give `a` and `b`.
void common(Value* a, Value* b) {
    u8 width = max_of(a->width, b->width);
    bool is_unsigned = false;
    if (a->width == b->width) {
        is_unsigned = a->is_unsigned || b->is_unsigned;
    } else {
        is_unsigned = a->width > b->width ? a->is_unsigned : b->is_unsigned;
    }
    // Widening keeps the value: sign-extend a signed 32-bit value.
    if (a->width < width) a->bits = a->is_unsigned ? a->bits : static_cast<u64>(value_signed(*a));
    if (b->width < width) b->bits = b->is_unsigned ? b->bits : static_cast<u64>(value_signed(*b));
    *a = make_value(a->bits, width, is_unsigned);
    *b = make_value(b->bits, width, is_unsigned);
}

i64 as_signed(Value v) { return value_signed(v); }

bool is_true(Value v) { return v.bits != 0; }

// An integer literal: its value and type (int, long long or their unsigned forms; long is
// 32 bits here, as int is).
bool eval_number(Sema* s, u32 tok, Value* out) {
    Str text = pp_spelling(s->p->pp, &s->p->arena, tok_at(s, tok));
    u64 i = 0;
    u32 base = 10;
    if (text.len > 2 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) {
        base = 16;
        i = 2;
    } else if (text.len > 2 && text.data[0] == '0' && (text.data[1] == 'b' || text.data[1] == 'B')) {
        base = 2;
        i = 2;
    } else if (text.len > 1 && text.data[0] == '0') {
        base = 8;
        i = 1;
    }
    u64 value = 0;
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
        if (digit >= base) return false;
        value = value * base + digit;
    }
    bool is_unsigned = false;
    u32 longs = 0;
    for (; i < text.len; ++i) {
        char c = text.data[i];
        if (c == 'u' || c == 'U') {
            is_unsigned = true;
        } else if (c == 'l' || c == 'L') {
            ++longs;
        } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '6' && text.data[i + 2] == '4') {
            longs = 2;
            i += 2;
        } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '3' && text.data[i + 2] == '2') {
            i += 2;
        } else if (c == 'z' || c == 'Z') {
            longs = 2;
        } else {
            return false;  // a floating literal or a user-defined one
        }
    }
    bool wide = longs >= 2;
    if (!wide) {
        if (is_unsigned) {
            wide = value > 0xFFFFFFFFull;
        } else if (base == 10) {
            wide = value > 0x7FFFFFFFull;
        } else if (value > 0x7FFFFFFFull) {
            if (value <= 0xFFFFFFFFull) {
                is_unsigned = true;
            } else {
                wide = true;
            }
        }
    }
    if (wide && !is_unsigned && value > 0x7FFFFFFFFFFFFFFFull) is_unsigned = true;
    *out = make_value(value, wide ? 64 : 32, is_unsigned);
    return true;
}

bool eval_char(Sema* s, u32 tok, Value* out) {
    const PpToken& t = tok_at(s, tok);
    Str text = pp_spelling(s->p->pp, &s->p->arena, t);
    u64 i = 0;
    while (i < text.len && text.data[i] != '\'') ++i;
    if (i + 2 > text.len) return false;
    bool narrow = t.kind == Tok::CharConstant || t.kind == Tok::Utf8CharConstant;
    ++i;
    u64 value = 0;
    char c = text.data[i];
    if (c != '\\') {
        value = static_cast<u8>(c);
        if (narrow && value >= 0x80) value = static_cast<u64>(static_cast<i64>(static_cast<i8>(value)));
    } else {
        ++i;
        if (i >= text.len) return false;
        c = text.data[i];
        switch (c) {
            case 'n': value = '\n'; break;
            case 't': value = '\t'; break;
            case 'r': value = '\r'; break;
            case '0': case '1': case '2': case '3': case '4': case '5': case '6': case '7':
                for (u32 n = 0; n < 3 && i < text.len && text.data[i] >= '0' && text.data[i] <= '7'; ++n, ++i) value = value * 8 + (text.data[i] - '0');
                break;
            case 'x':
                for (++i; i < text.len; ++i) {
                    char h = text.data[i];
                    u32 d = h >= '0' && h <= '9' ? h - '0' : h >= 'a' && h <= 'f' ? h - 'a' + 10 : h >= 'A' && h <= 'F' ? h - 'A' + 10 : 99;
                    if (d == 99) break;
                    value = value * 16 + d;
                }
                break;
            case 'a': value = 7; break;
            case 'b': value = 8; break;
            case 'f': value = 12; break;
            case 'v': value = 11; break;
            default: value = static_cast<u8>(c); break;
        }
        if (narrow && value >= 0x80 && value < 0x100) value = static_cast<u64>(static_cast<i64>(static_cast<i8>(value)));
    }
    *out = make_value(value, 32, t.kind == Tok::Utf32CharConstant);
    return true;
}

// The value an integer of type `t` would hold: the type's width and sign, then promoted.
Value convert_to(const Sema* s, Value v, QualType t, bool* ok) {
    const Type& c = canonical_type(s, t);
    Builtin b = Builtin::None;
    if (c.kind == TypeKind::Builtin) {
        b = c.builtin;
    } else if (c.kind == TypeKind::Enum) {
        *ok = true;
        return v;  // the enum's own type: its value stays as it is
    } else {
        *ok = false;
        return v;
    }
    if (!builtin_is_integer(b)) {
        *ok = false;
        return v;
    }
    *ok = true;
    if (b == Builtin::Bool) return int_value(v.bits != 0 ? 1 : 0);
    u32 size = builtin_size(b);
    bool is_signed = builtin_is_signed(b);
    u64 bits = v.bits;
    if (size < 8) {
        u64 mask = (1ull << (size * 8)) - 1;
        bits &= mask;
        if (is_signed && (bits >> (size * 8 - 1)) & 1) bits |= ~mask;
    }
    if (size <= 4) {
        // Promoted to int, unless it is a 32-bit unsigned type.
        bool is_unsigned = size == 4 && !is_signed;
        return make_value(bits, 32, is_unsigned);
    }
    return make_value(bits, 64, !is_signed);
}

bool enumerator_value(Sema* s, u32 decl, Value* out);

bool eval(Sema* s, u32 node, Value* out, u32 depth);

// The type of an expression, as far as sizeof needs it: names, subscripts, dereferences.
QualType expression_type(Sema* s, u32 node, u32 depth) {
    if (node == 0 || depth > 64) return 0;
    const Node& n = s->p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Paren: return expression_type(s, n.first, depth + 1);
        case NodeKind::Name: {
            if (n.ref == 0) return 0;
            DeclKind kind = s->p->decls.data[n.ref].kind;
            if (kind != DeclKind::Var && kind != DeclKind::Field) return 0;
            return sema_decl_type(s, n.ref);
        }
        case NodeKind::Subscript:
        case NodeKind::Unary: {
            if (n.kind == NodeKind::Unary && n.op != static_cast<u16>(Tok::Star)) return 0;
            QualType inner = expression_type(s, n.first, depth + 1);
            if (inner == 0) return 0;
            const Type& c = canonical_type(s, inner);
            if (c.kind == TypeKind::Array || c.kind == TypeKind::Pointer) return c.a;
            return 0;
        }
        default: return 0;
    }
}

bool eval(Sema* s, u32 node, Value* out, u32 depth) {
    if (node == 0 || depth > 256) return false;
    const Node& n = s->p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: return eval_number(s, n.tok, out);
        case NodeKind::Char: return eval_char(s, n.tok, out);
        case NodeKind::Bool:
            *out = int_value(kw_at(s, n.tok) == Kw::true_ ? 1 : 0);
            return true;
        case NodeKind::Paren: return eval(s, n.first, out, depth + 1);
        case NodeKind::Unary: {
            Value v = {};
            if (!eval(s, n.first, &v, depth + 1)) return false;
            switch (static_cast<Tok>(n.op)) {
                case Tok::Plus: *out = v; return true;
                case Tok::Minus: *out = make_value(0 - v.bits, v.width, v.is_unsigned); return true;
                case Tok::Tilde: *out = make_value(~v.bits, v.width, v.is_unsigned); return true;
                case Tok::Exclaim: *out = int_value(is_true(v) ? 0 : 1); return true;
                default: return false;
            }
        }
        case NodeKind::Binary: {
            Tok op = static_cast<Tok>(n.op);
            Value a = {};
            if (!eval(s, n.first, &a, depth + 1)) return false;
            u32 right = s->p->nodes.data[n.first].next;
            if (op == Tok::AmpAmp && !is_true(a)) {
                *out = int_value(0);
                return true;
            }
            if (op == Tok::PipePipe && is_true(a)) {
                *out = int_value(1);
                return true;
            }
            Value b = {};
            if (!eval(s, right, &b, depth + 1)) return false;
            if (op == Tok::AmpAmp || op == Tok::PipePipe) {
                *out = int_value(is_true(b) ? 1 : 0);
                return true;
            }
            if (op == Tok::LessLess || op == Tok::GreaterGreater) {
                u64 shift = b.bits;
                if (shift >= a.width) return false;
                if (op == Tok::LessLess) {
                    *out = make_value(a.bits << shift, a.width, a.is_unsigned);
                } else if (a.is_unsigned) {
                    *out = make_value(a.bits >> shift, a.width, true);
                } else {
                    *out = make_value(static_cast<u64>(as_signed(a) >> shift), a.width, false);
                }
                return true;
            }
            common(&a, &b);
            bool u = a.is_unsigned;
            switch (op) {
                case Tok::Plus: *out = make_value(a.bits + b.bits, a.width, u); return true;
                case Tok::Minus: *out = make_value(a.bits - b.bits, a.width, u); return true;
                case Tok::Star: *out = make_value(a.bits * b.bits, a.width, u); return true;
                case Tok::Slash:
                case Tok::Percent: {
                    if (b.bits == 0) return false;
                    u64 r = 0;
                    if (u) {
                        r = op == Tok::Slash ? a.bits / b.bits : a.bits % b.bits;
                    } else {
                        i64 x = as_signed(a);
                        i64 y = as_signed(b);
                        if (y == -1) {
                            r = op == Tok::Slash ? 0 - static_cast<u64>(x) : 0;
                        } else {
                            r = static_cast<u64>(op == Tok::Slash ? x / y : x % y);
                        }
                    }
                    *out = make_value(r, a.width, u);
                    return true;
                }
                case Tok::Amp: *out = make_value(a.bits & b.bits, a.width, u); return true;
                case Tok::Pipe: *out = make_value(a.bits | b.bits, a.width, u); return true;
                case Tok::Caret: *out = make_value(a.bits ^ b.bits, a.width, u); return true;
                case Tok::EqualEqual: *out = int_value(a.bits == b.bits); return true;
                case Tok::ExclaimEqual: *out = int_value(a.bits != b.bits); return true;
                case Tok::Less: *out = int_value(u ? a.bits < b.bits : as_signed(a) < as_signed(b)); return true;
                case Tok::Greater: *out = int_value(u ? a.bits > b.bits : as_signed(a) > as_signed(b)); return true;
                case Tok::LessEqual: *out = int_value(u ? a.bits <= b.bits : as_signed(a) <= as_signed(b)); return true;
                case Tok::GreaterEqual: *out = int_value(u ? a.bits >= b.bits : as_signed(a) >= as_signed(b)); return true;
                default: return false;
            }
        }
        case NodeKind::Conditional: {
            Value c = {};
            if (!eval(s, n.first, &c, depth + 1)) return false;
            u32 yes = s->p->nodes.data[n.first].next;
            u32 no = yes != 0 ? s->p->nodes.data[yes].next : 0;
            Value a = {};
            Value b = {};
            if (!eval(s, yes, &a, depth + 1) || !eval(s, no, &b, depth + 1)) return false;
            common(&a, &b);
            *out = is_true(c) ? a : b;
            return true;
        }
        case NodeKind::Comma: {
            u32 last = n.last;
            return eval(s, last, out, depth + 1);
        }
        case NodeKind::Name: {
            u32 decl = n.ref;
            if (decl == 0) return false;
            const Decl& d = s->p->decls.data[decl];
            if (d.kind == DeclKind::Enumerator) return enumerator_value(s, decl, out);
            if (d.kind == DeclKind::UsingDecl && d.target != 0 && s->p->decls.data[d.target].kind == DeclKind::Enumerator) {
                return enumerator_value(s, d.target, out);
            }
            if (d.kind != DeclKind::Var || d.init == 0) return false;
            DeclInfo* info = info_of(s, decl);
            if (info->state & kInfoValueBusy) return false;
            QualType type = sema_decl_type(s, decl);
            if (type == 0 || !(qt_quals(canonical(s, type)) & kQualConst)) {
                // constexpr makes it const too.
                const DeclSyntax* syntax = syntax_or_null(s, decl);
                bool is_constexpr = false;
                for (u32 t = syntax != nullptr ? syntax->spec_first : 0; syntax != nullptr && t < syntax->spec_end; ++t) {
                    if (kw_at(s, t) == Kw::constexpr_) is_constexpr = true;
                }
                if (!is_constexpr) return false;
            }
            info->state |= kInfoValueBusy;
            u32 init = d.init;
            const Node& in = s->p->nodes.data[init];
            if ((in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) && in.first != 0 && in.first == in.last) init = in.first;
            Value v = {};
            bool ok = eval(s, init, &v, depth + 1);
            info = info_of(s, decl);
            info->state = static_cast<u8>(info->state & ~kInfoValueBusy);
            if (!ok) return false;
            bool converted = false;
            *out = convert_to(s, v, type, &converted);
            return converted;
        }
        case NodeKind::Sizeof:
        case NodeKind::Alignof: {
            u32 child = n.first;
            if (child == 0) return false;
            const Node& c = s->p->nodes.data[child];
            QualType type = c.kind == NodeKind::Type ? read_type_id(s, c.tok, c.extra) : expression_type(s, child, depth + 1);
            if (type == 0) return false;
            // sizeof of a reference is the size of what it refers to.
            const Type& canon = canonical_type(s, type);
            if (canon.kind == TypeKind::LValueRef || canon.kind == TypeKind::RValueRef) type = canon.a;
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            if (!sema_size_align(s, type, &size, &align, &why)) return false;
            *out = make_value(n.kind == NodeKind::Sizeof ? size : align, 64, true);
            return true;
        }
        case NodeKind::NamedCast:
        case NodeKind::CStyleCast:
        case NodeKind::Construct: {
            u32 type_node = n.first;
            if (type_node == 0 || s->p->nodes.data[type_node].kind != NodeKind::Type) return false;
            u32 operand = s->p->nodes.data[type_node].next;
            if (operand == 0) return false;
            const Node& tn = s->p->nodes.data[type_node];
            QualType type = read_type_id(s, tn.tok, tn.extra);
            if (type == 0) return false;
            Value v = {};
            if (!eval(s, operand, &v, depth + 1)) return false;
            bool ok = false;
            *out = convert_to(s, v, type, &ok);
            return ok;
        }
        case NodeKind::InitList: {
            if (n.first != 0 && n.first == n.last) return eval(s, n.first, out, depth + 1);
            return false;
        }
        default: return false;
    }
}

bool enumerator_value(Sema* s, u32 decl, Value* out) {
    DeclInfo* info = info_of(s, decl);
    const Parser* p = s->p;
    u32 parent = p->decls.data[decl].parent;
    QualType under = parent != 0 && p->decls.data[parent].kind == DeclKind::Enum ? sema_decl_type(s, parent) : type_builtin(s, Builtin::Int);
    if (!(info->state & kInfoValueDone)) {
        if (info->state & kInfoValueBusy) return false;
        // The enumerators of the enum, in order, up to this one.
        Value previous = {};
        bool have_previous = false;
        for (u32 one = parent != 0 ? p->decls.data[parent].first_child : decl; one != 0; one = p->decls.data[one].next) {
            if (p->decls.data[one].kind != DeclKind::Enumerator) continue;
            DeclInfo* oi = info_of(s, one);
            Value v = {};
            if (oi->state & kInfoValueDone) {
                v = make_value(oi->value, 64, false);
            } else {
                oi->state |= kInfoValueBusy;
                u32 init = p->decls.data[one].init;
                bool ok = true;
                if (init != 0) {
                    ok = eval(s, init, &v, 1);
                    if (ok) v.bits = v.is_unsigned || v.width == 64 ? v.bits : static_cast<u64>(value_signed(v));
                } else if (have_previous) {
                    v = make_value(previous.bits + 1, 64, false);
                } else {
                    v = make_value(0, 64, false);
                }
                oi = info_of(s, one);
                oi->state = static_cast<u8>(oi->state & ~kInfoValueBusy);
                if (!ok) return false;
                oi->value = v.bits;
                oi->state |= kInfoValueDone;
            }
            previous = make_value(oi->value, 64, false);
            have_previous = true;
            if (one == decl) break;
        }
        info = info_of(s, decl);
        if (!(info->state & kInfoValueDone)) return false;
    }
    bool ok = false;
    Value v = make_value(info->value, 64, false);
    *out = convert_to(s, v, under, &ok);
    return ok;
}

}  // namespace

bool eval_node(Sema* s, u32 node, Value* out) { return eval(s, node, out, 0); }

Value value_convert(const Sema* s, Value v, QualType to) {
    bool ok = false;
    return convert_to(s, v, to, &ok);
}

}  // namespace uc
