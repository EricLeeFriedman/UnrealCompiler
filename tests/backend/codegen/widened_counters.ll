; Numbers of 32 bits that are widened with zeroes: the wide one is read from the register or the stack slot of the
; narrow one, so nothing may be left above the narrow one's bits. The arguments have ones there.
target triple = "x86_64-pc-windows-msvc"
define i64 @constants(i64 %a, i64 %b) noinline {
  %x = trunc i64 %a to i32
  %y = trunc i64 %b to i32
  %h0 = add i64 0, 17
  %v1 = add i32 %x, 0
  %z1 = zext i32 %v1 to i64
  %m1 = mul i64 %h0, 31
  %h1 = xor i64 %m1, %z1
  %v2 = add i32 %x, 7
  %z2 = zext i32 %v2 to i64
  %m2 = mul i64 %h1, 31
  %h2 = xor i64 %m2, %z2
  %v3 = sub i32 %x, 0
  %z3 = zext i32 %v3 to i64
  %m3 = mul i64 %h2, 31
  %h3 = xor i64 %m3, %z3
  %v4 = and i32 %x, -1
  %z4 = zext i32 %v4 to i64
  %m4 = mul i64 %h3, 31
  %h4 = xor i64 %m4, %z4
  %v5 = and i32 %x, 255
  %z5 = zext i32 %v5 to i64
  %m5 = mul i64 %h4, 31
  %h5 = xor i64 %m5, %z5
  %v6 = or i32 %x, 0
  %z6 = zext i32 %v6 to i64
  %m6 = mul i64 %h5, 31
  %h6 = xor i64 %m6, %z6
  %v7 = or i32 %x, 9
  %z7 = zext i32 %v7 to i64
  %m7 = mul i64 %h6, 31
  %h7 = xor i64 %m7, %z7
  %v8 = xor i32 %x, 0
  %z8 = zext i32 %v8 to i64
  %m8 = mul i64 %h7, 31
  %h8 = xor i64 %m8, %z8
  %v9 = xor i32 %x, -1
  %z9 = zext i32 %v9 to i64
  %m9 = mul i64 %h8, 31
  %h9 = xor i64 %m9, %z9
  %v10 = mul i32 %x, 0
  %z10 = zext i32 %v10 to i64
  %m10 = mul i64 %h9, 31
  %h10 = xor i64 %m10, %z10
  %v11 = mul i32 %x, 1
  %z11 = zext i32 %v11 to i64
  %m11 = mul i64 %h10, 31
  %h11 = xor i64 %m11, %z11
  %v12 = mul i32 %x, 3
  %z12 = zext i32 %v12 to i64
  %m12 = mul i64 %h11, 31
  %h12 = xor i64 %m12, %z12
  %v13 = mul i32 %x, -8
  %z13 = zext i32 %v13 to i64
  %m13 = mul i64 %h12, 31
  %h13 = xor i64 %m13, %z13
  %v14 = shl i32 %x, 0
  %z14 = zext i32 %v14 to i64
  %m14 = mul i64 %h13, 31
  %h14 = xor i64 %m14, %z14
  %v15 = shl i32 %x, 5
  %z15 = zext i32 %v15 to i64
  %m15 = mul i64 %h14, 31
  %h15 = xor i64 %m15, %z15
  %v16 = lshr i32 %x, 0
  %z16 = zext i32 %v16 to i64
  %m16 = mul i64 %h15, 31
  %h16 = xor i64 %m16, %z16
  %v17 = lshr i32 %x, 3
  %z17 = zext i32 %v17 to i64
  %m17 = mul i64 %h16, 31
  %h17 = xor i64 %m17, %z17
  ret i64 %h17
}
define i64 @variables(i64 %a, i64 %b) noinline {
  %x = trunc i64 %a to i32
  %y = trunc i64 %b to i32
  %h0 = add i64 0, 17
  %v1 = add i32 %x, %y
  %z1 = zext i32 %v1 to i64
  %m1 = mul i64 %h0, 31
  %h1 = xor i64 %m1, %z1
  %v2 = sub i32 %x, %y
  %z2 = zext i32 %v2 to i64
  %m2 = mul i64 %h1, 31
  %h2 = xor i64 %m2, %z2
  %v3 = and i32 %x, %y
  %z3 = zext i32 %v3 to i64
  %m3 = mul i64 %h2, 31
  %h3 = xor i64 %m3, %z3
  %v4 = or i32 %x, %y
  %z4 = zext i32 %v4 to i64
  %m4 = mul i64 %h3, 31
  %h4 = xor i64 %m4, %z4
  %v5 = xor i32 %x, %y
  %z5 = zext i32 %v5 to i64
  %m5 = mul i64 %h4, 31
  %h5 = xor i64 %m5, %z5
  %v6 = mul i32 %x, %y
  %z6 = zext i32 %v6 to i64
  %m6 = mul i64 %h5, 31
  %h6 = xor i64 %m6, %z6
  ret i64 %h6
}
; More counters than registers, that start below zero and wrap, two of them at a number that is not known to be clean.
define i64 @counters(i64 %a, i64 %n) noinline {
entry:
  %x = trunc i64 %a to i32
  br label %loop
loop:
  %h0 = phi i64 [ 17, %entry ], [ %h18, %loop ]
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %c1 = phi i32 [ 5, %entry ], [ %d1, %loop ]
  %c2 = phi i32 [ -38, %entry ], [ %d2, %loop ]
  %c3 = phi i32 [ -75, %entry ], [ %d3, %loop ]
  %c4 = phi i32 [ %x, %entry ], [ %d4, %loop ]
  %c5 = phi i32 [ -149, %entry ], [ %d5, %loop ]
  %c6 = phi i32 [ -186, %entry ], [ %d6, %loop ]
  %c7 = phi i32 [ 11, %entry ], [ %d7, %loop ]
  %c8 = phi i32 [ -260, %entry ], [ %d8, %loop ]
  %c9 = phi i32 [ -297, %entry ], [ %d9, %loop ]
  %c10 = phi i32 [ 14, %entry ], [ %d10, %loop ]
  %c11 = phi i32 [ %x, %entry ], [ %d11, %loop ]
  %c12 = phi i32 [ -408, %entry ], [ %d12, %loop ]
  %c13 = phi i32 [ 17, %entry ], [ %d13, %loop ]
  %c14 = phi i32 [ -482, %entry ], [ %d14, %loop ]
  %c15 = phi i32 [ -519, %entry ], [ %d15, %loop ]
  %c16 = phi i32 [ 20, %entry ], [ %d16, %loop ]
  %c17 = phi i32 [ -593, %entry ], [ %d17, %loop ]
  %c18 = phi i32 [ -630, %entry ], [ %d18, %loop ]
  %z1 = zext i32 %c1 to i64
  %m1 = mul i64 %h0, 31
  %h1 = xor i64 %m1, %z1
  %z2 = zext i32 %c2 to i64
  %m2 = mul i64 %h1, 31
  %h2 = xor i64 %m2, %z2
  %z3 = zext i32 %c3 to i64
  %m3 = mul i64 %h2, 31
  %h3 = xor i64 %m3, %z3
  %z4 = zext i32 %c4 to i64
  %m4 = mul i64 %h3, 31
  %h4 = xor i64 %m4, %z4
  %z5 = zext i32 %c5 to i64
  %m5 = mul i64 %h4, 31
  %h5 = xor i64 %m5, %z5
  %z6 = zext i32 %c6 to i64
  %m6 = mul i64 %h5, 31
  %h6 = xor i64 %m6, %z6
  %z7 = zext i32 %c7 to i64
  %m7 = mul i64 %h6, 31
  %h7 = xor i64 %m7, %z7
  %z8 = zext i32 %c8 to i64
  %m8 = mul i64 %h7, 31
  %h8 = xor i64 %m8, %z8
  %z9 = zext i32 %c9 to i64
  %m9 = mul i64 %h8, 31
  %h9 = xor i64 %m9, %z9
  %z10 = zext i32 %c10 to i64
  %m10 = mul i64 %h9, 31
  %h10 = xor i64 %m10, %z10
  %z11 = zext i32 %c11 to i64
  %m11 = mul i64 %h10, 31
  %h11 = xor i64 %m11, %z11
  %z12 = zext i32 %c12 to i64
  %m12 = mul i64 %h11, 31
  %h12 = xor i64 %m12, %z12
  %z13 = zext i32 %c13 to i64
  %m13 = mul i64 %h12, 31
  %h13 = xor i64 %m13, %z13
  %z14 = zext i32 %c14 to i64
  %m14 = mul i64 %h13, 31
  %h14 = xor i64 %m14, %z14
  %z15 = zext i32 %c15 to i64
  %m15 = mul i64 %h14, 31
  %h15 = xor i64 %m15, %z15
  %z16 = zext i32 %c16 to i64
  %m16 = mul i64 %h15, 31
  %h16 = xor i64 %m16, %z16
  %z17 = zext i32 %c17 to i64
  %m17 = mul i64 %h16, 31
  %h17 = xor i64 %m17, %z17
  %z18 = zext i32 %c18 to i64
  %m18 = mul i64 %h17, 31
  %h18 = xor i64 %m18, %z18
  %d1 = add i32 %c1, 3
  %d2 = xor i32 %c2, %c1
  %d3 = add i32 %c3, 9
  %d4 = xor i32 %c4, %c3
  %d5 = add i32 %c5, 15
  %d6 = xor i32 %c6, %c5
  %d7 = add i32 %c7, 21
  %d8 = xor i32 %c8, %c7
  %d9 = add i32 %c9, 27
  %d10 = xor i32 %c10, %c9
  %d11 = add i32 %c11, 33
  %d12 = xor i32 %c12, %c11
  %d13 = add i32 %c13, 39
  %d14 = xor i32 %c14, %c13
  %d15 = add i32 %c15, 45
  %d16 = xor i32 %c16, %c15
  %d17 = add i32 %c17, 51
  %d18 = xor i32 %c18, %c17
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %out
out:
  ret i64 %h18
}
; What is tested against zero, and read from memory for it, in 32 bits.
define i64 @tested(i64 %a, i64 %b) noinline {
  %p = alloca [2 x i32]
  %x = trunc i64 %a to i32
  %y = trunc i64 %b to i32
  %q = getelementptr i8, ptr %p, i64 4
  store i32 -1, ptr %q
  store i32 %y, ptr %p
  %v = and i32 %x, 12
  %w = zext i32 %v to i64
  %t = icmp eq i64 %w, 0
  %r = select i1 %t, i64 3, i64 5
  %m = load i32, ptr %p
  %u = or i32 %m, 0
  %n = zext i32 %u to i64
  %c = icmp ult i64 %n, 4294967296
  %s = select i1 %c, i64 %r, i64 99
  %e = add i64 %s, %n
  ret i64 %e
}
; Each alone, so that it is made in the register the wide number was in.
define i64 @one0(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %z = zext i32 %x to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one1(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = add i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one2(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = add i32 %x, 7
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one3(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = sub i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one4(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = and i32 %x, -1
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one5(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = and i32 %x, 255
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one6(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = or i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one7(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = or i32 %x, 9
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one8(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = xor i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one9(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = xor i32 %x, -1
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one10(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = mul i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one11(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = mul i32 %x, 1
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one12(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = mul i32 %x, 3
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one13(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = mul i32 %x, -8
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one14(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = shl i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one15(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = shl i32 %x, 5
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one16(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = lshr i32 %x, 0
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @one17(i64 %a) noinline {
  %b = xor i64 %a, 5
  %x = trunc i64 %b to i32
  %v = lshr i32 %x, 3
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @by_shl(i64 %a, i64 %b) noinline {
  %c = xor i64 %a, 5
  %x = trunc i64 %c to i32
  %y = trunc i64 %b to i32
  %v = shl i32 %x, %y
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @by_lshr(i64 %a, i64 %b) noinline {
  %c = xor i64 %a, 5
  %x = trunc i64 %c to i32
  %y = trunc i64 %b to i32
  %v = lshr i32 %x, %y
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
define i64 @by_ashr(i64 %a, i64 %b) noinline {
  %c = xor i64 %a, 5
  %x = trunc i64 %c to i32
  %y = trunc i64 %b to i32
  %v = ashr i32 %x, %y
  %z = zext i32 %v to i64
  %e = xor i64 %z, 3
  ret i64 %e
}
; A counter that starts from what is cut from a wide number, which has ones above it.
define i64 @cut(i64 %a, i64 %n) noinline {
entry:
  %b = xor i64 %a, 5
  %none = icmp eq i64 %n, 0
  br i1 %none, label %never, label %start
never:
  ret i64 %b
start:
  %x = trunc i64 %b to i32
  br label %loop
loop:
  %c = phi i32 [ %x, %start ], [ %c1, %loop ]
  %h = phi i64 [ 17, %start ], [ %h1, %loop ]
  %i = phi i64 [ 0, %start ], [ %i1, %loop ]
  %z = zext i32 %c to i64
  %m = call i64 @one0(i64 %h)
  %h2 = xor i64 %m, %z
  %h3 = shl i64 %h2, 1
  %h4 = add i64 %h3, %z
  %h1 = xor i64 %h4, %z
  %t = add i32 %c, 1
  %c1 = and i32 %t, 2147483647
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %out
out:
  ret i64 %h1
}
define i32 @main() {
  %r0 = call i64 @one0(i64 -2147483647)
  %c0 = icmp ne i64 %r0, 2147483655
  %s0 = select i1 %c0, i32 1, i32 0
  %r1 = call i64 @one1(i64 -2147483647)
  %c1 = icmp ne i64 %r1, 2147483655
  %s1 = select i1 %c1, i32 2, i32 %s0
  %r2 = call i64 @one2(i64 -2147483647)
  %c2 = icmp ne i64 %r2, 2147483656
  %s2 = select i1 %c2, i32 3, i32 %s1
  %r3 = call i64 @one3(i64 -2147483647)
  %c3 = icmp ne i64 %r3, 2147483655
  %s3 = select i1 %c3, i32 4, i32 %s2
  %r4 = call i64 @one4(i64 -2147483647)
  %c4 = icmp ne i64 %r4, 2147483655
  %s4 = select i1 %c4, i32 5, i32 %s3
  %r5 = call i64 @one5(i64 -2147483647)
  %c5 = icmp ne i64 %r5, 7
  %s5 = select i1 %c5, i32 6, i32 %s4
  %r6 = call i64 @one6(i64 -2147483647)
  %c6 = icmp ne i64 %r6, 2147483655
  %s6 = select i1 %c6, i32 7, i32 %s5
  %r7 = call i64 @one7(i64 -2147483647)
  %c7 = icmp ne i64 %r7, 2147483662
  %s7 = select i1 %c7, i32 8, i32 %s6
  %r8 = call i64 @one8(i64 -2147483647)
  %c8 = icmp ne i64 %r8, 2147483655
  %s8 = select i1 %c8, i32 9, i32 %s7
  %r9 = call i64 @one9(i64 -2147483647)
  %c9 = icmp ne i64 %r9, 2147483640
  %s9 = select i1 %c9, i32 10, i32 %s8
  %r10 = call i64 @one10(i64 -2147483647)
  %c10 = icmp ne i64 %r10, 3
  %s10 = select i1 %c10, i32 11, i32 %s9
  %r11 = call i64 @one11(i64 -2147483647)
  %c11 = icmp ne i64 %r11, 2147483655
  %s11 = select i1 %c11, i32 12, i32 %s10
  %r12 = call i64 @one12(i64 -2147483647)
  %c12 = icmp ne i64 %r12, 2147483663
  %s12 = select i1 %c12, i32 13, i32 %s11
  %r13 = call i64 @one13(i64 -2147483647)
  %c13 = icmp ne i64 %r13, 4294967267
  %s13 = select i1 %c13, i32 14, i32 %s12
  %r14 = call i64 @one14(i64 -2147483647)
  %c14 = icmp ne i64 %r14, 2147483655
  %s14 = select i1 %c14, i32 15, i32 %s13
  %r15 = call i64 @one15(i64 -2147483647)
  %c15 = icmp ne i64 %r15, 131
  %s15 = select i1 %c15, i32 16, i32 %s14
  %r16 = call i64 @one16(i64 -2147483647)
  %c16 = icmp ne i64 %r16, 2147483655
  %s16 = select i1 %c16, i32 17, i32 %s15
  %r17 = call i64 @one17(i64 -2147483647)
  %c17 = icmp ne i64 %r17, 268435459
  %s17 = select i1 %c17, i32 18, i32 %s16
  %r18 = call i64 @by_shl(i64 -2147483647, i64 0)
  %c18 = icmp ne i64 %r18, 2147483655
  %s18 = select i1 %c18, i32 19, i32 %s17
  %r19 = call i64 @by_shl(i64 -2147483647, i64 4)
  %c19 = icmp ne i64 %r19, 67
  %s19 = select i1 %c19, i32 20, i32 %s18
  %r20 = call i64 @by_lshr(i64 -2147483647, i64 0)
  %c20 = icmp ne i64 %r20, 2147483655
  %s20 = select i1 %c20, i32 21, i32 %s19
  %r21 = call i64 @by_lshr(i64 -2147483647, i64 4)
  %c21 = icmp ne i64 %r21, 134217731
  %s21 = select i1 %c21, i32 22, i32 %s20
  %r22 = call i64 @by_ashr(i64 -2147483647, i64 0)
  %c22 = icmp ne i64 %r22, 2147483655
  %s22 = select i1 %c22, i32 23, i32 %s21
  %r23 = call i64 @by_ashr(i64 -2147483647, i64 4)
  %c23 = icmp ne i64 %r23, 4160749571
  %s23 = select i1 %c23, i32 24, i32 %s22
  %r24 = call i64 @cut(i64 -2147483647, i64 1)
  %c24 = icmp ne i64 %r24, 4294967342
  %s24 = select i1 %c24, i32 25, i32 %s23
  %r25 = call i64 @cut(i64 -2147483647, i64 3)
  %c25 = icmp ne i64 %r25, 188
  %s25 = select i1 %c25, i32 26, i32 %s24
  %r26 = call i64 @constants(i64 -1, i64 -7)
  %c26 = icmp ne i64 %r26, 4882040736706600163
  %s26 = select i1 %c26, i32 27, i32 %s25
  %r27 = call i64 @constants(i64 -4294967296, i64 -2147483647)
  %c27 = icmp ne i64 %r27, -1987905748588094756
  %s27 = select i1 %c27, i32 28, i32 %s26
  %r28 = call i64 @constants(i64 -6066930333276700672, i64 -4294967284)
  %c28 = icmp ne i64 %r28, 4537835619550960348
  %s28 = select i1 %c28, i32 29, i32 %s27
  %r29 = call i64 @variables(i64 -1, i64 -7)
  %c29 = icmp ne i64 %r29, 122837428440063238
  %s29 = select i1 %c29, i32 30, i32 %s28
  %r30 = call i64 @variables(i64 -4294967296, i64 -2147483647)
  %c30 = icmp ne i64 %r30, 63461867655056939
  %s30 = select i1 %c30, i32 31, i32 %s29
  %r31 = call i64 @variables(i64 -6066930333276700672, i64 -4294967284)
  %c31 = icmp ne i64 %r31, 63461867976439209
  %s31 = select i1 %c31, i32 32, i32 %s30
  %r32 = call i64 @tested(i64 -1, i64 -7)
  %c32 = icmp ne i64 %r32, 4294967294
  %s32 = select i1 %c32, i32 33, i32 %s31
  %r33 = call i64 @tested(i64 -4294967296, i64 -2147483647)
  %c33 = icmp ne i64 %r33, 2147483652
  %s33 = select i1 %c33, i32 34, i32 %s32
  %r34 = call i64 @tested(i64 -6066930333276700672, i64 -4294967284)
  %c34 = icmp ne i64 %r34, 15
  %s34 = select i1 %c34, i32 35, i32 %s33
  %r35 = call i64 @counters(i64 -2147483645, i64 1)
  %c35 = icmp ne i64 %r35, -513845189420756747
  %s35 = select i1 %c35, i32 36, i32 %s34
  %r36 = call i64 @counters(i64 -2147483645, i64 2)
  %c36 = icmp ne i64 %r36, -2785494455471157155
  %s36 = select i1 %c36, i32 37, i32 %s35
  %r37 = call i64 @counters(i64 -2147483645, i64 50)
  %c37 = icmp ne i64 %r37, -6964957756974490259
  %s37 = select i1 %c37, i32 38, i32 %s36
  ret i32 %s37
}
