target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = call i32 @"memcmp"(ptr @"static.20.0", ptr @"static.21.1", i64 %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = sext i32 2 to i64
  %t4 = call i32 @memcmp(ptr @"static.21.1", ptr @"static.20.0", i64 %t3)
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 %t5, 5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"memcmp"(ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca i64, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i64, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  store i64 %a2, ptr %v14, align 8
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %v16, align 8
  %t1 = load ptr, ptr %v13, align 8
  store ptr %t1, ptr %v17, align 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %v18, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %v18, align 8
  %t4 = load i64, ptr %v14, align 8
  %t5 = icmp ult i64 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v16, align 8
  %t7 = load i64, ptr %v18, align 8
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = load ptr, ptr %v17, align 8
  %t11 = load i64, ptr %v18, align 8
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = zext i8 %t9 to i32
  %t15 = zext i8 %t13 to i32
  %t16 = icmp ne i32 %t14, %t15
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load ptr, ptr %v16, align 8
  %t18 = load i64, ptr %v18, align 8
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = load ptr, ptr %v17, align 8
  %t22 = load i64, ptr %v18, align 8
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  %t24 = load i8, ptr %t23, align 1
  %t25 = zext i8 %t20 to i32
  %t26 = zext i8 %t24 to i32
  %t27 = icmp slt i32 %t25, %t26
  br i1 %t27, label %L7, label %L8
L7:
  %t28 = sub nsw i32 0, 1
  br label %L9
L8:
  br label %L9
L9:
  %t29 = phi i32 [ %t28, %L7 ], [ 1, %L8 ]
  ret i32 %t29
L6:
  br label %L3
L3:
  %t30 = load i64, ptr %v18, align 8
  %t31 = add i64 %t30, 1
  store i64 %t31, ptr %v18, align 8
  br label %L1
L4:
  ret i32 0
}

$"memcmp" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ac\00", align 1

@"static.20.0" = internal constant [3 x i8] c"ab\00", align 1

@"static.21.1" = internal constant [3 x i8] c"ac\00", align 1

