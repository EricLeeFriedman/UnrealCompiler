target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a_@n0@@3PAHA" = dso_local global [49256 x i8] zeroinitializer, align 16

@"?a_@n1@@3PAHA" = dso_local global [1025328 x i8] zeroinitializer, align 16

@"?a_@n2@@3PAHA" = dso_local global [89732 x i8] zeroinitializer, align 16

@"?a_@n3@@3PAHA" = dso_local global [388880 x i8] zeroinitializer, align 16

@"?a_@n4@@3PAHA" = dso_local global [204 x i32] zeroinitializer, align 16

@"?a_@n5@@3PAHA" = dso_local global [2526 x i32] zeroinitializer, align 16

@"?a_@n6@@3PAHA" = dso_local global [889332 x i8] zeroinitializer, align 16

@"?a_@n7@@3PAHA" = dso_local global [893020 x i8] zeroinitializer, align 16

@"?a_@n8@@3PAHA" = dso_local global [3270 x i32] zeroinitializer, align 16

@"?a_@n9@@3PAHA" = dso_local global [171032 x i8] zeroinitializer, align 16

@"?a_@n10@@3PAHA" = dso_local global [12921284 x i8] zeroinitializer, align 16

@"?a_@n11@@3PAHA" = dso_local global [3444 x i32] zeroinitializer, align 16

@"?a_@n12@@3PAHA" = dso_local global [157628 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 49256, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 1025328, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 89732, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 388880, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 816, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 10104, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 889332, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 893020, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 13080, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 171032, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 12921284, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 13776, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 157628, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?run@n2@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?run@n3@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?run@n4@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?run@n5@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?run@n6@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?run@n7@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?run@n8@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"?run@n9@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"?run@n10@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?run@n11@@YAHXZ"()
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?run@n12@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

