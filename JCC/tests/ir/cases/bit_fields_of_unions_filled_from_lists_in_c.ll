target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"u1" = internal constant [2 x i8] c"\1E\00", align 1

@"u2" = internal constant [2 x i8] c"\06\00", align 1

@"u3" = internal constant [2 x i8] c",\01", align 1

@"table" = internal constant [48 x i8] c"A\030\000\000\00\07\00\00\02A\030\000\000\00\01,\01\01A\030\000\000\00\01\1E\00\02A\030\000\000\00)\00\00\02", align 16

define dso_local i32 @"run"() {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %t0 = load i8, ptr @"u1", align 1
  %t1 = trunc i8 %t0 to i6
  %t2 = zext i6 %t1 to i32
  %t3 = load i8, ptr @"u2", align 1
  %t4 = trunc i8 %t3 to i3
  %t5 = sext i3 %t4 to i32
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t2, %t6
  %t8 = load i16, ptr @"u3", align 1
  %t9 = trunc i16 %t8 to i9
  %t10 = zext i9 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v46, align 4
  store i32 0, ptr %v47, align 4
  br label %L1
L1:
  %t12 = load i32, ptr %v47, align 4
  %t13 = icmp slt i32 %t12, 4
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load i32, ptr %v47, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = mul i64 %t15, 12
  %t17 = getelementptr inbounds i8, ptr @"table", i64 %t16
  store ptr %t17, ptr %v48, align 8
  store i32 0, ptr %v49, align 4
  br label %L5
L5:
  %t18 = load i32, ptr %v49, align 4
  %t19 = trunc i64 12 to i32
  %t20 = icmp slt i32 %t18, %t19
  br i1 %t20, label %L6, label %L8
L6:
  %t21 = load i32, ptr %v46, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = load ptr, ptr %v48, align 8
  %t24 = load i32, ptr %v49, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = zext i8 %t27 to i32
  %t29 = add nsw i32 %t22, %t28
  store i32 %t29, ptr %v46, align 4
  br label %L7
L7:
  %t30 = load i32, ptr %v49, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v49, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t32 = load i32, ptr %v47, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v47, align 4
  br label %L1
L4:
  %t34 = load i32, ptr %v46, align 4
  %t35 = and i32 %t34, 2147483647
  ret i32 %t35
}

