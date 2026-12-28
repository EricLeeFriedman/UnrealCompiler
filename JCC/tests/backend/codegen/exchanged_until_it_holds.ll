; Loops that change a number in memory with a compare-exchange until nobody else has changed it in between: what they found stays in
; rax, where the instruction wants it and leaves it. Of all four widths, with another exchange or a division in the loop, with the
; number wanted after it, and when something else is expected than what is kept.
; bytes 1: 85c074108d4801f0410fb10975f2
target triple = "x86_64-pc-windows-msvc"

@a = global i32 5
@b = global i64 7
@w = global i16 -3
@c = global i8 100
@z = global i32 0

define i1 @add_unless_zero(ptr %p) noinline {
entry:
  %q = getelementptr i8, ptr %p, i64 0
  %at = freeze ptr %q
  %v = load atomic i32, ptr %at monotonic, align 4
  br label %head
head:
  %n = phi i32 [ %v, %entry ], [ %old, %body ]
  %none = icmp eq i32 %n, 0
  br i1 %none, label %no, label %body
body:
  %m = add i32 %n, 1
  %r = cmpxchg ptr %at, i32 %n, i32 %m seq_cst seq_cst, align 4
  %old = extractvalue { i32, i1 } %r, 0
  %ok = extractvalue { i32, i1 } %r, 1
  br i1 %ok, label %yes, label %head
yes:
  ret i1 true
no:
  ret i1 false
}

; What was there is wanted after the loop, and the new number needs a division.
define i64 @divide(ptr %p, i64 %by) noinline {
entry:
  %v = load atomic i64, ptr %p monotonic, align 8
  br label %head
head:
  %n = phi i64 [ %v, %entry ], [ %old, %head ]
  %big = mul i64 %n, 100
  %m = udiv i64 %big, %by
  %r = cmpxchg weak ptr %p, i64 %n, i64 %m seq_cst seq_cst, align 8
  %old = extractvalue { i64, i1 } %r, 0
  %ok = extractvalue { i64, i1 } %r, 1
  br i1 %ok, label %done, label %head
done:
  %s = add i64 %n, %m
  ret i64 %s
}

define i16 @shorter(ptr %p, i16 %x) noinline {
entry:
  %v = load atomic i16, ptr %p monotonic, align 2
  br label %head
head:
  %n = phi i16 [ %v, %entry ], [ %old, %head ]
  %m = xor i16 %n, %x
  %r = cmpxchg ptr %p, i16 %n, i16 %m seq_cst seq_cst, align 2
  %old = extractvalue { i16, i1 } %r, 0
  %ok = extractvalue { i16, i1 } %r, 1
  br i1 %ok, label %done, label %head
done:
  ret i16 %old
}

; Two in one round.
define i32 @both(ptr %p, ptr %q) noinline {
entry:
  %v = load atomic i8, ptr %p monotonic, align 1
  %u = load atomic i32, ptr %q monotonic, align 4
  br label %head
head:
  %n = phi i8 [ %v, %entry ], [ %old, %head ]
  %k = phi i32 [ %u, %entry ], [ %old2, %head ]
  %m = add i8 %n, 50
  %r = cmpxchg ptr %p, i8 %n, i8 %m seq_cst seq_cst, align 1
  %old = extractvalue { i8, i1 } %r, 0
  %ok = extractvalue { i8, i1 } %r, 1
  %m2 = add i32 %k, 7
  %r2 = cmpxchg ptr %q, i32 %k, i32 %m2 seq_cst seq_cst, align 4
  %old2 = extractvalue { i32, i1 } %r2, 0
  %ok2 = extractvalue { i32, i1 } %r2, 1
  %all = and i1 %ok, %ok2
  br i1 %all, label %done, label %head
done:
  %w = zext i8 %n to i32
  %s = add i32 %w, %old2
  ret i32 %s
}

; It expects zero, and what is found is counted: the first rounds do not succeed.
define i32 @until_free(ptr %p) noinline {
entry:
  br label %head
head:
  %sum = phi i32 [ 0, %entry ], [ %more, %again ]
  %last = phi i32 [ 9, %entry ], [ %old, %again ]
  %r = cmpxchg ptr %p, i32 0, i32 %last seq_cst seq_cst, align 4
  %old = extractvalue { i32, i1 } %r, 0
  %ok = extractvalue { i32, i1 } %r, 1
  %more = add i32 %sum, %old
  br i1 %ok, label %done, label %again
again:
  %less = sub i32 %old, 1
  store atomic i32 %less, ptr %p seq_cst, align 4
  br label %head
done:
  %t = mul i32 %last, 1000
  %s = add i32 %t, %sum
  ret i32 %s
}

define i32 @main() {
  %a1 = call i1 @add_unless_zero(ptr @a)
  %a2 = call i1 @add_unless_zero(ptr @z)
  %a3 = load i32, ptr @a
  %x1 = select i1 %a1, i32 0, i32 1
  %x2 = select i1 %a2, i32 1, i32 %x1
  %e3 = icmp eq i32 %a3, 6
  %x3 = select i1 %e3, i32 %x2, i32 2
  %d = call i64 @divide(ptr @b, i64 10)
  %e4 = icmp eq i64 %d, 77
  %x4 = select i1 %e4, i32 %x3, i32 3
  %h = call i16 @shorter(ptr @w, i16 5)
  %h1 = load i16, ptr @w
  %e5 = icmp eq i16 %h, -3
  %x5 = select i1 %e5, i32 %x4, i32 4
  %e6 = icmp eq i16 %h1, -8
  %x6 = select i1 %e6, i32 %x5, i32 5
  %o = call i32 @both(ptr @c, ptr @a)
  %c1 = load i8, ptr @c
  %a4 = load i32, ptr @a
  %e7 = icmp eq i32 %o, 106
  %x7 = select i1 %e7, i32 %x6, i32 6
  %e8 = icmp eq i8 %c1, -106
  %x8 = select i1 %e8, i32 %x7, i32 7
  %e9 = icmp eq i32 %a4, 13
  %x9 = select i1 %e9, i32 %x8, i32 8
  store i32 3, ptr @a
  %u = call i32 @until_free(ptr @a)
  %a5 = load i32, ptr @a
  %e10 = icmp eq i32 %u, 1006
  %x10 = select i1 %e10, i32 %x9, i32 9
  %e11 = icmp eq i32 %a5, 1
  %x11 = select i1 %e11, i32 %x10, i32 10
  ret i32 %x11
}
