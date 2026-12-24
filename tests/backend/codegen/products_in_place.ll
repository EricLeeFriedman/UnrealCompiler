; Products of vectors that take several instructions, written over the operand that ends there, whichever of the two it is.
target triple = "x86_64-pc-windows-msvc"

define <2 x i64> @p1(<2 x i64> %x, <2 x i64> %y) noinline {
entry:
  br label %next
next:
  %kept = add <2 x i64> %x, %y
  %sum = xor <2 x i64> %x, %y
  %r = mul <2 x i64> <i64 7, i64 -3>, %sum
  br label %last
last:
  %all = sub <2 x i64> %r, %r
  %back = add <2 x i64> %all, %r
  ret <2 x i64> %back
}
define <2 x i64> @p2(<2 x i64> %x, <2 x i64> %y) noinline {
entry:
  br label %next
next:
  %kept = add <2 x i64> %x, %y
  %sum = xor <2 x i64> %x, %y
  %r = mul <2 x i64> %sum, <i64 7, i64 -3>
  br label %last
last:
  %all = sub <2 x i64> %r, %r
  %back = add <2 x i64> %all, %r
  ret <2 x i64> %back
}
define <2 x i64> @p3(<2 x i64> %x, <2 x i64> %y) noinline {
entry:
  br label %next
next:
  %kept = add <2 x i64> %x, %y
  %sum = xor <2 x i64> %x, %y
  %r = mul <2 x i64> %kept, %sum
  br label %last
last:
  %all = sub <2 x i64> %r, %y
  %back = add <2 x i64> %all, %kept
  ret <2 x i64> %back
}
define <4 x i32> @p4(<4 x i32> %x, <4 x i32> %y) noinline {
entry:
  br label %next
next:
  %kept = add <4 x i32> %x, %y
  %sum = xor <4 x i32> %x, %y
  %r = mul <4 x i32> <i32 7, i32 -3, i32 100000, i32 9>, %sum
  br label %last
last:
  %all = sub <4 x i32> %r, %r
  %back = add <4 x i32> %all, %r
  ret <4 x i32> %back
}
define <4 x i32> @p5(<4 x i32> %x, <4 x i32> %y) noinline {
entry:
  br label %next
next:
  %kept = add <4 x i32> %x, %y
  %sum = xor <4 x i32> %x, %y
  %r = mul <4 x i32> %sum, <i32 7, i32 -3, i32 100000, i32 9>
  br label %last
last:
  %all = sub <4 x i32> %r, %r
  %back = add <4 x i32> %all, %r
  ret <4 x i32> %back
}
define <4 x i32> @p6(<4 x i32> %x, <4 x i32> %y) noinline {
entry:
  br label %next
next:
  %kept = add <4 x i32> %x, %y
  %sum = xor <4 x i32> %x, %y
  %r = mul <4 x i32> %kept, %sum
  br label %last
last:
  %all = sub <4 x i32> %r, %y
  %back = add <4 x i32> %all, %kept
  ret <4 x i32> %back
}
define <8 x i16> @p7(<8 x i16> %x, <8 x i16> %y) noinline {
entry:
  br label %next
next:
  %kept = add <8 x i16> %x, %y
  %sum = xor <8 x i16> %x, %y
  %r = mul <8 x i16> <i16 7, i16 -3, i16 1000, i16 9, i16 1, i16 2, i16 3, i16 4>, %sum
  br label %last
last:
  %all = sub <8 x i16> %r, %r
  %back = add <8 x i16> %all, %r
  ret <8 x i16> %back
}
define <8 x i16> @p8(<8 x i16> %x, <8 x i16> %y) noinline {
entry:
  br label %next
next:
  %kept = add <8 x i16> %x, %y
  %sum = xor <8 x i16> %x, %y
  %r = mul <8 x i16> %sum, <i16 7, i16 -3, i16 1000, i16 9, i16 1, i16 2, i16 3, i16 4>
  br label %last
last:
  %all = sub <8 x i16> %r, %r
  %back = add <8 x i16> %all, %r
  ret <8 x i16> %back
}
define <8 x i16> @p9(<8 x i16> %x, <8 x i16> %y) noinline {
entry:
  br label %next
next:
  %kept = add <8 x i16> %x, %y
  %sum = xor <8 x i16> %x, %y
  %r = mul <8 x i16> %kept, %sum
  br label %last
last:
  %all = sub <8 x i16> %r, %y
  %back = add <8 x i16> %all, %kept
  ret <8 x i16> %back
}
define <16 x i8> @p10(<16 x i8> %x, <16 x i8> %y) noinline {
entry:
  br label %next
next:
  %kept = add <16 x i8> %x, %y
  %sum = xor <16 x i8> %x, %y
  %r = mul <16 x i8> <i8 -6, i8 -5, i8 -4, i8 -3, i8 -2, i8 -1, i8 0, i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9>, %sum
  br label %last
last:
  %all = sub <16 x i8> %r, %r
  %back = add <16 x i8> %all, %r
  ret <16 x i8> %back
}
define <16 x i8> @p11(<16 x i8> %x, <16 x i8> %y) noinline {
entry:
  br label %next
next:
  %kept = add <16 x i8> %x, %y
  %sum = xor <16 x i8> %x, %y
  %r = mul <16 x i8> %sum, <i8 -6, i8 -5, i8 -4, i8 -3, i8 -2, i8 -1, i8 0, i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9>
  br label %last
last:
  %all = sub <16 x i8> %r, %r
  %back = add <16 x i8> %all, %r
  ret <16 x i8> %back
}
define <16 x i8> @p12(<16 x i8> %x, <16 x i8> %y) noinline {
entry:
  br label %next
next:
  %kept = add <16 x i8> %x, %y
  %sum = xor <16 x i8> %x, %y
  %r = mul <16 x i8> %kept, %sum
  br label %last
last:
  %all = sub <16 x i8> %r, %y
  %back = add <16 x i8> %all, %kept
  ret <16 x i8> %back
}

define i32 @main() {
  %b0 = add i32 0, 0
  %r1 = call <2 x i64> @p1(<2 x i64> <i64 -5, i64 -2>, <2 x i64> <i64 11, i64 10>)
  %d1 = icmp ne <2 x i64> %r1, <i64 -112, i64 36>
  %m1 = bitcast <2 x i1> %d1 to i2
  %z1 = zext i2 %m1 to i32
  %b1 = or i32 %b0, %z1
  %r2 = call <2 x i64> @p2(<2 x i64> <i64 -5, i64 -2>, <2 x i64> <i64 11, i64 10>)
  %d2 = icmp ne <2 x i64> %r2, <i64 -112, i64 36>
  %m2 = bitcast <2 x i1> %d2 to i2
  %z2 = zext i2 %m2 to i32
  %b2 = or i32 %b1, %z2
  %r3 = call <2 x i64> @p3(<2 x i64> <i64 -5, i64 -2>, <2 x i64> <i64 11, i64 10>)
  %d3 = icmp ne <2 x i64> %r3, <i64 -101, i64 -98>
  %m3 = bitcast <2 x i1> %d3 to i2
  %z3 = zext i2 %m3 to i32
  %b3 = or i32 %b2, %z3
  %r4 = call <4 x i32> @p4(<4 x i32> <i32 -5, i32 -2, i32 1, i32 4>, <4 x i32> <i32 11, i32 10, i32 7, i32 2>)
  %d4 = icmp ne <4 x i32> %r4, <i32 -112, i32 36, i32 600000, i32 54>
  %m4 = bitcast <4 x i1> %d4 to i4
  %z4 = zext i4 %m4 to i32
  %b4 = or i32 %b3, %z4
  %r5 = call <4 x i32> @p5(<4 x i32> <i32 -5, i32 -2, i32 1, i32 4>, <4 x i32> <i32 11, i32 10, i32 7, i32 2>)
  %d5 = icmp ne <4 x i32> %r5, <i32 -112, i32 36, i32 600000, i32 54>
  %m5 = bitcast <4 x i1> %d5 to i4
  %z5 = zext i4 %m5 to i32
  %b5 = or i32 %b4, %z5
  %r6 = call <4 x i32> @p6(<4 x i32> <i32 -5, i32 -2, i32 1, i32 4>, <4 x i32> <i32 11, i32 10, i32 7, i32 2>)
  %d6 = icmp ne <4 x i32> %r6, <i32 -101, i32 -98, i32 49, i32 40>
  %m6 = bitcast <4 x i1> %d6 to i4
  %z6 = zext i4 %m6 to i32
  %b6 = or i32 %b5, %z6
  %r7 = call <8 x i16> @p7(<8 x i16> <i16 -5, i16 -2, i16 1, i16 4, i16 7, i16 10, i16 13, i16 16>, <8 x i16> <i16 11, i16 10, i16 7, i16 2, i16 -5, i16 -14, i16 -25, i16 -38>)
  %d7 = icmp ne <8 x i16> %r7, <i16 -112, i16 36, i16 6000, i16 54, i16 -4, i16 -16, i16 -66, i16 -216>
  %m7 = bitcast <8 x i1> %d7 to i8
  %z7 = zext i8 %m7 to i32
  %b7 = or i32 %b6, %z7
  %r8 = call <8 x i16> @p8(<8 x i16> <i16 -5, i16 -2, i16 1, i16 4, i16 7, i16 10, i16 13, i16 16>, <8 x i16> <i16 11, i16 10, i16 7, i16 2, i16 -5, i16 -14, i16 -25, i16 -38>)
  %d8 = icmp ne <8 x i16> %r8, <i16 -112, i16 36, i16 6000, i16 54, i16 -4, i16 -16, i16 -66, i16 -216>
  %m8 = bitcast <8 x i1> %d8 to i8
  %z8 = zext i8 %m8 to i32
  %b8 = or i32 %b7, %z8
  %r9 = call <8 x i16> @p9(<8 x i16> <i16 -5, i16 -2, i16 1, i16 4, i16 7, i16 10, i16 13, i16 16>, <8 x i16> <i16 11, i16 10, i16 7, i16 2, i16 -5, i16 -14, i16 -25, i16 -38>)
  %d9 = icmp ne <8 x i16> %r9, <i16 -101, i16 -98, i16 49, i16 40, i16 -1, i16 42, i16 277, i16 1204>
  %m9 = bitcast <8 x i1> %d9 to i8
  %z9 = zext i8 %m9 to i32
  %b9 = or i32 %b8, %z9
  %r10 = call <16 x i8> @p10(<16 x i8> <i8 -5, i8 -2, i8 1, i8 4, i8 7, i8 10, i8 13, i8 16, i8 19, i8 22, i8 25, i8 28, i8 31, i8 34, i8 37, i8 40>, <16 x i8> <i8 11, i8 10, i8 7, i8 2, i8 -5, i8 -14, i8 -25, i8 -38, i8 -53, i8 -70, i8 -89, i8 -110, i8 123, i8 98, i8 71, i8 42>)
  %d10 = icmp ne <16 x i8> %r10, <i8 96, i8 60, i8 -24, i8 -18, i8 8, i8 8, i8 0, i8 -54, i8 -80, i8 4, i8 -8, i8 -58, i8 88, i8 -64, i8 16, i8 18>
  %m10 = bitcast <16 x i1> %d10 to i16
  %z10 = zext i16 %m10 to i32
  %b10 = or i32 %b9, %z10
  %r11 = call <16 x i8> @p11(<16 x i8> <i8 -5, i8 -2, i8 1, i8 4, i8 7, i8 10, i8 13, i8 16, i8 19, i8 22, i8 25, i8 28, i8 31, i8 34, i8 37, i8 40>, <16 x i8> <i8 11, i8 10, i8 7, i8 2, i8 -5, i8 -14, i8 -25, i8 -38, i8 -53, i8 -70, i8 -89, i8 -110, i8 123, i8 98, i8 71, i8 42>)
  %d11 = icmp ne <16 x i8> %r11, <i8 96, i8 60, i8 -24, i8 -18, i8 8, i8 8, i8 0, i8 -54, i8 -80, i8 4, i8 -8, i8 -58, i8 88, i8 -64, i8 16, i8 18>
  %m11 = bitcast <16 x i1> %d11 to i16
  %z11 = zext i16 %m11 to i32
  %b11 = or i32 %b10, %z11
  %r12 = call <16 x i8> @p12(<16 x i8> <i8 -5, i8 -2, i8 1, i8 4, i8 7, i8 10, i8 13, i8 16, i8 19, i8 22, i8 25, i8 28, i8 31, i8 34, i8 37, i8 40>, <16 x i8> <i8 11, i8 10, i8 7, i8 2, i8 -5, i8 -14, i8 -25, i8 -38, i8 -53, i8 -70, i8 -89, i8 -110, i8 123, i8 98, i8 71, i8 42>)
  %d12 = icmp ne <16 x i8> %r12, <i8 -101, i8 -98, i8 49, i8 40, i8 -1, i8 42, i8 21, i8 -76, i8 99, i8 -42, i8 -103, i8 -96, i8 71, i8 34, i8 125, i8 -52>
  %m12 = bitcast <16 x i1> %d12 to i16
  %z12 = zext i16 %m12 to i32
  %b12 = or i32 %b11, %z12
  ret i32 %b12
}
