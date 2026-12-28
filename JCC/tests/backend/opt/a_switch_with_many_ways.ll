; A function with 70 cases in a switch, looked at for what a constant argument saves: the table of its ways grows
; meanwhile, and what it grew into is not used once that memory is given back.
target triple = "x86_64-pc-windows-msvc"

define internal i32 @many(i32 %x, i32 %k) {
entry:
  switch i32 %x, label %rest [
    i32 0, label %c0
    i32 1, label %c1
    i32 2, label %c1
    i32 3, label %c0
    i32 4, label %c1
    i32 5, label %c1
    i32 6, label %c0
    i32 7, label %c2
    i32 8, label %c2
    i32 9, label %c1
    i32 10, label %c2
    i32 11, label %c2
    i32 12, label %c1
    i32 13, label %c2
    i32 14, label %c0
    i32 15, label %c2
    i32 16, label %c0
    i32 17, label %c0
    i32 18, label %c2
    i32 19, label %c0
    i32 20, label %c0
    i32 21, label %c0
    i32 22, label %c1
    i32 23, label %c1
    i32 24, label %c0
    i32 25, label %c1
    i32 26, label %c1
    i32 27, label %c0
    i32 28, label %c2
    i32 29, label %c2
    i32 30, label %c1
    i32 31, label %c2
    i32 32, label %c2
    i32 33, label %c1
    i32 34, label %c2
    i32 35, label %c0
    i32 36, label %c2
    i32 37, label %c0
    i32 38, label %c0
    i32 39, label %c2
    i32 40, label %c0
    i32 41, label %c0
    i32 42, label %c0
    i32 43, label %c1
    i32 44, label %c1
    i32 45, label %c0
    i32 46, label %c1
    i32 47, label %c1
    i32 48, label %c0
    i32 49, label %c2
    i32 50, label %c2
    i32 51, label %c1
    i32 52, label %c2
    i32 53, label %c2
    i32 54, label %c1
    i32 55, label %c2
    i32 56, label %c0
    i32 57, label %c2
    i32 58, label %c0
    i32 59, label %c0
    i32 60, label %c2
    i32 61, label %c0
    i32 62, label %c0
    i32 63, label %c0
    i32 64, label %c1
    i32 65, label %c1
    i32 66, label %c0
    i32 67, label %c1
    i32 68, label %c1
    i32 69, label %c0
  ]
c0:
  %v0 = mul i32 %k, 3
  %w0 = xor i32 %v0, %x
  ret i32 %w0
c1:
  %v1 = mul i32 %k, 10
  %w1 = xor i32 %v1, %x
  ret i32 %w1
c2:
  %v2 = mul i32 %k, 17
  %w2 = xor i32 %v2, %x
  ret i32 %w2
rest:
  %r0 = add i32 %x, %k
  %r1 = xor i32 %r0, %k
  %r2 = mul i32 %r1, %x
  %r3 = xor i32 %r2, %x
  %r4 = mul i32 %r3, %k
  %r5 = xor i32 %r4, %x
  %r6 = mul i32 %r5, %x
  %r7 = xor i32 %r6, %k
  %r8 = mul i32 %r7, %x
  %r9 = xor i32 %r8, %x
  %r10 = mul i32 %r9, %k
  %r11 = xor i32 %r10, %x
  %r12 = mul i32 %r11, %x
  %r13 = xor i32 %r12, %k
  %r14 = mul i32 %r13, %x
  %r15 = xor i32 %r14, %x
  %r16 = mul i32 %r15, %k
  %r17 = xor i32 %r16, %x
  %r18 = mul i32 %r17, %x
  %r19 = xor i32 %r18, %k
  %r20 = mul i32 %r19, %x
  %r21 = xor i32 %r20, %x
  %r22 = mul i32 %r21, %k
  %r23 = xor i32 %r22, %x
  %r24 = mul i32 %r23, %x
  %r25 = xor i32 %r24, %k
  %r26 = mul i32 %r25, %x
  %r27 = xor i32 %r26, %x
  %r28 = mul i32 %r27, %k
  %r29 = xor i32 %r28, %x
  %r30 = mul i32 %r29, %x
  %r31 = xor i32 %r30, %k
  %r32 = mul i32 %r31, %x
  %r33 = xor i32 %r32, %x
  %r34 = mul i32 %r33, %k
  %r35 = xor i32 %r34, %x
  %r36 = mul i32 %r35, %x
  %r37 = xor i32 %r36, %k
  %r38 = mul i32 %r37, %x
  %r39 = xor i32 %r38, %x
  %r40 = mul i32 %r39, %k
  %r41 = xor i32 %r40, %x
  %r42 = mul i32 %r41, %x
  %r43 = xor i32 %r42, %k
  %r44 = mul i32 %r43, %x
  %r45 = xor i32 %r44, %x
  %r46 = mul i32 %r45, %k
  %r47 = xor i32 %r46, %x
  %r48 = mul i32 %r47, %x
  %r49 = xor i32 %r48, %k
  %r50 = mul i32 %r49, %x
  %r51 = xor i32 %r50, %x
  %r52 = mul i32 %r51, %k
  %r53 = xor i32 %r52, %x
  %r54 = mul i32 %r53, %x
  %r55 = xor i32 %r54, %k
  %r56 = mul i32 %r55, %x
  %r57 = xor i32 %r56, %x
  %r58 = mul i32 %r57, %k
  %r59 = xor i32 %r58, %x
  %r60 = mul i32 %r59, %x
  ret i32 %r60
}

define i32 @main() {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %i1, %loop ]
  %s = phi i32 [ 0, %entry ], [ %s2, %loop ]
  %a = call i32 @many(i32 %i, i32 5)
  %low = and i32 %s, 511
  %b = call i32 @many(i32 %low, i32 9)
  %s1 = add i32 %s, %a
  %s2 = xor i32 %s1, %b
  %i1 = add i32 %i, 1
  %more = icmp ult i32 %i1, 90
  br i1 %more, label %loop, label %done
done:
  %wrong = icmp ne i32 %s2, 1993205326
  %r = zext i1 %wrong to i32
  ret i32 %r
}
