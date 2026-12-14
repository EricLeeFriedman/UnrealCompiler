target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = call i32 @"wmemcmp"(ptr @"static.18.0", ptr @"static.19.1", i64 %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = sext i32 2 to i64
  %t4 = call i32 @wmemcmp(ptr @"static.19.1", ptr @"static.18.0", i64 %t3)
  %t5 = add nsw i32 %t2, %t4
  %t6 = add nsw i32 %t5, 5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"wmemcmp"(ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca i64, align 8
  %v16 = alloca i64, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  store i64 %a2, ptr %v14, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v16, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %v16, align 8
  %t2 = load i64, ptr %v14, align 8
  %t3 = icmp ult i64 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v12, align 8
  %t5 = load i64, ptr %v16, align 8
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i16, ptr %t7, align 2
  %t9 = load ptr, ptr %v13, align 8
  %t10 = load i64, ptr %v16, align 8
  %t11 = mul i64 %t10, 2
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i16, ptr %t12, align 2
  %t14 = zext i16 %t8 to i32
  %t15 = zext i16 %t13 to i32
  %t16 = icmp ne i32 %t14, %t15
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load ptr, ptr %v12, align 8
  %t18 = load i64, ptr %v16, align 8
  %t19 = mul i64 %t18, 2
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i16, ptr %t20, align 2
  %t22 = load ptr, ptr %v13, align 8
  %t23 = load i64, ptr %v16, align 8
  %t24 = mul i64 %t23, 2
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i16, ptr %t25, align 2
  %t27 = zext i16 %t21 to i32
  %t28 = zext i16 %t26 to i32
  %t29 = icmp slt i32 %t27, %t28
  br i1 %t29, label %L7, label %L8
L7:
  %t30 = sub nsw i32 0, 1
  br label %L9
L8:
  br label %L9
L9:
  %t31 = phi i32 [ %t30, %L7 ], [ 1, %L8 ]
  ret i32 %t31
L6:
  br label %L3
L3:
  %t32 = load i64, ptr %v16, align 8
  %t33 = add i64 %t32, 1
  store i64 %t33, ptr %v16, align 8
  br label %L1
L4:
  ret i32 0
}

$"wmemcmp" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

@.str.1 = private unnamed_addr constant [3 x i16] [i16 97, i16 99, i16 0], align 2

@"static.18.0" = internal constant [6 x i8] c"a\00b\00\00\00", align 2

@"static.19.1" = internal constant [6 x i8] c"a\00c\00\00\00", align 2

