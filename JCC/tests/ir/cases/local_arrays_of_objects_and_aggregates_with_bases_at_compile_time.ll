target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a_@n0@@3PAHA" = dso_local global [18136 x i8] zeroinitializer, align 16

@"?a_@n1@@3PAHA" = dso_local global [11 x i32] zeroinitializer, align 16

@"?a_@n2@@3PAHA" = dso_local global [32 x i32] zeroinitializer, align 16

@"?a_@n3@@3PAHA" = dso_local global [32 x i32] zeroinitializer, align 16

@"?a_@n4@@3PAHA" = dso_local global [17800 x i8] zeroinitializer, align 16

@"?a_@n5@@3PAHA" = dso_local global [25396 x i8] zeroinitializer, align 16

@"?a_@n6@@3PAHA" = dso_local global [123 x i32] zeroinitializer, align 16

@"?a_@n7@@3PAHA" = dso_local global [46 x i32] zeroinitializer, align 16

@"?g@n8@@3UH@1@B" = internal constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"?g2@n8@@3QBUH@1@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?a_@n8@@3PAHA" = dso_local global [1463 x i32] zeroinitializer, align 16

@"?a_@n9@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 18136, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 44, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 128, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 128, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 17800, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 25396, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 492, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 184, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 5852, %t0
  %t2 = getelementptr inbounds i8, ptr @"?g@n8@@3UH@1@B", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t1, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 16, %t0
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
  ret i32 %t18
}

