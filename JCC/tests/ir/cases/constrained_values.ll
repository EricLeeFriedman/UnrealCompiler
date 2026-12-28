target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"specialized" = dso_local constant [4 x i32] [i32 1, i32 2, i32 3, i32 0], align 16

@"called" = dso_local constant [7 x i32] [i32 1, i32 2, i32 1, i32 2, i32 1, i32 2, i32 1], align 16

@"formed" = dso_local constant [13 x i32] [i32 1, i32 1, i32 0, i32 1, i32 0, i32 1, i32 0, i32 1, i32 0, i32 1, i32 0, i32 1, i32 0], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v100 = alloca i32, align 4
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  %v103 = alloca i32, align 4
  store i32 0, ptr %v100, align 4
  store ptr @"specialized", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"specialized", i64 16
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v101, align 4
  %t6 = load i32, ptr %v100, align 4
  %t7 = mul i32 %t6, 4
  %t8 = load i32, ptr %v101, align 4
  %t9 = add i32 %t7, %t8
  store i32 %t9, ptr %v100, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  store ptr @"called", ptr %m2, align 8
  %t12 = getelementptr inbounds i8, ptr @"called", i64 28
  store ptr %t12, ptr %m3, align 8
  br label %L5
L5:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load ptr, ptr %m3, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %v102, align 4
  %t18 = load i32, ptr %v100, align 4
  %t19 = mul i32 %t18, 4
  %t20 = load i32, ptr %v102, align 4
  %t21 = add i32 %t19, %t20
  store i32 %t21, ptr %v100, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m2, align 8
  br label %L5
L8:
  store ptr @"formed", ptr %m4, align 8
  %t24 = getelementptr inbounds i8, ptr @"formed", i64 52
  store ptr %t24, ptr %m5, align 8
  br label %L9
L9:
  %t25 = load ptr, ptr %m4, align 8
  %t26 = load ptr, ptr %m5, align 8
  %t27 = icmp ne ptr %t25, %t26
  br i1 %t27, label %L10, label %L12
L10:
  %t28 = load ptr, ptr %m4, align 8
  %t29 = load i32, ptr %t28, align 4
  store i32 %t29, ptr %v103, align 4
  %t30 = load i32, ptr %v100, align 4
  %t31 = mul i32 %t30, 2
  %t32 = load i32, ptr %v103, align 4
  %t33 = add i32 %t31, %t32
  store i32 %t33, ptr %v100, align 4
  br label %L11
L11:
  %t34 = load ptr, ptr %m4, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  store ptr %t35, ptr %m4, align 8
  br label %L9
L12:
  %t36 = load i32, ptr %v100, align 4
  %t37 = icmp eq i32 %t36, 1664301738
  br i1 %t37, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t38 = phi i32 [ 0, %L13 ], [ 1, %L14 ]
  ret i32 %t38
}

