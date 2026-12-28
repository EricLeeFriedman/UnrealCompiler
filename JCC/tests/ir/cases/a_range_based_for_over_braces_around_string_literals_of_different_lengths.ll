target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store i32 0, ptr %v28, align 4
  store ptr @.str.0, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @.str.1, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr @.str.2, ptr %t1, align 8
  store ptr %m0, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 24
  store ptr %t2, ptr %m2, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m1, align 8
  %t4 = load ptr, ptr %m2, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m1, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v29, align 8
  %t8 = load i32, ptr %v28, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v29, align 8
  %t11 = sext i32 1 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = icmp eq i32 %t14, 0
  br i1 %t15, label %L5, label %L6
L5:
  br label %L7
L6:
  %t16 = load ptr, ptr %v29, align 8
  %t17 = sext i32 1 to i64
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = sext i8 97 to i32
  %t22 = sub nsw i32 %t20, %t21
  br label %L7
L7:
  %t23 = phi i32 [ 0, %L5 ], [ %t22, %L6 ]
  %t24 = add nsw i32 %t9, %t23
  store i32 %t24, ptr %v28, align 4
  br label %L3
L3:
  %t25 = load ptr, ptr %m1, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  store ptr %t26, ptr %m1, align 8
  br label %L1
L4:
  store ptr null, ptr %v30, align 8
  store ptr @.str.3, ptr %m3, align 8
  %t27 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr @.str.4, ptr %t27, align 8
  store ptr %m3, ptr %m4, align 8
  %t28 = getelementptr inbounds i8, ptr %m3, i64 16
  store ptr %t28, ptr %m5, align 8
  br label %L8
L8:
  %t29 = load ptr, ptr %m4, align 8
  %t30 = load ptr, ptr %m5, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L9, label %L11
L9:
  %t32 = load ptr, ptr %m4, align 8
  %t33 = load ptr, ptr %t32, align 8
  store ptr %t33, ptr %v31, align 8
  %t34 = load ptr, ptr %v31, align 8
  store ptr %t34, ptr %v30, align 8
  br label %L10
L10:
  %t35 = load ptr, ptr %m4, align 8
  %t36 = getelementptr inbounds i8, ptr %t35, i64 8
  store ptr %t36, ptr %m4, align 8
  br label %L8
L11:
  %t37 = load i32, ptr %v28, align 4
  %t38 = mul nsw i32 %t37, 10
  %t39 = load ptr, ptr %v30, align 8
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 2
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load i16, ptr %t42, align 2
  %t44 = zext i16 %t43 to i32
  %t45 = zext i16 69 to i32
  %t46 = icmp eq i32 %t44, %t45
  br i1 %t46, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t47 = phi i32 [ 1, %L12 ], [ 0, %L13 ]
  %t48 = add nsw i32 %t38, %t47
  store i32 %t48, ptr %v28, align 4
  store ptr @"?one@@YAHXZ", ptr %m6, align 8
  %t49 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr @"?two@@YAHXZ", ptr %t49, align 8
  store ptr %m6, ptr %m7, align 8
  %t50 = getelementptr inbounds i8, ptr %m6, i64 16
  store ptr %t50, ptr %m8, align 8
  br label %L15
L15:
  %t51 = load ptr, ptr %m7, align 8
  %t52 = load ptr, ptr %m8, align 8
  %t53 = icmp ne ptr %t51, %t52
  br i1 %t53, label %L16, label %L18
L16:
  %t54 = load ptr, ptr %m7, align 8
  %t55 = load ptr, ptr %t54, align 8
  store ptr %t55, ptr %v32, align 8
  %t56 = load i32, ptr %v28, align 4
  %t57 = mul nsw i32 %t56, 10
  %t58 = load ptr, ptr %v32, align 8
  %t59 = call i32 %t58()
  %t60 = add nsw i32 %t57, %t59
  store i32 %t60, ptr %v28, align 4
  br label %L17
L17:
  %t61 = load ptr, ptr %m7, align 8
  %t62 = getelementptr inbounds i8, ptr %t61, i64 8
  store ptr %t62, ptr %m7, align 8
  br label %L15
L18:
  %t63 = load i32, ptr %v28, align 4
  ret i32 %t63
}

define internal i32 @"?one@@YAHXZ"() {
L0:
  ret i32 1
}

define internal i32 @"?two@@YAHXZ"() {
L0:
  ret i32 2
}

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"cdef\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"g\00", align 1

@.str.3 = private unnamed_addr constant [7 x i16] [i16 47, i16 71, i16 97, i16 109, i16 101, i16 47, i16 0], align 2

@.str.4 = private unnamed_addr constant [9 x i16] [i16 47, i16 69, i16 110, i16 103, i16 105, i16 110, i16 101, i16 47, i16 0], align 2

