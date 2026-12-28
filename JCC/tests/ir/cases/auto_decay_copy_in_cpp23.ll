target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 3, align 4

@"?cr@@3AEBHEB" = dso_local constant ptr @"?g@@3HA", align 8

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t0, ptr %v16, align 4
  store i32 4, ptr %v17, align 4
  %t1 = load i32, ptr @"?g@@3HA", align 4
  %t2 = load ptr, ptr @"?cr@@3AEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v18, align 4
  store ptr @.str.0, ptr %v19, align 8
  %t5 = load i32, ptr %v16, align 4
  %t6 = load i32, ptr %v17, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v18, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr @"?g@@3HA", align 4
  %t11 = call i32 @"?twice@@YAHH@Z"(i32 %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v19, align 8
  %t14 = sext i32 0 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = sext i8 104 to i32
  %t19 = icmp eq i32 %t17, %t18
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t12, %t20
  ret i32 %t21
}

@.str.0 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

