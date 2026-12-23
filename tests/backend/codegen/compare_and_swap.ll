; What a compare-and-swap found and whether it wrote, used one without the other, both, later, and not at all; and
; atomic changes of memory whose old value nobody asks for.
target triple = "x86_64-pc-windows-msvc"
define i64 @both.8(ptr %p, i8 %e, i8 %d) noinline {
  %x = cmpxchg ptr %p, i8 %e, i8 %d seq_cst seq_cst
  %v = extractvalue { i8, i1 } %x, 0
  %f = extractvalue { i8, i1 } %x, 1
  %a = zext i8 %v to i64
  %b = zext i1 %f to i64
  %c = mul i64 %a, 3
  %r = add i64 %c, %b
  ret i64 %r
}
define i1 @flag.8(ptr %p, i8 %e, i8 %d) noinline {
  %x = cmpxchg weak ptr %p, i8 %e, i8 %d acquire monotonic
  %f = extractvalue { i8, i1 } %x, 1
  ret i1 %f
}
define i8 @found.8(ptr %p, i8 %e, i8 %d) noinline {
  %x = cmpxchg ptr %p, i8 %e, i8 %d seq_cst seq_cst
  %f = extractvalue { i8, i1 } %x, 1
  %v = extractvalue { i8, i1 } %x, 0
  %r = select i1 %f, i8 %e, i8 %v
  ret i8 %r
}
define void @nothing.8(ptr %p, i8 %e, i8 %d) noinline {
  %x = cmpxchg ptr %p, i8 %e, i8 %d seq_cst seq_cst
  ret void
}
define i64 @later.8(ptr %p, i8 %e, i8 %d) noinline {
  %x = cmpxchg ptr %p, i8 %e, i8 %d seq_cst seq_cst
  %f = extractvalue { i8, i1 } %x, 1
  br i1 %f, label %yes, label %no
yes:
  ret i64 -1
no:
  %v = extractvalue { i8, i1 } %x, 0
  %a = sext i8 %v to i64
  ret i64 %a
}
define i8 @loop.8(ptr %p, i8 %by) noinline {
entry:
  %first = load atomic i8, ptr %p monotonic, align 1
  br label %again
again:
  %old = phi i8 [ %first, %entry ], [ %v, %again ]
  %new = add i8 %old, %by
  %x = cmpxchg weak ptr %p, i8 %old, i8 %new seq_cst seq_cst
  %v = extractvalue { i8, i1 } %x, 0
  %f = extractvalue { i8, i1 } %x, 1
  br i1 %f, label %done, label %again
done:
  ret i8 %new
}
define void @add.8(ptr %p, i8 %by) noinline {
  %x = atomicrmw add ptr %p, i8 %by seq_cst
  ret void
}
define i8 @add.old.8(ptr %p) noinline {
  %x = atomicrmw add ptr %p, i8 7 seq_cst
  ret i8 %x
}
define void @sub.8(ptr %p, i8 %by) noinline {
  %x = atomicrmw sub ptr %p, i8 %by seq_cst
  ret void
}
define i8 @sub.old.8(ptr %p) noinline {
  %x = atomicrmw sub ptr %p, i8 7 seq_cst
  ret i8 %x
}
define void @and.8(ptr %p, i8 %by) noinline {
  %x = atomicrmw and ptr %p, i8 %by seq_cst
  ret void
}
define i8 @and.old.8(ptr %p) noinline {
  %x = atomicrmw and ptr %p, i8 7 seq_cst
  ret i8 %x
}
define void @or.8(ptr %p, i8 %by) noinline {
  %x = atomicrmw or ptr %p, i8 %by seq_cst
  ret void
}
define i8 @or.old.8(ptr %p) noinline {
  %x = atomicrmw or ptr %p, i8 7 seq_cst
  ret i8 %x
}
define void @xor.8(ptr %p, i8 %by) noinline {
  %x = atomicrmw xor ptr %p, i8 %by seq_cst
  ret void
}
define i8 @xor.old.8(ptr %p) noinline {
  %x = atomicrmw xor ptr %p, i8 7 seq_cst
  ret i8 %x
}
define i64 @both.16(ptr %p, i16 %e, i16 %d) noinline {
  %x = cmpxchg ptr %p, i16 %e, i16 %d seq_cst seq_cst
  %v = extractvalue { i16, i1 } %x, 0
  %f = extractvalue { i16, i1 } %x, 1
  %a = zext i16 %v to i64
  %b = zext i1 %f to i64
  %c = mul i64 %a, 3
  %r = add i64 %c, %b
  ret i64 %r
}
define i1 @flag.16(ptr %p, i16 %e, i16 %d) noinline {
  %x = cmpxchg weak ptr %p, i16 %e, i16 %d acquire monotonic
  %f = extractvalue { i16, i1 } %x, 1
  ret i1 %f
}
define i16 @found.16(ptr %p, i16 %e, i16 %d) noinline {
  %x = cmpxchg ptr %p, i16 %e, i16 %d seq_cst seq_cst
  %f = extractvalue { i16, i1 } %x, 1
  %v = extractvalue { i16, i1 } %x, 0
  %r = select i1 %f, i16 %e, i16 %v
  ret i16 %r
}
define void @nothing.16(ptr %p, i16 %e, i16 %d) noinline {
  %x = cmpxchg ptr %p, i16 %e, i16 %d seq_cst seq_cst
  ret void
}
define i64 @later.16(ptr %p, i16 %e, i16 %d) noinline {
  %x = cmpxchg ptr %p, i16 %e, i16 %d seq_cst seq_cst
  %f = extractvalue { i16, i1 } %x, 1
  br i1 %f, label %yes, label %no
yes:
  ret i64 -1
no:
  %v = extractvalue { i16, i1 } %x, 0
  %a = sext i16 %v to i64
  ret i64 %a
}
define i16 @loop.16(ptr %p, i16 %by) noinline {
entry:
  %first = load atomic i16, ptr %p monotonic, align 2
  br label %again
again:
  %old = phi i16 [ %first, %entry ], [ %v, %again ]
  %new = add i16 %old, %by
  %x = cmpxchg weak ptr %p, i16 %old, i16 %new seq_cst seq_cst
  %v = extractvalue { i16, i1 } %x, 0
  %f = extractvalue { i16, i1 } %x, 1
  br i1 %f, label %done, label %again
done:
  ret i16 %new
}
define void @add.16(ptr %p, i16 %by) noinline {
  %x = atomicrmw add ptr %p, i16 %by seq_cst
  ret void
}
define i16 @add.old.16(ptr %p) noinline {
  %x = atomicrmw add ptr %p, i16 7 seq_cst
  ret i16 %x
}
define void @sub.16(ptr %p, i16 %by) noinline {
  %x = atomicrmw sub ptr %p, i16 %by seq_cst
  ret void
}
define i16 @sub.old.16(ptr %p) noinline {
  %x = atomicrmw sub ptr %p, i16 7 seq_cst
  ret i16 %x
}
define void @and.16(ptr %p, i16 %by) noinline {
  %x = atomicrmw and ptr %p, i16 %by seq_cst
  ret void
}
define i16 @and.old.16(ptr %p) noinline {
  %x = atomicrmw and ptr %p, i16 7 seq_cst
  ret i16 %x
}
define void @or.16(ptr %p, i16 %by) noinline {
  %x = atomicrmw or ptr %p, i16 %by seq_cst
  ret void
}
define i16 @or.old.16(ptr %p) noinline {
  %x = atomicrmw or ptr %p, i16 7 seq_cst
  ret i16 %x
}
define void @xor.16(ptr %p, i16 %by) noinline {
  %x = atomicrmw xor ptr %p, i16 %by seq_cst
  ret void
}
define i16 @xor.old.16(ptr %p) noinline {
  %x = atomicrmw xor ptr %p, i16 7 seq_cst
  ret i16 %x
}
define i64 @both.32(ptr %p, i32 %e, i32 %d) noinline {
  %x = cmpxchg ptr %p, i32 %e, i32 %d seq_cst seq_cst
  %v = extractvalue { i32, i1 } %x, 0
  %f = extractvalue { i32, i1 } %x, 1
  %a = zext i32 %v to i64
  %b = zext i1 %f to i64
  %c = mul i64 %a, 3
  %r = add i64 %c, %b
  ret i64 %r
}
define i1 @flag.32(ptr %p, i32 %e, i32 %d) noinline {
  %x = cmpxchg weak ptr %p, i32 %e, i32 %d acquire monotonic
  %f = extractvalue { i32, i1 } %x, 1
  ret i1 %f
}
define i32 @found.32(ptr %p, i32 %e, i32 %d) noinline {
  %x = cmpxchg ptr %p, i32 %e, i32 %d seq_cst seq_cst
  %f = extractvalue { i32, i1 } %x, 1
  %v = extractvalue { i32, i1 } %x, 0
  %r = select i1 %f, i32 %e, i32 %v
  ret i32 %r
}
define void @nothing.32(ptr %p, i32 %e, i32 %d) noinline {
  %x = cmpxchg ptr %p, i32 %e, i32 %d seq_cst seq_cst
  ret void
}
define i64 @later.32(ptr %p, i32 %e, i32 %d) noinline {
  %x = cmpxchg ptr %p, i32 %e, i32 %d seq_cst seq_cst
  %f = extractvalue { i32, i1 } %x, 1
  br i1 %f, label %yes, label %no
yes:
  ret i64 -1
no:
  %v = extractvalue { i32, i1 } %x, 0
  %a = sext i32 %v to i64
  ret i64 %a
}
define i32 @loop.32(ptr %p, i32 %by) noinline {
entry:
  %first = load atomic i32, ptr %p monotonic, align 4
  br label %again
again:
  %old = phi i32 [ %first, %entry ], [ %v, %again ]
  %new = add i32 %old, %by
  %x = cmpxchg weak ptr %p, i32 %old, i32 %new seq_cst seq_cst
  %v = extractvalue { i32, i1 } %x, 0
  %f = extractvalue { i32, i1 } %x, 1
  br i1 %f, label %done, label %again
done:
  ret i32 %new
}
define void @add.32(ptr %p, i32 %by) noinline {
  %x = atomicrmw add ptr %p, i32 %by seq_cst
  ret void
}
define i32 @add.old.32(ptr %p) noinline {
  %x = atomicrmw add ptr %p, i32 7 seq_cst
  ret i32 %x
}
define void @sub.32(ptr %p, i32 %by) noinline {
  %x = atomicrmw sub ptr %p, i32 %by seq_cst
  ret void
}
define i32 @sub.old.32(ptr %p) noinline {
  %x = atomicrmw sub ptr %p, i32 7 seq_cst
  ret i32 %x
}
define void @and.32(ptr %p, i32 %by) noinline {
  %x = atomicrmw and ptr %p, i32 %by seq_cst
  ret void
}
define i32 @and.old.32(ptr %p) noinline {
  %x = atomicrmw and ptr %p, i32 7 seq_cst
  ret i32 %x
}
define void @or.32(ptr %p, i32 %by) noinline {
  %x = atomicrmw or ptr %p, i32 %by seq_cst
  ret void
}
define i32 @or.old.32(ptr %p) noinline {
  %x = atomicrmw or ptr %p, i32 7 seq_cst
  ret i32 %x
}
define void @xor.32(ptr %p, i32 %by) noinline {
  %x = atomicrmw xor ptr %p, i32 %by seq_cst
  ret void
}
define i32 @xor.old.32(ptr %p) noinline {
  %x = atomicrmw xor ptr %p, i32 7 seq_cst
  ret i32 %x
}
define i64 @both.64(ptr %p, i64 %e, i64 %d) noinline {
  %x = cmpxchg ptr %p, i64 %e, i64 %d seq_cst seq_cst
  %v = extractvalue { i64, i1 } %x, 0
  %f = extractvalue { i64, i1 } %x, 1
  %a = zext i64 %v to i64
  %b = zext i1 %f to i64
  %c = mul i64 %a, 3
  %r = add i64 %c, %b
  ret i64 %r
}
define i1 @flag.64(ptr %p, i64 %e, i64 %d) noinline {
  %x = cmpxchg weak ptr %p, i64 %e, i64 %d acquire monotonic
  %f = extractvalue { i64, i1 } %x, 1
  ret i1 %f
}
define i64 @found.64(ptr %p, i64 %e, i64 %d) noinline {
  %x = cmpxchg ptr %p, i64 %e, i64 %d seq_cst seq_cst
  %f = extractvalue { i64, i1 } %x, 1
  %v = extractvalue { i64, i1 } %x, 0
  %r = select i1 %f, i64 %e, i64 %v
  ret i64 %r
}
define void @nothing.64(ptr %p, i64 %e, i64 %d) noinline {
  %x = cmpxchg ptr %p, i64 %e, i64 %d seq_cst seq_cst
  ret void
}
define i64 @later.64(ptr %p, i64 %e, i64 %d) noinline {
  %x = cmpxchg ptr %p, i64 %e, i64 %d seq_cst seq_cst
  %f = extractvalue { i64, i1 } %x, 1
  br i1 %f, label %yes, label %no
yes:
  ret i64 -1
no:
  %v = extractvalue { i64, i1 } %x, 0
  %a = sext i64 %v to i64
  ret i64 %a
}
define i64 @loop.64(ptr %p, i64 %by) noinline {
entry:
  %first = load atomic i64, ptr %p monotonic, align 8
  br label %again
again:
  %old = phi i64 [ %first, %entry ], [ %v, %again ]
  %new = add i64 %old, %by
  %x = cmpxchg weak ptr %p, i64 %old, i64 %new seq_cst seq_cst
  %v = extractvalue { i64, i1 } %x, 0
  %f = extractvalue { i64, i1 } %x, 1
  br i1 %f, label %done, label %again
done:
  ret i64 %new
}
define void @add.64(ptr %p, i64 %by) noinline {
  %x = atomicrmw add ptr %p, i64 %by seq_cst
  ret void
}
define i64 @add.old.64(ptr %p) noinline {
  %x = atomicrmw add ptr %p, i64 7 seq_cst
  ret i64 %x
}
define void @sub.64(ptr %p, i64 %by) noinline {
  %x = atomicrmw sub ptr %p, i64 %by seq_cst
  ret void
}
define i64 @sub.old.64(ptr %p) noinline {
  %x = atomicrmw sub ptr %p, i64 7 seq_cst
  ret i64 %x
}
define void @and.64(ptr %p, i64 %by) noinline {
  %x = atomicrmw and ptr %p, i64 %by seq_cst
  ret void
}
define i64 @and.old.64(ptr %p) noinline {
  %x = atomicrmw and ptr %p, i64 7 seq_cst
  ret i64 %x
}
define void @or.64(ptr %p, i64 %by) noinline {
  %x = atomicrmw or ptr %p, i64 %by seq_cst
  ret void
}
define i64 @or.old.64(ptr %p) noinline {
  %x = atomicrmw or ptr %p, i64 7 seq_cst
  ret i64 %x
}
define void @xor.64(ptr %p, i64 %by) noinline {
  %x = atomicrmw xor ptr %p, i64 %by seq_cst
  ret void
}
define i64 @xor.old.64(ptr %p) noinline {
  %x = atomicrmw xor ptr %p, i64 7 seq_cst
  ret i64 %x
}
define i32 @main() {
  %all = alloca [3 x i64], align 16
  %p = getelementptr i8, ptr %all, i64 8
  %bad.0 = add i32 0, 0
  store i8 -100, ptr %p
  %r.1 = call i64 @both.8(ptr %p, i8 -100, i8 5)
  %x.1 = icmp ne i64 %r.1, 469
  %m.1 = load i8, ptr %p
  %y.1 = icmp ne i8 %m.1, 5
  %z.1 = or i1 %x.1, %y.1
  %w.1 = zext i1 %z.1 to i32
  %bad.1 = or i32 %bad.0, %w.1
  store i8 -100, ptr %p
  %r.2 = call i64 @both.8(ptr %p, i8 4, i8 5)
  %x.2 = icmp ne i64 %r.2, 468
  %m.2 = load i8, ptr %p
  %y.2 = icmp ne i8 %m.2, -100
  %z.2 = or i1 %x.2, %y.2
  %w.2 = zext i1 %z.2 to i32
  %bad.2 = or i32 %bad.1, %w.2
  store i8 9, ptr %p
  %r.3 = call i1 @flag.8(ptr %p, i8 9, i8 -100)
  %x.3 = icmp ne i1 %r.3, true
  %m.3 = load i8, ptr %p
  %y.3 = icmp ne i8 %m.3, -100
  %z.3 = or i1 %x.3, %y.3
  %w.3 = zext i1 %z.3 to i32
  %bad.3 = or i32 %bad.2, %w.3
  store i8 9, ptr %p
  %r.4 = call i1 @flag.8(ptr %p, i8 8, i8 -100)
  %x.4 = icmp ne i1 %r.4, false
  %m.4 = load i8, ptr %p
  %y.4 = icmp ne i8 %m.4, 9
  %z.4 = or i1 %x.4, %y.4
  %w.4 = zext i1 %z.4 to i32
  %bad.4 = or i32 %bad.3, %w.4
  store i8 -100, ptr %p
  %r.5 = call i8 @found.8(ptr %p, i8 -100, i8 1)
  %x.5 = icmp ne i8 %r.5, -100
  %m.5 = load i8, ptr %p
  %y.5 = icmp ne i8 %m.5, 1
  %z.5 = or i1 %x.5, %y.5
  %w.5 = zext i1 %z.5 to i32
  %bad.5 = or i32 %bad.4, %w.5
  store i8 -100, ptr %p
  %r.6 = call i8 @found.8(ptr %p, i8 2, i8 1)
  %x.6 = icmp ne i8 %r.6, -100
  %m.6 = load i8, ptr %p
  %y.6 = icmp ne i8 %m.6, -100
  %z.6 = or i1 %x.6, %y.6
  %w.6 = zext i1 %z.6 to i32
  %bad.6 = or i32 %bad.5, %w.6
  store i8 3, ptr %p
  call void @nothing.8(ptr %p, i8 3, i8 1)
  %x.7 = icmp ne i32 0, 0
  %m.7 = load i8, ptr %p
  %y.7 = icmp ne i8 %m.7, 1
  %z.7 = or i1 %x.7, %y.7
  %w.7 = zext i1 %z.7 to i32
  %bad.7 = or i32 %bad.6, %w.7
  store i8 -100, ptr %p
  %r.8 = call i64 @later.8(ptr %p, i8 -100, i8 1)
  %x.8 = icmp ne i64 %r.8, -1
  %m.8 = load i8, ptr %p
  %y.8 = icmp ne i8 %m.8, 1
  %z.8 = or i1 %x.8, %y.8
  %w.8 = zext i1 %z.8 to i32
  %bad.8 = or i32 %bad.7, %w.8
  store i8 -100, ptr %p
  %r.9 = call i64 @later.8(ptr %p, i8 3, i8 1)
  %x.9 = icmp ne i64 %r.9, -100
  %m.9 = load i8, ptr %p
  %y.9 = icmp ne i8 %m.9, -100
  %z.9 = or i1 %x.9, %y.9
  %w.9 = zext i1 %z.9 to i32
  %bad.9 = or i32 %bad.8, %w.9
  store i8 -100, ptr %p
  %r.10 = call i8 @loop.8(ptr %p, i8 11)
  %x.10 = icmp ne i8 %r.10, -89
  %m.10 = load i8, ptr %p
  %y.10 = icmp ne i8 %m.10, -89
  %z.10 = or i1 %x.10, %y.10
  %w.10 = zext i1 %z.10 to i32
  %bad.10 = or i32 %bad.9, %w.10
  store i8 -100, ptr %p
  call void @add.8(ptr %p, i8 77)
  %x.11 = icmp ne i32 0, 0
  %m.11 = load i8, ptr %p
  %y.11 = icmp ne i8 %m.11, -23
  %z.11 = or i1 %x.11, %y.11
  %w.11 = zext i1 %z.11 to i32
  %bad.11 = or i32 %bad.10, %w.11
  store i8 -100, ptr %p
  %r.12 = call i8 @add.old.8(ptr %p)
  %x.12 = icmp ne i8 %r.12, -100
  %m.12 = load i8, ptr %p
  %y.12 = icmp ne i8 %m.12, -93
  %z.12 = or i1 %x.12, %y.12
  %w.12 = zext i1 %z.12 to i32
  %bad.12 = or i32 %bad.11, %w.12
  store i8 -100, ptr %p
  call void @sub.8(ptr %p, i8 77)
  %x.13 = icmp ne i32 0, 0
  %m.13 = load i8, ptr %p
  %y.13 = icmp ne i8 %m.13, 79
  %z.13 = or i1 %x.13, %y.13
  %w.13 = zext i1 %z.13 to i32
  %bad.13 = or i32 %bad.12, %w.13
  store i8 -100, ptr %p
  %r.14 = call i8 @sub.old.8(ptr %p)
  %x.14 = icmp ne i8 %r.14, -100
  %m.14 = load i8, ptr %p
  %y.14 = icmp ne i8 %m.14, -107
  %z.14 = or i1 %x.14, %y.14
  %w.14 = zext i1 %z.14 to i32
  %bad.14 = or i32 %bad.13, %w.14
  store i8 -100, ptr %p
  call void @and.8(ptr %p, i8 77)
  %x.15 = icmp ne i32 0, 0
  %m.15 = load i8, ptr %p
  %y.15 = icmp ne i8 %m.15, 12
  %z.15 = or i1 %x.15, %y.15
  %w.15 = zext i1 %z.15 to i32
  %bad.15 = or i32 %bad.14, %w.15
  store i8 -100, ptr %p
  %r.16 = call i8 @and.old.8(ptr %p)
  %x.16 = icmp ne i8 %r.16, -100
  %m.16 = load i8, ptr %p
  %y.16 = icmp ne i8 %m.16, 4
  %z.16 = or i1 %x.16, %y.16
  %w.16 = zext i1 %z.16 to i32
  %bad.16 = or i32 %bad.15, %w.16
  store i8 -100, ptr %p
  call void @or.8(ptr %p, i8 77)
  %x.17 = icmp ne i32 0, 0
  %m.17 = load i8, ptr %p
  %y.17 = icmp ne i8 %m.17, -35
  %z.17 = or i1 %x.17, %y.17
  %w.17 = zext i1 %z.17 to i32
  %bad.17 = or i32 %bad.16, %w.17
  store i8 -100, ptr %p
  %r.18 = call i8 @or.old.8(ptr %p)
  %x.18 = icmp ne i8 %r.18, -100
  %m.18 = load i8, ptr %p
  %y.18 = icmp ne i8 %m.18, -97
  %z.18 = or i1 %x.18, %y.18
  %w.18 = zext i1 %z.18 to i32
  %bad.18 = or i32 %bad.17, %w.18
  store i8 -100, ptr %p
  call void @xor.8(ptr %p, i8 77)
  %x.19 = icmp ne i32 0, 0
  %m.19 = load i8, ptr %p
  %y.19 = icmp ne i8 %m.19, -47
  %z.19 = or i1 %x.19, %y.19
  %w.19 = zext i1 %z.19 to i32
  %bad.19 = or i32 %bad.18, %w.19
  store i8 -100, ptr %p
  %r.20 = call i8 @xor.old.8(ptr %p)
  %x.20 = icmp ne i8 %r.20, -100
  %m.20 = load i8, ptr %p
  %y.20 = icmp ne i8 %m.20, -101
  %z.20 = or i1 %x.20, %y.20
  %w.20 = zext i1 %z.20 to i32
  %bad.20 = or i32 %bad.19, %w.20
  store i16 -30000, ptr %p
  %r.21 = call i64 @both.16(ptr %p, i16 -30000, i16 5)
  %x.21 = icmp ne i64 %r.21, 106609
  %m.21 = load i16, ptr %p
  %y.21 = icmp ne i16 %m.21, 5
  %z.21 = or i1 %x.21, %y.21
  %w.21 = zext i1 %z.21 to i32
  %bad.21 = or i32 %bad.20, %w.21
  store i16 -30000, ptr %p
  %r.22 = call i64 @both.16(ptr %p, i16 4, i16 5)
  %x.22 = icmp ne i64 %r.22, 106608
  %m.22 = load i16, ptr %p
  %y.22 = icmp ne i16 %m.22, -30000
  %z.22 = or i1 %x.22, %y.22
  %w.22 = zext i1 %z.22 to i32
  %bad.22 = or i32 %bad.21, %w.22
  store i16 9, ptr %p
  %r.23 = call i1 @flag.16(ptr %p, i16 9, i16 -30000)
  %x.23 = icmp ne i1 %r.23, true
  %m.23 = load i16, ptr %p
  %y.23 = icmp ne i16 %m.23, -30000
  %z.23 = or i1 %x.23, %y.23
  %w.23 = zext i1 %z.23 to i32
  %bad.23 = or i32 %bad.22, %w.23
  store i16 9, ptr %p
  %r.24 = call i1 @flag.16(ptr %p, i16 8, i16 -30000)
  %x.24 = icmp ne i1 %r.24, false
  %m.24 = load i16, ptr %p
  %y.24 = icmp ne i16 %m.24, 9
  %z.24 = or i1 %x.24, %y.24
  %w.24 = zext i1 %z.24 to i32
  %bad.24 = or i32 %bad.23, %w.24
  store i16 -30000, ptr %p
  %r.25 = call i16 @found.16(ptr %p, i16 -30000, i16 1)
  %x.25 = icmp ne i16 %r.25, -30000
  %m.25 = load i16, ptr %p
  %y.25 = icmp ne i16 %m.25, 1
  %z.25 = or i1 %x.25, %y.25
  %w.25 = zext i1 %z.25 to i32
  %bad.25 = or i32 %bad.24, %w.25
  store i16 -30000, ptr %p
  %r.26 = call i16 @found.16(ptr %p, i16 2, i16 1)
  %x.26 = icmp ne i16 %r.26, -30000
  %m.26 = load i16, ptr %p
  %y.26 = icmp ne i16 %m.26, -30000
  %z.26 = or i1 %x.26, %y.26
  %w.26 = zext i1 %z.26 to i32
  %bad.26 = or i32 %bad.25, %w.26
  store i16 3, ptr %p
  call void @nothing.16(ptr %p, i16 3, i16 1)
  %x.27 = icmp ne i32 0, 0
  %m.27 = load i16, ptr %p
  %y.27 = icmp ne i16 %m.27, 1
  %z.27 = or i1 %x.27, %y.27
  %w.27 = zext i1 %z.27 to i32
  %bad.27 = or i32 %bad.26, %w.27
  store i16 -30000, ptr %p
  %r.28 = call i64 @later.16(ptr %p, i16 -30000, i16 1)
  %x.28 = icmp ne i64 %r.28, -1
  %m.28 = load i16, ptr %p
  %y.28 = icmp ne i16 %m.28, 1
  %z.28 = or i1 %x.28, %y.28
  %w.28 = zext i1 %z.28 to i32
  %bad.28 = or i32 %bad.27, %w.28
  store i16 -30000, ptr %p
  %r.29 = call i64 @later.16(ptr %p, i16 3, i16 1)
  %x.29 = icmp ne i64 %r.29, -30000
  %m.29 = load i16, ptr %p
  %y.29 = icmp ne i16 %m.29, -30000
  %z.29 = or i1 %x.29, %y.29
  %w.29 = zext i1 %z.29 to i32
  %bad.29 = or i32 %bad.28, %w.29
  store i16 -30000, ptr %p
  %r.30 = call i16 @loop.16(ptr %p, i16 11)
  %x.30 = icmp ne i16 %r.30, -29989
  %m.30 = load i16, ptr %p
  %y.30 = icmp ne i16 %m.30, -29989
  %z.30 = or i1 %x.30, %y.30
  %w.30 = zext i1 %z.30 to i32
  %bad.30 = or i32 %bad.29, %w.30
  store i16 -30000, ptr %p
  call void @add.16(ptr %p, i16 77)
  %x.31 = icmp ne i32 0, 0
  %m.31 = load i16, ptr %p
  %y.31 = icmp ne i16 %m.31, -29923
  %z.31 = or i1 %x.31, %y.31
  %w.31 = zext i1 %z.31 to i32
  %bad.31 = or i32 %bad.30, %w.31
  store i16 -30000, ptr %p
  %r.32 = call i16 @add.old.16(ptr %p)
  %x.32 = icmp ne i16 %r.32, -30000
  %m.32 = load i16, ptr %p
  %y.32 = icmp ne i16 %m.32, -29993
  %z.32 = or i1 %x.32, %y.32
  %w.32 = zext i1 %z.32 to i32
  %bad.32 = or i32 %bad.31, %w.32
  store i16 -30000, ptr %p
  call void @sub.16(ptr %p, i16 77)
  %x.33 = icmp ne i32 0, 0
  %m.33 = load i16, ptr %p
  %y.33 = icmp ne i16 %m.33, -30077
  %z.33 = or i1 %x.33, %y.33
  %w.33 = zext i1 %z.33 to i32
  %bad.33 = or i32 %bad.32, %w.33
  store i16 -30000, ptr %p
  %r.34 = call i16 @sub.old.16(ptr %p)
  %x.34 = icmp ne i16 %r.34, -30000
  %m.34 = load i16, ptr %p
  %y.34 = icmp ne i16 %m.34, -30007
  %z.34 = or i1 %x.34, %y.34
  %w.34 = zext i1 %z.34 to i32
  %bad.34 = or i32 %bad.33, %w.34
  store i16 -30000, ptr %p
  call void @and.16(ptr %p, i16 77)
  %x.35 = icmp ne i32 0, 0
  %m.35 = load i16, ptr %p
  %y.35 = icmp ne i16 %m.35, 64
  %z.35 = or i1 %x.35, %y.35
  %w.35 = zext i1 %z.35 to i32
  %bad.35 = or i32 %bad.34, %w.35
  store i16 -30000, ptr %p
  %r.36 = call i16 @and.old.16(ptr %p)
  %x.36 = icmp ne i16 %r.36, -30000
  %m.36 = load i16, ptr %p
  %y.36 = icmp ne i16 %m.36, 0
  %z.36 = or i1 %x.36, %y.36
  %w.36 = zext i1 %z.36 to i32
  %bad.36 = or i32 %bad.35, %w.36
  store i16 -30000, ptr %p
  call void @or.16(ptr %p, i16 77)
  %x.37 = icmp ne i32 0, 0
  %m.37 = load i16, ptr %p
  %y.37 = icmp ne i16 %m.37, -29987
  %z.37 = or i1 %x.37, %y.37
  %w.37 = zext i1 %z.37 to i32
  %bad.37 = or i32 %bad.36, %w.37
  store i16 -30000, ptr %p
  %r.38 = call i16 @or.old.16(ptr %p)
  %x.38 = icmp ne i16 %r.38, -30000
  %m.38 = load i16, ptr %p
  %y.38 = icmp ne i16 %m.38, -29993
  %z.38 = or i1 %x.38, %y.38
  %w.38 = zext i1 %z.38 to i32
  %bad.38 = or i32 %bad.37, %w.38
  store i16 -30000, ptr %p
  call void @xor.16(ptr %p, i16 77)
  %x.39 = icmp ne i32 0, 0
  %m.39 = load i16, ptr %p
  %y.39 = icmp ne i16 %m.39, -30051
  %z.39 = or i1 %x.39, %y.39
  %w.39 = zext i1 %z.39 to i32
  %bad.39 = or i32 %bad.38, %w.39
  store i16 -30000, ptr %p
  %r.40 = call i16 @xor.old.16(ptr %p)
  %x.40 = icmp ne i16 %r.40, -30000
  %m.40 = load i16, ptr %p
  %y.40 = icmp ne i16 %m.40, -29993
  %z.40 = or i1 %x.40, %y.40
  %w.40 = zext i1 %z.40 to i32
  %bad.40 = or i32 %bad.39, %w.40
  store i32 -2000000000, ptr %p
  %r.41 = call i64 @both.32(ptr %p, i32 -2000000000, i32 5)
  %x.41 = icmp ne i64 %r.41, 6884901889
  %m.41 = load i32, ptr %p
  %y.41 = icmp ne i32 %m.41, 5
  %z.41 = or i1 %x.41, %y.41
  %w.41 = zext i1 %z.41 to i32
  %bad.41 = or i32 %bad.40, %w.41
  store i32 -2000000000, ptr %p
  %r.42 = call i64 @both.32(ptr %p, i32 4, i32 5)
  %x.42 = icmp ne i64 %r.42, 6884901888
  %m.42 = load i32, ptr %p
  %y.42 = icmp ne i32 %m.42, -2000000000
  %z.42 = or i1 %x.42, %y.42
  %w.42 = zext i1 %z.42 to i32
  %bad.42 = or i32 %bad.41, %w.42
  store i32 9, ptr %p
  %r.43 = call i1 @flag.32(ptr %p, i32 9, i32 -2000000000)
  %x.43 = icmp ne i1 %r.43, true
  %m.43 = load i32, ptr %p
  %y.43 = icmp ne i32 %m.43, -2000000000
  %z.43 = or i1 %x.43, %y.43
  %w.43 = zext i1 %z.43 to i32
  %bad.43 = or i32 %bad.42, %w.43
  store i32 9, ptr %p
  %r.44 = call i1 @flag.32(ptr %p, i32 8, i32 -2000000000)
  %x.44 = icmp ne i1 %r.44, false
  %m.44 = load i32, ptr %p
  %y.44 = icmp ne i32 %m.44, 9
  %z.44 = or i1 %x.44, %y.44
  %w.44 = zext i1 %z.44 to i32
  %bad.44 = or i32 %bad.43, %w.44
  store i32 -2000000000, ptr %p
  %r.45 = call i32 @found.32(ptr %p, i32 -2000000000, i32 1)
  %x.45 = icmp ne i32 %r.45, -2000000000
  %m.45 = load i32, ptr %p
  %y.45 = icmp ne i32 %m.45, 1
  %z.45 = or i1 %x.45, %y.45
  %w.45 = zext i1 %z.45 to i32
  %bad.45 = or i32 %bad.44, %w.45
  store i32 -2000000000, ptr %p
  %r.46 = call i32 @found.32(ptr %p, i32 2, i32 1)
  %x.46 = icmp ne i32 %r.46, -2000000000
  %m.46 = load i32, ptr %p
  %y.46 = icmp ne i32 %m.46, -2000000000
  %z.46 = or i1 %x.46, %y.46
  %w.46 = zext i1 %z.46 to i32
  %bad.46 = or i32 %bad.45, %w.46
  store i32 3, ptr %p
  call void @nothing.32(ptr %p, i32 3, i32 1)
  %x.47 = icmp ne i32 0, 0
  %m.47 = load i32, ptr %p
  %y.47 = icmp ne i32 %m.47, 1
  %z.47 = or i1 %x.47, %y.47
  %w.47 = zext i1 %z.47 to i32
  %bad.47 = or i32 %bad.46, %w.47
  store i32 -2000000000, ptr %p
  %r.48 = call i64 @later.32(ptr %p, i32 -2000000000, i32 1)
  %x.48 = icmp ne i64 %r.48, -1
  %m.48 = load i32, ptr %p
  %y.48 = icmp ne i32 %m.48, 1
  %z.48 = or i1 %x.48, %y.48
  %w.48 = zext i1 %z.48 to i32
  %bad.48 = or i32 %bad.47, %w.48
  store i32 -2000000000, ptr %p
  %r.49 = call i64 @later.32(ptr %p, i32 3, i32 1)
  %x.49 = icmp ne i64 %r.49, -2000000000
  %m.49 = load i32, ptr %p
  %y.49 = icmp ne i32 %m.49, -2000000000
  %z.49 = or i1 %x.49, %y.49
  %w.49 = zext i1 %z.49 to i32
  %bad.49 = or i32 %bad.48, %w.49
  store i32 -2000000000, ptr %p
  %r.50 = call i32 @loop.32(ptr %p, i32 11)
  %x.50 = icmp ne i32 %r.50, -1999999989
  %m.50 = load i32, ptr %p
  %y.50 = icmp ne i32 %m.50, -1999999989
  %z.50 = or i1 %x.50, %y.50
  %w.50 = zext i1 %z.50 to i32
  %bad.50 = or i32 %bad.49, %w.50
  store i32 -2000000000, ptr %p
  call void @add.32(ptr %p, i32 77)
  %x.51 = icmp ne i32 0, 0
  %m.51 = load i32, ptr %p
  %y.51 = icmp ne i32 %m.51, -1999999923
  %z.51 = or i1 %x.51, %y.51
  %w.51 = zext i1 %z.51 to i32
  %bad.51 = or i32 %bad.50, %w.51
  store i32 -2000000000, ptr %p
  %r.52 = call i32 @add.old.32(ptr %p)
  %x.52 = icmp ne i32 %r.52, -2000000000
  %m.52 = load i32, ptr %p
  %y.52 = icmp ne i32 %m.52, -1999999993
  %z.52 = or i1 %x.52, %y.52
  %w.52 = zext i1 %z.52 to i32
  %bad.52 = or i32 %bad.51, %w.52
  store i32 -2000000000, ptr %p
  call void @sub.32(ptr %p, i32 77)
  %x.53 = icmp ne i32 0, 0
  %m.53 = load i32, ptr %p
  %y.53 = icmp ne i32 %m.53, -2000000077
  %z.53 = or i1 %x.53, %y.53
  %w.53 = zext i1 %z.53 to i32
  %bad.53 = or i32 %bad.52, %w.53
  store i32 -2000000000, ptr %p
  %r.54 = call i32 @sub.old.32(ptr %p)
  %x.54 = icmp ne i32 %r.54, -2000000000
  %m.54 = load i32, ptr %p
  %y.54 = icmp ne i32 %m.54, -2000000007
  %z.54 = or i1 %x.54, %y.54
  %w.54 = zext i1 %z.54 to i32
  %bad.54 = or i32 %bad.53, %w.54
  store i32 -2000000000, ptr %p
  call void @and.32(ptr %p, i32 77)
  %x.55 = icmp ne i32 0, 0
  %m.55 = load i32, ptr %p
  %y.55 = icmp ne i32 %m.55, 0
  %z.55 = or i1 %x.55, %y.55
  %w.55 = zext i1 %z.55 to i32
  %bad.55 = or i32 %bad.54, %w.55
  store i32 -2000000000, ptr %p
  %r.56 = call i32 @and.old.32(ptr %p)
  %x.56 = icmp ne i32 %r.56, -2000000000
  %m.56 = load i32, ptr %p
  %y.56 = icmp ne i32 %m.56, 0
  %z.56 = or i1 %x.56, %y.56
  %w.56 = zext i1 %z.56 to i32
  %bad.56 = or i32 %bad.55, %w.56
  store i32 -2000000000, ptr %p
  call void @or.32(ptr %p, i32 77)
  %x.57 = icmp ne i32 0, 0
  %m.57 = load i32, ptr %p
  %y.57 = icmp ne i32 %m.57, -1999999923
  %z.57 = or i1 %x.57, %y.57
  %w.57 = zext i1 %z.57 to i32
  %bad.57 = or i32 %bad.56, %w.57
  store i32 -2000000000, ptr %p
  %r.58 = call i32 @or.old.32(ptr %p)
  %x.58 = icmp ne i32 %r.58, -2000000000
  %m.58 = load i32, ptr %p
  %y.58 = icmp ne i32 %m.58, -1999999993
  %z.58 = or i1 %x.58, %y.58
  %w.58 = zext i1 %z.58 to i32
  %bad.58 = or i32 %bad.57, %w.58
  store i32 -2000000000, ptr %p
  call void @xor.32(ptr %p, i32 77)
  %x.59 = icmp ne i32 0, 0
  %m.59 = load i32, ptr %p
  %y.59 = icmp ne i32 %m.59, -1999999923
  %z.59 = or i1 %x.59, %y.59
  %w.59 = zext i1 %z.59 to i32
  %bad.59 = or i32 %bad.58, %w.59
  store i32 -2000000000, ptr %p
  %r.60 = call i32 @xor.old.32(ptr %p)
  %x.60 = icmp ne i32 %r.60, -2000000000
  %m.60 = load i32, ptr %p
  %y.60 = icmp ne i32 %m.60, -1999999993
  %z.60 = or i1 %x.60, %y.60
  %w.60 = zext i1 %z.60 to i32
  %bad.60 = or i32 %bad.59, %w.60
  store i64 -9000000000000000000, ptr %p
  %r.61 = call i64 @both.64(ptr %p, i64 -9000000000000000000, i64 5)
  %x.61 = icmp ne i64 %r.61, -8553255926290448383
  %m.61 = load i64, ptr %p
  %y.61 = icmp ne i64 %m.61, 5
  %z.61 = or i1 %x.61, %y.61
  %w.61 = zext i1 %z.61 to i32
  %bad.61 = or i32 %bad.60, %w.61
  store i64 -9000000000000000000, ptr %p
  %r.62 = call i64 @both.64(ptr %p, i64 4, i64 5)
  %x.62 = icmp ne i64 %r.62, -8553255926290448384
  %m.62 = load i64, ptr %p
  %y.62 = icmp ne i64 %m.62, -9000000000000000000
  %z.62 = or i1 %x.62, %y.62
  %w.62 = zext i1 %z.62 to i32
  %bad.62 = or i32 %bad.61, %w.62
  store i64 9, ptr %p
  %r.63 = call i1 @flag.64(ptr %p, i64 9, i64 -9000000000000000000)
  %x.63 = icmp ne i1 %r.63, true
  %m.63 = load i64, ptr %p
  %y.63 = icmp ne i64 %m.63, -9000000000000000000
  %z.63 = or i1 %x.63, %y.63
  %w.63 = zext i1 %z.63 to i32
  %bad.63 = or i32 %bad.62, %w.63
  store i64 9, ptr %p
  %r.64 = call i1 @flag.64(ptr %p, i64 8, i64 -9000000000000000000)
  %x.64 = icmp ne i1 %r.64, false
  %m.64 = load i64, ptr %p
  %y.64 = icmp ne i64 %m.64, 9
  %z.64 = or i1 %x.64, %y.64
  %w.64 = zext i1 %z.64 to i32
  %bad.64 = or i32 %bad.63, %w.64
  store i64 -9000000000000000000, ptr %p
  %r.65 = call i64 @found.64(ptr %p, i64 -9000000000000000000, i64 1)
  %x.65 = icmp ne i64 %r.65, -9000000000000000000
  %m.65 = load i64, ptr %p
  %y.65 = icmp ne i64 %m.65, 1
  %z.65 = or i1 %x.65, %y.65
  %w.65 = zext i1 %z.65 to i32
  %bad.65 = or i32 %bad.64, %w.65
  store i64 -9000000000000000000, ptr %p
  %r.66 = call i64 @found.64(ptr %p, i64 2, i64 1)
  %x.66 = icmp ne i64 %r.66, -9000000000000000000
  %m.66 = load i64, ptr %p
  %y.66 = icmp ne i64 %m.66, -9000000000000000000
  %z.66 = or i1 %x.66, %y.66
  %w.66 = zext i1 %z.66 to i32
  %bad.66 = or i32 %bad.65, %w.66
  store i64 3, ptr %p
  call void @nothing.64(ptr %p, i64 3, i64 1)
  %x.67 = icmp ne i32 0, 0
  %m.67 = load i64, ptr %p
  %y.67 = icmp ne i64 %m.67, 1
  %z.67 = or i1 %x.67, %y.67
  %w.67 = zext i1 %z.67 to i32
  %bad.67 = or i32 %bad.66, %w.67
  store i64 -9000000000000000000, ptr %p
  %r.68 = call i64 @later.64(ptr %p, i64 -9000000000000000000, i64 1)
  %x.68 = icmp ne i64 %r.68, -1
  %m.68 = load i64, ptr %p
  %y.68 = icmp ne i64 %m.68, 1
  %z.68 = or i1 %x.68, %y.68
  %w.68 = zext i1 %z.68 to i32
  %bad.68 = or i32 %bad.67, %w.68
  store i64 -9000000000000000000, ptr %p
  %r.69 = call i64 @later.64(ptr %p, i64 3, i64 1)
  %x.69 = icmp ne i64 %r.69, -9000000000000000000
  %m.69 = load i64, ptr %p
  %y.69 = icmp ne i64 %m.69, -9000000000000000000
  %z.69 = or i1 %x.69, %y.69
  %w.69 = zext i1 %z.69 to i32
  %bad.69 = or i32 %bad.68, %w.69
  store i64 -9000000000000000000, ptr %p
  %r.70 = call i64 @loop.64(ptr %p, i64 11)
  %x.70 = icmp ne i64 %r.70, -8999999999999999989
  %m.70 = load i64, ptr %p
  %y.70 = icmp ne i64 %m.70, -8999999999999999989
  %z.70 = or i1 %x.70, %y.70
  %w.70 = zext i1 %z.70 to i32
  %bad.70 = or i32 %bad.69, %w.70
  store i64 -9000000000000000000, ptr %p
  call void @add.64(ptr %p, i64 77)
  %x.71 = icmp ne i32 0, 0
  %m.71 = load i64, ptr %p
  %y.71 = icmp ne i64 %m.71, -8999999999999999923
  %z.71 = or i1 %x.71, %y.71
  %w.71 = zext i1 %z.71 to i32
  %bad.71 = or i32 %bad.70, %w.71
  store i64 -9000000000000000000, ptr %p
  %r.72 = call i64 @add.old.64(ptr %p)
  %x.72 = icmp ne i64 %r.72, -9000000000000000000
  %m.72 = load i64, ptr %p
  %y.72 = icmp ne i64 %m.72, -8999999999999999993
  %z.72 = or i1 %x.72, %y.72
  %w.72 = zext i1 %z.72 to i32
  %bad.72 = or i32 %bad.71, %w.72
  store i64 -9000000000000000000, ptr %p
  call void @sub.64(ptr %p, i64 77)
  %x.73 = icmp ne i32 0, 0
  %m.73 = load i64, ptr %p
  %y.73 = icmp ne i64 %m.73, -9000000000000000077
  %z.73 = or i1 %x.73, %y.73
  %w.73 = zext i1 %z.73 to i32
  %bad.73 = or i32 %bad.72, %w.73
  store i64 -9000000000000000000, ptr %p
  %r.74 = call i64 @sub.old.64(ptr %p)
  %x.74 = icmp ne i64 %r.74, -9000000000000000000
  %m.74 = load i64, ptr %p
  %y.74 = icmp ne i64 %m.74, -9000000000000000007
  %z.74 = or i1 %x.74, %y.74
  %w.74 = zext i1 %z.74 to i32
  %bad.74 = or i32 %bad.73, %w.74
  store i64 -9000000000000000000, ptr %p
  call void @and.64(ptr %p, i64 77)
  %x.75 = icmp ne i32 0, 0
  %m.75 = load i64, ptr %p
  %y.75 = icmp ne i64 %m.75, 0
  %z.75 = or i1 %x.75, %y.75
  %w.75 = zext i1 %z.75 to i32
  %bad.75 = or i32 %bad.74, %w.75
  store i64 -9000000000000000000, ptr %p
  %r.76 = call i64 @and.old.64(ptr %p)
  %x.76 = icmp ne i64 %r.76, -9000000000000000000
  %m.76 = load i64, ptr %p
  %y.76 = icmp ne i64 %m.76, 0
  %z.76 = or i1 %x.76, %y.76
  %w.76 = zext i1 %z.76 to i32
  %bad.76 = or i32 %bad.75, %w.76
  store i64 -9000000000000000000, ptr %p
  call void @or.64(ptr %p, i64 77)
  %x.77 = icmp ne i32 0, 0
  %m.77 = load i64, ptr %p
  %y.77 = icmp ne i64 %m.77, -8999999999999999923
  %z.77 = or i1 %x.77, %y.77
  %w.77 = zext i1 %z.77 to i32
  %bad.77 = or i32 %bad.76, %w.77
  store i64 -9000000000000000000, ptr %p
  %r.78 = call i64 @or.old.64(ptr %p)
  %x.78 = icmp ne i64 %r.78, -9000000000000000000
  %m.78 = load i64, ptr %p
  %y.78 = icmp ne i64 %m.78, -8999999999999999993
  %z.78 = or i1 %x.78, %y.78
  %w.78 = zext i1 %z.78 to i32
  %bad.78 = or i32 %bad.77, %w.78
  store i64 -9000000000000000000, ptr %p
  call void @xor.64(ptr %p, i64 77)
  %x.79 = icmp ne i32 0, 0
  %m.79 = load i64, ptr %p
  %y.79 = icmp ne i64 %m.79, -8999999999999999923
  %z.79 = or i1 %x.79, %y.79
  %w.79 = zext i1 %z.79 to i32
  %bad.79 = or i32 %bad.78, %w.79
  store i64 -9000000000000000000, ptr %p
  %r.80 = call i64 @xor.old.64(ptr %p)
  %x.80 = icmp ne i64 %r.80, -9000000000000000000
  %m.80 = load i64, ptr %p
  %y.80 = icmp ne i64 %m.80, -8999999999999999993
  %z.80 = or i1 %x.80, %y.80
  %w.80 = zext i1 %z.80 to i32
  %bad.80 = or i32 %bad.79, %w.80
  ret i32 %bad.80
}
