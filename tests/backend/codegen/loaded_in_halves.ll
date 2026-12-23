; Numbers put together from halves that are beside each other in memory, which one load reads: only when the halves are
; in that order, belong together and are both still what is in memory.
target triple = "x86_64-pc-windows-msvc"

@bytes = global [8 x i8] c"\01\02\03\04\05\06\07\88", align 8

define i16 @beside8(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i8, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 1
  %high = load i8, ptr %b, align 1
  %x = zext i8 %low to i16
  %y = zext i8 %high to i16
  %z = shl i16 %y, 8
  %r = or i16 %z, %x
  ret i16 %r
}

define i16 @other_way8(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 1
  %low = load i8, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 0
  %high = load i8, ptr %b, align 1
  %x = zext i8 %low to i16
  %y = zext i8 %high to i16
  %z = shl i16 %y, 8
  %r = or i16 %z, %x
  ret i16 %r
}

define i16 @twice8(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i8, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 0
  %high = load i8, ptr %b, align 1
  %x = zext i8 %low to i16
  %y = zext i8 %high to i16
  %z = shl i16 %y, 8
  %r = or i16 %z, %x
  ret i16 %r
}

define i16 @changed8(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i8, ptr %a, align 1
  store i8 0, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 1
  %high = load i8, ptr %b, align 1
  %x = zext i8 %low to i16
  %y = zext i8 %high to i16
  %z = shl i16 %y, 8
  %r = or i16 %z, %x
  ret i16 %r
}

define i16 @apart8(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i8, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 2
  %high = load i8, ptr %b, align 1
  %x = zext i8 %low to i16
  %y = zext i8 %high to i16
  %z = shl i16 %y, 8
  %r = or i16 %z, %x
  ret i16 %r
}

define i32 @beside16(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i16, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 2
  %high = load i16, ptr %b, align 1
  %x = zext i16 %low to i32
  %y = zext i16 %high to i32
  %z = shl i32 %y, 16
  %r = or i32 %z, %x
  ret i32 %r
}

define i32 @other_way16(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 2
  %low = load i16, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 0
  %high = load i16, ptr %b, align 1
  %x = zext i16 %low to i32
  %y = zext i16 %high to i32
  %z = shl i32 %y, 16
  %r = or i32 %z, %x
  ret i32 %r
}

define i32 @twice16(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i16, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 0
  %high = load i16, ptr %b, align 1
  %x = zext i16 %low to i32
  %y = zext i16 %high to i32
  %z = shl i32 %y, 16
  %r = or i32 %z, %x
  ret i32 %r
}

define i32 @changed16(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i16, ptr %a, align 1
  store i16 0, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 2
  %high = load i16, ptr %b, align 1
  %x = zext i16 %low to i32
  %y = zext i16 %high to i32
  %z = shl i32 %y, 16
  %r = or i32 %z, %x
  ret i32 %r
}

define i32 @apart16(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i16, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 4
  %high = load i16, ptr %b, align 1
  %x = zext i16 %low to i32
  %y = zext i16 %high to i32
  %z = shl i32 %y, 16
  %r = or i32 %z, %x
  ret i32 %r
}

define i64 @beside32(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i32, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 4
  %high = load i32, ptr %b, align 1
  %x = zext i32 %low to i64
  %y = zext i32 %high to i64
  %z = shl i64 %y, 32
  %r = or i64 %z, %x
  ret i64 %r
}

define i64 @other_way32(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 4
  %low = load i32, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 0
  %high = load i32, ptr %b, align 1
  %x = zext i32 %low to i64
  %y = zext i32 %high to i64
  %z = shl i64 %y, 32
  %r = or i64 %z, %x
  ret i64 %r
}

define i64 @twice32(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i32, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 0
  %high = load i32, ptr %b, align 1
  %x = zext i32 %low to i64
  %y = zext i32 %high to i64
  %z = shl i64 %y, 32
  %r = or i64 %z, %x
  ret i64 %r
}

define i64 @changed32(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 0
  %low = load i32, ptr %a, align 1
  store i32 0, ptr %a, align 1
  %b = getelementptr i8, ptr %p, i64 4
  %high = load i32, ptr %b, align 1
  %x = zext i32 %low to i64
  %y = zext i32 %high to i64
  %z = shl i64 %y, 32
  %r = or i64 %z, %x
  ret i64 %r
}

define i32 @main() {
  %n0 = add i32 0, 0
  store i64 -8644934341102468607, ptr @bytes
  %v0 = call i16 @beside8(ptr @bytes)
  %c0 = icmp ne i16 %v0, 513
  %z0 = zext i1 %c0 to i32
  %n1 = add i32 %n0, %z0
  store i64 -8644934341102468607, ptr @bytes
  %v1 = call i16 @other_way8(ptr @bytes)
  %c1 = icmp ne i16 %v1, 258
  %z1 = zext i1 %c1 to i32
  %n2 = add i32 %n1, %z1
  store i64 -8644934341102468607, ptr @bytes
  %v2 = call i16 @twice8(ptr @bytes)
  %c2 = icmp ne i16 %v2, 257
  %z2 = zext i1 %c2 to i32
  %n3 = add i32 %n2, %z2
  store i64 -8644934341102468607, ptr @bytes
  %v3 = call i16 @changed8(ptr @bytes)
  %c3 = icmp ne i16 %v3, 513
  %z3 = zext i1 %c3 to i32
  %n4 = add i32 %n3, %z3
  store i64 -8644934341102468607, ptr @bytes
  %v4 = call i16 @apart8(ptr @bytes)
  %c4 = icmp ne i16 %v4, 769
  %z4 = zext i1 %c4 to i32
  %n5 = add i32 %n4, %z4
  store i64 -8644934341102468607, ptr @bytes
  %v5 = call i32 @beside16(ptr @bytes)
  %c5 = icmp ne i32 %v5, 67305985
  %z5 = zext i1 %c5 to i32
  %n6 = add i32 %n5, %z5
  store i64 -8644934341102468607, ptr @bytes
  %v6 = call i32 @other_way16(ptr @bytes)
  %c6 = icmp ne i32 %v6, 33620995
  %z6 = zext i1 %c6 to i32
  %n7 = add i32 %n6, %z6
  store i64 -8644934341102468607, ptr @bytes
  %v7 = call i32 @twice16(ptr @bytes)
  %c7 = icmp ne i32 %v7, 33620481
  %z7 = zext i1 %c7 to i32
  %n8 = add i32 %n7, %z7
  store i64 -8644934341102468607, ptr @bytes
  %v8 = call i32 @changed16(ptr @bytes)
  %c8 = icmp ne i32 %v8, 67305985
  %z8 = zext i1 %c8 to i32
  %n9 = add i32 %n8, %z8
  store i64 -8644934341102468607, ptr @bytes
  %v9 = call i32 @apart16(ptr @bytes)
  %c9 = icmp ne i32 %v9, 100991489
  %z9 = zext i1 %c9 to i32
  %n10 = add i32 %n9, %z9
  store i64 -8644934341102468607, ptr @bytes
  %v10 = call i64 @beside32(ptr @bytes)
  %c10 = icmp ne i64 %v10, -8644934341102468607
  %z10 = zext i1 %c10 to i32
  %n11 = add i32 %n10, %z10
  store i64 -8644934341102468607, ptr @bytes
  %v11 = call i64 @other_way32(ptr @bytes)
  %c11 = icmp ne i64 %v11, 289077006682228229
  %z11 = zext i1 %c11 to i32
  %n12 = add i32 %n11, %z11
  store i64 -8644934341102468607, ptr @bytes
  %v12 = call i64 @twice32(ptr @bytes)
  %c12 = icmp ne i64 %v12, 289077004467372545
  %z12 = zext i1 %c12 to i32
  %n13 = add i32 %n12, %z12
  store i64 -8644934341102468607, ptr @bytes
  %v13 = call i64 @changed32(ptr @bytes)
  %c13 = icmp ne i64 %v13, -8644934341102468607
  %z13 = zext i1 %c13 to i32
  %n14 = add i32 %n13, %z13
  ret i32 %n14
}
