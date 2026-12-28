target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@rows@@3QAY02$$CBHA" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?all@rows@@3QBHB" = dso_local constant [31 x i32] [i32 4, i32 4, i32 4, i32 4, i32 4, i32 5, i32 5, i32 25, i32 2, i32 25, i32 1, i32 7, i32 3, i32 123456, i32 123456, i32 456, i32 456, i32 456, i32 9, i32 9, i32 5, i32 14, i32 85, i32 85, i32 76, i32 9, i32 5, i32 5, i32 11, i32 5, i32 1], align 16

@"?expected@rows@@3QBHB" = internal constant [31 x i32] [i32 4, i32 4, i32 4, i32 4, i32 4, i32 5, i32 5, i32 25, i32 2, i32 25, i32 1, i32 7, i32 3, i32 123456, i32 123456, i32 456, i32 456, i32 456, i32 9, i32 9, i32 5, i32 14, i32 85, i32 85, i32 76, i32 9, i32 5, i32 5, i32 11, i32 5, i32 1], align 16

@"?all@references@@3QBHB" = dso_local constant [33 x i32] [i32 5, i32 2, i32 3, i32 7, i32 10, i32 9, i32 6, i32 6, i32 98, i32 1345, i32 1345, i32 8, i32 8, i32 32, i32 8, i32 8, i32 2, i32 406, i32 406, i32 56, i32 20100, i32 97, i32 5, i32 4, i32 3208, i32 15, i32 98, i32 5, i32 5, i32 23, i32 23, i32 43, i32 2], align 16

@"?expected@references@@3QBHB" = internal constant [33 x i32] [i32 5, i32 2, i32 3, i32 7, i32 10, i32 9, i32 6, i32 6, i32 98, i32 1345, i32 1345, i32 8, i32 8, i32 32, i32 8, i32 8, i32 2, i32 406, i32 406, i32 56, i32 20100, i32 97, i32 5, i32 4, i32 3208, i32 15, i32 98, i32 5, i32 5, i32 23, i32 23, i32 43, i32 2], align 16

@"?known@@3QBHB" = internal constant [2 x i32] [i32 0, i32 0], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v263 = alloca i32, align 4
  %v264 = alloca i32, align 4
  %v265 = alloca i32, align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?known@@3QBHB", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v263, align 4
  store i32 0, ptr %v264, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v264, align 4
  %t5 = udiv i64 124, 4
  %t6 = trunc i64 %t5 to i32
  %t7 = icmp slt i32 %t4, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load i32, ptr %v264, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?all@rows@@3QBHB", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr %v264, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?expected@rows@@3QBHB", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t12, %t17
  %t19 = load i32, ptr %v263, align 4
  %t20 = zext i1 %t18 to i32
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v263, align 4
  br label %L3
L3:
  %t22 = load i32, ptr %v264, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v264, align 4
  br label %L1
L4:
  store i32 0, ptr %v265, align 4
  br label %L5
L5:
  %t24 = load i32, ptr %v265, align 4
  %t25 = udiv i64 132, 4
  %t26 = trunc i64 %t25 to i32
  %t27 = icmp slt i32 %t24, %t26
  br i1 %t27, label %L6, label %L8
L6:
  %t28 = load i32, ptr %v265, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr @"?all@references@@3QBHB", i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = load i32, ptr %v265, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr @"?expected@references@@3QBHB", i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = icmp ne i32 %t32, %t37
  %t39 = load i32, ptr %v263, align 4
  %t40 = zext i1 %t38 to i32
  %t41 = add nsw i32 %t39, %t40
  store i32 %t41, ptr %v263, align 4
  br label %L7
L7:
  %t42 = load i32, ptr %v265, align 4
  %t43 = add nsw i32 %t42, 1
  store i32 %t43, ptr %v265, align 4
  br label %L5
L8:
  %t44 = load i32, ptr %v263, align 4
  ret i32 %t44
}

