; What a loop leaves behind is written on the way out, in registers the loop itself goes on using on the other
; way; loops with more variables than registers that are always free, beside divisions; numbers that are known to
; be small, widened; and compares with zero of what was just computed.
target triple = "x86_64-pc-windows-msvc"

declare i64 @llvm.cttz.i64(i64, i1)
declare i64 @llvm.ctpop.i64(i64)
declare i32 @llvm.ctlz.i32(i32, i1)
declare i8 @llvm.ctlz.i8(i8, i1)
declare i8 @llvm.ctpop.i8(i8)

define i64 @exits(i64 %a0, i64 %b0, i64 %n) noinline {
entry:
  br label %loop
loop:
  %a = phi i64 [ %a0, %entry ], [ %a1, %next ]
  %b = phi i64 [ %b0, %entry ], [ %b1, %next ]
  %c = phi i64 [ 3, %entry ], [ %c1, %next ]
  %d = phi i64 [ 7, %entry ], [ %d1, %next ]
  %i = phi i64 [ 0, %entry ], [ %i1, %next ]
  %a1 = add i64 %a, %c
  %b1 = xor i64 %b, %a1
  %low = and i64 %b1, 15
  %five = icmp eq i64 %low, 5
  br i1 %five, label %out, label %next
next:
  %c1 = add i64 %c, %b1
  %d1 = add i64 %d, %i
  %i1 = add i64 %i, 1
  %last = icmp eq i64 %i1, %n
  br i1 %last, label %out, label %loop
out:
  %x = phi i64 [ %a1, %loop ], [ %b1, %next ]
  %y = phi i64 [ %b, %loop ], [ %a1, %next ]
  %z = phi i64 [ %d, %loop ], [ %c, %next ]
  %e = phi i64 [ %d, %loop ], [ %d1, %next ]
  %r1 = mul i64 %x, 3
  %r2 = mul i64 %y, 5
  %r3 = xor i64 %z, %x
  %r4 = mul i64 %e, 11
  %s1 = add i64 %r1, %r2
  %s2 = add i64 %s1, %r3
  %s3 = add i64 %s2, %r4
  ret i64 %s3
}

define i64 @crowd(i64 %a, i64 %b, i64 %n) noinline {
entry:
  br label %loop
loop:
  %s0 = phi i64 [ %a, %entry ], [ %t0, %loop ]
  %s1 = phi i64 [ %b, %entry ], [ %t1, %loop ]
  %s2 = phi i64 [ 1, %entry ], [ %t2, %loop ]
  %s3 = phi i64 [ 2, %entry ], [ %t3, %loop ]
  %s4 = phi i64 [ 3, %entry ], [ %t4, %loop ]
  %s5 = phi i64 [ 4, %entry ], [ %t5, %loop ]
  %s6 = phi i64 [ 5, %entry ], [ %t6, %loop ]
  %s7 = phi i64 [ 6, %entry ], [ %t7, %loop ]
  %t = phi i64 [ 0, %entry ], [ %u, %loop ]
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %n0 = and i64 %s0, 4294967295
  %d0 = and i64 %s1, 255
  %d1 = add i64 %d0, 1
  %q = udiv i64 %n0, %d1
  %n1 = and i64 %s2, 65535
  %d2 = and i64 %i, 7
  %d3 = add i64 %d2, 1
  %r = urem i64 %n1, %d3
  %t0 = add i64 %s1, %q
  %t1 = xor i64 %s2, %s0
  %t2 = add i64 %s3, %r
  %t3 = add i64 %s4, %s1
  %t4 = xor i64 %s5, %q
  %t5 = add i64 %s6, %i
  %t6 = add i64 %s7, %s3
  %t7 = add i64 %s0, %t
  %u = add i64 %t, %t7
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %out
out:
  %m0 = mul i64 %u, 31
  %o0 = add i64 %m0, %t0
  %m1 = mul i64 %o0, 31
  %o1 = add i64 %m1, %t1
  %m2 = mul i64 %o1, 31
  %o2 = add i64 %m2, %t2
  %m3 = mul i64 %o2, 31
  %o3 = add i64 %m3, %t3
  %m4 = mul i64 %o3, 31
  %o4 = add i64 %m4, %t4
  %m5 = mul i64 %o4, 31
  %o5 = add i64 %m5, %t5
  %m6 = mul i64 %o5, 31
  %o6 = add i64 %m6, %t6
  %m7 = mul i64 %o6, 31
  %o7 = add i64 %m7, %t7
  ret i64 %o7
}

define i64 @bits(i64 %n) noinline "target-cpu"="x86-64-v3" {
entry:
  br label %loop
loop:
  %i = phi i64 [ 1, %entry ], [ %i1, %loop ]
  %t = phi i64 [ 0, %entry ], [ %u, %loop ]
  %v = mul i64 %i, -7046029254386353131
  %w = trunc i64 %v to i32
  %i8 = trunc i64 %i to i8
  %v8 = trunc i64 %v to i8
  %b = or i8 %v8, 1
  %c0 = call i64 @llvm.cttz.i64(i64 %v, i1 true)
  %c0.32 = trunc i64 %c0 to i32
  %c0.64 = zext i32 %c0.32 to i64
  %c1 = call i64 @llvm.ctpop.i64(i64 %v)
  %c1.8 = trunc i64 %c1 to i8
  %c1.64 = sext i8 %c1.8 to i64
  %c2 = call i32 @llvm.ctlz.i32(i32 %w, i1 false)
  %c2.64 = sext i32 %c2 to i64
  %c3 = call i8 @llvm.ctlz.i8(i8 %i8, i1 false)
  %c3.64 = sext i8 %c3 to i64
  %c4 = call i8 @llvm.ctpop.i8(i8 %b)
  %c4.64 = zext i8 %c4 to i64
  %h = lshr i64 %v, 60
  %h.4 = trunc i64 %h to i4
  %h.64 = zext i4 %h.4 to i64
  %g = lshr i32 %w, 31
  %g.64 = sext i32 %g to i64
  %x0 = mul i64 %t, 7
  %x1 = add i64 %x0, %c0.64
  %x2 = mul i64 %c1.64, 3
  %x3 = add i64 %x1, %x2
  %x4 = mul i64 %c2.64, 5
  %x5 = add i64 %x3, %x4
  %x6 = add i64 %x5, %c3.64
  %x7 = add i64 %x6, %c4.64
  %x8 = add i64 %x7, %h.64
  %u = add i64 %x8, %g.64
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %out
out:
  ret i64 %u
}

; A sign bit that a count does not reach, and one that a shift leaves.
define i64 @sign(i64 %v) noinline {
  %a = lshr i64 %v, 57
  %a.7 = trunc i64 %a to i7
  %a.64 = sext i7 %a.7 to i64
  %b = and i64 %v, 128
  %b.8 = trunc i64 %b to i8
  %b.64 = sext i8 %b.8 to i64
  %s = add i64 %a.64, %b.64
  ret i64 %s
}

define i64 @zero(i64 %n) noinline {
entry:
  br label %loop
loop:
  %x = phi i64 [ %n, %entry ], [ %y, %loop ]
  %t = phi i64 [ 0, %entry ], [ %t3, %loop ]
  %x1 = add i64 %x, -1
  %y = and i64 %x, %x1
  %low = and i64 %x, 15
  %t1 = add i64 %t, %low
  %y.32 = trunc i64 %y to i32
  %x.32 = trunc i64 %x to i32
  %z = xor i32 %y.32, -1
  %z0 = icmp eq i32 %z, 0
  %a = select i1 %z0, i64 1000, i64 0
  %t2 = add i64 %t1, %a
  %w = add i32 %y.32, %x.32
  %w0 = icmp eq i32 %w, 0
  %c = select i1 %w0, i64 77, i64 0
  %t3 = add i64 %t2, %c
  %more = icmp ne i64 %y, 0
  br i1 %more, label %loop, label %out
out:
  ret i64 %t3
}

define i32 @main() {
  %r0 = call i64 @exits(i64 9, i64 4, i64 50)
  %c0 = icmp ne i64 %r0, -1815886310328550669
  %s0 = select i1 %c0, i32 1, i32 0
  %r1 = call i64 @exits(i64 1, i64 2, i64 3)
  %c1 = icmp ne i64 %r1, 463
  %s1 = select i1 %c1, i32 2, i32 %s0
  %r2 = call i64 @exits(i64 100, i64 7, i64 1)
  %c2 = icmp ne i64 %r2, 979
  %s2 = select i1 %c2, i32 3, i32 %s1
  %r3 = call i64 @crowd(i64 12345, i64 678, i64 40)
  %c3 = icmp ne i64 %r3, 7353333568698678600
  %s3 = select i1 %c3, i32 4, i32 %s2
  %r4 = call i64 @crowd(i64 0, i64 0, i64 1)
  %c4 = icmp ne i64 %r4, 947656763
  %s4 = select i1 %c4, i32 5, i32 %s3
  %r5 = call i64 @bits(i64 60)
  %c5 = icmp ne i64 %r5, -8489407706826263380
  %s5 = select i1 %c5, i32 6, i32 %s4
  %r6 = call i64 @bits(i64 300)
  %c6 = icmp ne i64 %r6, -8622535053222788179
  %s6 = select i1 %c6, i32 7, i32 %s5
  %r7 = call i64 @zero(i64 1034834473201)
  %c7 = icmp ne i64 %r7, 309
  %s7 = select i1 %c7, i32 8, i32 %s6
  %r8 = call i64 @zero(i64 1)
  %c8 = icmp ne i64 %r8, 1
  %s8 = select i1 %c8, i32 9, i32 %s7
  %r9 = call i64 @zero(i64 -4294967296)
  %c9 = icmp ne i64 %r9, 2464
  %s9 = select i1 %c9, i32 10, i32 %s8
  %r10 = call i64 @zero(i64 8589934591)
  %c10 = icmp ne i64 %r10, 126
  %s10 = select i1 %c10, i32 11, i32 %s9
  %r11 = call i64 @sign(i64 -1152921504606846847)
  %c11 = icmp ne i64 %r11, -136
  %s11 = select i1 %c11, i32 12, i32 %s10
  ret i32 %s11
}
