; "c ? 8 : 0" and "c ? 0 : 8", for each width and each kind of condition: the condition moved up, or its opposite.
target triple = "x86_64-pc-windows-msvc"
@wrong = global i32 0
define void @check(i64 %is, i64 %want) noinline {
  %d = icmp ne i64 %is, %want
  %z = zext i1 %d to i32
  %o = load i32, ptr @wrong
  %n = or i32 %o, %z
  store i32 %n, ptr @wrong
  ret void
}
define i64 @less_8_7_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i8 -128, i8 0
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @less_8_7_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i8 0, i8 -128
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @less_16_9_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i16 512, i16 0
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @less_16_9_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i16 0, i16 512
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @less_32_31_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i32 -2147483648, i32 0
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @less_32_31_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i32 0, i32 -2147483648
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @less_64_3_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i64 8, i64 0
  ret i64 %s
}
define i64 @less_64_3_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i64 0, i64 8
  ret i64 %s
}
define i64 @less_64_40_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i64 1099511627776, i64 0
  ret i64 %s
}
define i64 @less_64_40_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i64 0, i64 1099511627776
  ret i64 %s
}
define i64 @less_64_63_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i64 -9223372036854775808, i64 0
  ret i64 %s
}
define i64 @less_64_63_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = icmp slt i32 %a, %b
  %s = select i1 %c, i64 0, i64 -9223372036854775808
  ret i64 %s
}
define i64 @same_8_7_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i8 -128, i8 0
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @same_8_7_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i8 0, i8 -128
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @same_16_9_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i16 512, i16 0
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @same_16_9_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i16 0, i16 512
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @same_32_31_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i32 -2147483648, i32 0
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @same_32_31_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i32 0, i32 -2147483648
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @same_64_3_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i64 8, i64 0
  ret i64 %s
}
define i64 @same_64_3_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i64 0, i64 8
  ret i64 %s
}
define i64 @same_64_40_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i64 1099511627776, i64 0
  ret i64 %s
}
define i64 @same_64_40_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i64 0, i64 1099511627776
  ret i64 %s
}
define i64 @same_64_63_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i64 -9223372036854775808, i64 0
  ret i64 %s
}
define i64 @same_64_63_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp oeq double %x, %y
  %s = select i1 %c, i64 0, i64 -9223372036854775808
  ret i64 %s
}
define i64 @not_same_8_7_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i8 -128, i8 0
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @not_same_8_7_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i8 0, i8 -128
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @not_same_16_9_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i16 512, i16 0
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @not_same_16_9_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i16 0, i16 512
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @not_same_32_31_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i32 -2147483648, i32 0
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @not_same_32_31_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i32 0, i32 -2147483648
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @not_same_64_3_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i64 8, i64 0
  ret i64 %s
}
define i64 @not_same_64_3_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i64 0, i64 8
  ret i64 %s
}
define i64 @not_same_64_40_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i64 1099511627776, i64 0
  ret i64 %s
}
define i64 @not_same_64_40_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i64 0, i64 1099511627776
  ret i64 %s
}
define i64 @not_same_64_63_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i64 -9223372036854775808, i64 0
  ret i64 %s
}
define i64 @not_same_64_63_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = fcmp une double %x, %y
  %s = select i1 %c, i64 0, i64 -9223372036854775808
  ret i64 %s
}
define i64 @given_8_7_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i8 -128, i8 0
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @given_8_7_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i8 0, i8 -128
  %r = zext i8 %s to i64
  ret i64 %r
}
define i64 @given_16_9_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i16 512, i16 0
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @given_16_9_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i16 0, i16 512
  %r = zext i16 %s to i64
  ret i64 %r
}
define i64 @given_32_31_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i32 -2147483648, i32 0
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @given_32_31_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i32 0, i32 -2147483648
  %r = zext i32 %s to i64
  ret i64 %r
}
define i64 @given_64_3_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i64 8, i64 0
  ret i64 %s
}
define i64 @given_64_3_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i64 0, i64 8
  ret i64 %s
}
define i64 @given_64_40_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i64 1099511627776, i64 0
  ret i64 %s
}
define i64 @given_64_40_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i64 0, i64 1099511627776
  ret i64 %s
}
define i64 @given_64_63_0(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i64 -9223372036854775808, i64 0
  ret i64 %s
}
define i64 @given_64_63_1(i32 %a, i32 %b, double %x, double %y) noinline {
  %c = trunc i32 %a to i1
  %s = select i1 %c, i64 0, i64 -9223372036854775808
  ret i64 %s
}
define i32 @main() {
  %r0 = call i64 @less_8_7_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r0, i64 128)
  %r1 = call i64 @less_8_7_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r1, i64 0)
  %r2 = call i64 @less_8_7_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r2, i64 0)
  %r3 = call i64 @less_8_7_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r3, i64 0)
  %r4 = call i64 @less_8_7_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r4, i64 128)
  %r5 = call i64 @less_8_7_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r5, i64 128)
  %r6 = call i64 @less_16_9_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r6, i64 512)
  %r7 = call i64 @less_16_9_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r7, i64 0)
  %r8 = call i64 @less_16_9_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r8, i64 0)
  %r9 = call i64 @less_16_9_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r9, i64 0)
  %r10 = call i64 @less_16_9_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r10, i64 512)
  %r11 = call i64 @less_16_9_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r11, i64 512)
  %r12 = call i64 @less_32_31_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r12, i64 2147483648)
  %r13 = call i64 @less_32_31_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r13, i64 0)
  %r14 = call i64 @less_32_31_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r14, i64 0)
  %r15 = call i64 @less_32_31_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r15, i64 0)
  %r16 = call i64 @less_32_31_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r16, i64 2147483648)
  %r17 = call i64 @less_32_31_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r17, i64 2147483648)
  %r18 = call i64 @less_64_3_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r18, i64 8)
  %r19 = call i64 @less_64_3_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r19, i64 0)
  %r20 = call i64 @less_64_3_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r20, i64 0)
  %r21 = call i64 @less_64_3_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r21, i64 0)
  %r22 = call i64 @less_64_3_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r22, i64 8)
  %r23 = call i64 @less_64_3_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r23, i64 8)
  %r24 = call i64 @less_64_40_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r24, i64 1099511627776)
  %r25 = call i64 @less_64_40_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r25, i64 0)
  %r26 = call i64 @less_64_40_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r26, i64 0)
  %r27 = call i64 @less_64_40_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r27, i64 0)
  %r28 = call i64 @less_64_40_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r28, i64 1099511627776)
  %r29 = call i64 @less_64_40_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r29, i64 1099511627776)
  %r30 = call i64 @less_64_63_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r30, i64 -9223372036854775808)
  %r31 = call i64 @less_64_63_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r31, i64 0)
  %r32 = call i64 @less_64_63_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r32, i64 0)
  %r33 = call i64 @less_64_63_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r33, i64 0)
  %r34 = call i64 @less_64_63_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r34, i64 -9223372036854775808)
  %r35 = call i64 @less_64_63_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r35, i64 -9223372036854775808)
  %r36 = call i64 @same_8_7_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r36, i64 128)
  %r37 = call i64 @same_8_7_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r37, i64 0)
  %r38 = call i64 @same_8_7_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r38, i64 0)
  %r39 = call i64 @same_8_7_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r39, i64 0)
  %r40 = call i64 @same_8_7_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r40, i64 128)
  %r41 = call i64 @same_8_7_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r41, i64 128)
  %r42 = call i64 @same_16_9_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r42, i64 512)
  %r43 = call i64 @same_16_9_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r43, i64 0)
  %r44 = call i64 @same_16_9_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r44, i64 0)
  %r45 = call i64 @same_16_9_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r45, i64 0)
  %r46 = call i64 @same_16_9_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r46, i64 512)
  %r47 = call i64 @same_16_9_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r47, i64 512)
  %r48 = call i64 @same_32_31_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r48, i64 2147483648)
  %r49 = call i64 @same_32_31_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r49, i64 0)
  %r50 = call i64 @same_32_31_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r50, i64 0)
  %r51 = call i64 @same_32_31_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r51, i64 0)
  %r52 = call i64 @same_32_31_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r52, i64 2147483648)
  %r53 = call i64 @same_32_31_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r53, i64 2147483648)
  %r54 = call i64 @same_64_3_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r54, i64 8)
  %r55 = call i64 @same_64_3_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r55, i64 0)
  %r56 = call i64 @same_64_3_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r56, i64 0)
  %r57 = call i64 @same_64_3_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r57, i64 0)
  %r58 = call i64 @same_64_3_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r58, i64 8)
  %r59 = call i64 @same_64_3_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r59, i64 8)
  %r60 = call i64 @same_64_40_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r60, i64 1099511627776)
  %r61 = call i64 @same_64_40_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r61, i64 0)
  %r62 = call i64 @same_64_40_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r62, i64 0)
  %r63 = call i64 @same_64_40_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r63, i64 0)
  %r64 = call i64 @same_64_40_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r64, i64 1099511627776)
  %r65 = call i64 @same_64_40_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r65, i64 1099511627776)
  %r66 = call i64 @same_64_63_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r66, i64 -9223372036854775808)
  %r67 = call i64 @same_64_63_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r67, i64 0)
  %r68 = call i64 @same_64_63_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r68, i64 0)
  %r69 = call i64 @same_64_63_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r69, i64 0)
  %r70 = call i64 @same_64_63_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r70, i64 -9223372036854775808)
  %r71 = call i64 @same_64_63_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r71, i64 -9223372036854775808)
  %r72 = call i64 @not_same_8_7_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r72, i64 0)
  %r73 = call i64 @not_same_8_7_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r73, i64 128)
  %r74 = call i64 @not_same_8_7_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r74, i64 128)
  %r75 = call i64 @not_same_8_7_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r75, i64 128)
  %r76 = call i64 @not_same_8_7_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r76, i64 0)
  %r77 = call i64 @not_same_8_7_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r77, i64 0)
  %r78 = call i64 @not_same_16_9_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r78, i64 0)
  %r79 = call i64 @not_same_16_9_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r79, i64 512)
  %r80 = call i64 @not_same_16_9_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r80, i64 512)
  %r81 = call i64 @not_same_16_9_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r81, i64 512)
  %r82 = call i64 @not_same_16_9_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r82, i64 0)
  %r83 = call i64 @not_same_16_9_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r83, i64 0)
  %r84 = call i64 @not_same_32_31_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r84, i64 0)
  %r85 = call i64 @not_same_32_31_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r85, i64 2147483648)
  %r86 = call i64 @not_same_32_31_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r86, i64 2147483648)
  %r87 = call i64 @not_same_32_31_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r87, i64 2147483648)
  %r88 = call i64 @not_same_32_31_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r88, i64 0)
  %r89 = call i64 @not_same_32_31_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r89, i64 0)
  %r90 = call i64 @not_same_64_3_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r90, i64 0)
  %r91 = call i64 @not_same_64_3_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r91, i64 8)
  %r92 = call i64 @not_same_64_3_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r92, i64 8)
  %r93 = call i64 @not_same_64_3_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r93, i64 8)
  %r94 = call i64 @not_same_64_3_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r94, i64 0)
  %r95 = call i64 @not_same_64_3_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r95, i64 0)
  %r96 = call i64 @not_same_64_40_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r96, i64 0)
  %r97 = call i64 @not_same_64_40_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r97, i64 1099511627776)
  %r98 = call i64 @not_same_64_40_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r98, i64 1099511627776)
  %r99 = call i64 @not_same_64_40_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r99, i64 1099511627776)
  %r100 = call i64 @not_same_64_40_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r100, i64 0)
  %r101 = call i64 @not_same_64_40_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r101, i64 0)
  %r102 = call i64 @not_same_64_63_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r102, i64 0)
  %r103 = call i64 @not_same_64_63_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r103, i64 -9223372036854775808)
  %r104 = call i64 @not_same_64_63_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r104, i64 -9223372036854775808)
  %r105 = call i64 @not_same_64_63_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r105, i64 -9223372036854775808)
  %r106 = call i64 @not_same_64_63_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r106, i64 0)
  %r107 = call i64 @not_same_64_63_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r107, i64 0)
  %r108 = call i64 @given_8_7_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r108, i64 128)
  %r109 = call i64 @given_8_7_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r109, i64 128)
  %r110 = call i64 @given_8_7_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r110, i64 0)
  %r111 = call i64 @given_8_7_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r111, i64 0)
  %r112 = call i64 @given_8_7_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r112, i64 0)
  %r113 = call i64 @given_8_7_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r113, i64 128)
  %r114 = call i64 @given_16_9_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r114, i64 512)
  %r115 = call i64 @given_16_9_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r115, i64 512)
  %r116 = call i64 @given_16_9_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r116, i64 0)
  %r117 = call i64 @given_16_9_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r117, i64 0)
  %r118 = call i64 @given_16_9_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r118, i64 0)
  %r119 = call i64 @given_16_9_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r119, i64 512)
  %r120 = call i64 @given_32_31_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r120, i64 2147483648)
  %r121 = call i64 @given_32_31_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r121, i64 2147483648)
  %r122 = call i64 @given_32_31_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r122, i64 0)
  %r123 = call i64 @given_32_31_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r123, i64 0)
  %r124 = call i64 @given_32_31_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r124, i64 0)
  %r125 = call i64 @given_32_31_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r125, i64 2147483648)
  %r126 = call i64 @given_64_3_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r126, i64 8)
  %r127 = call i64 @given_64_3_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r127, i64 8)
  %r128 = call i64 @given_64_3_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r128, i64 0)
  %r129 = call i64 @given_64_3_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r129, i64 0)
  %r130 = call i64 @given_64_3_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r130, i64 0)
  %r131 = call i64 @given_64_3_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r131, i64 8)
  %r132 = call i64 @given_64_40_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r132, i64 1099511627776)
  %r133 = call i64 @given_64_40_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r133, i64 1099511627776)
  %r134 = call i64 @given_64_40_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r134, i64 0)
  %r135 = call i64 @given_64_40_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r135, i64 0)
  %r136 = call i64 @given_64_40_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r136, i64 0)
  %r137 = call i64 @given_64_40_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r137, i64 1099511627776)
  %r138 = call i64 @given_64_63_0(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r138, i64 -9223372036854775808)
  %r139 = call i64 @given_64_63_0(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r139, i64 -9223372036854775808)
  %r140 = call i64 @given_64_63_0(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r140, i64 0)
  %r141 = call i64 @given_64_63_1(i32 3, i32 5, double 1.0, double 1.0)
  call void @check(i64 %r141, i64 0)
  %r142 = call i64 @given_64_63_1(i32 5, i32 3, double 1.0, double 2.0)
  call void @check(i64 %r142, i64 0)
  %r143 = call i64 @given_64_63_1(i32 4, i32 4, double 0x7FF8000000000000, double 1.0)
  call void @check(i64 %r143, i64 -9223372036854775808)
  %w = load i32, ptr @wrong
  ret i32 %w
}
