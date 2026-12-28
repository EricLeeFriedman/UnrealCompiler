target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [2048 x i8], align 8
  %v24 = alloca [2048 x i8], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca <128 x i8>, align 128
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp slt i32 %t0, 256
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v25, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = sub nsw i32 %t3, 100
  %t5 = load i32, ptr %v25, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %v19, i64 %t7
  %t9 = sext i32 %t4 to i64
  store i64 %t9, ptr %t8, align 8
  br label %L3
L3:
  %t10 = load i32, ptr %v25, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v25, align 4
  br label %L1
L4:
  %t12 = load <256 x i64>, ptr %v19, align 1
  %t13 = sitofp <256 x i64> %t12 to <256 x double>
  store <256 x double> %t13, ptr %v24, align 1
  store i32 0, ptr %v26, align 4
  br label %L5
L5:
  %t14 = load i32, ptr %v26, align 4
  %t15 = icmp slt i32 %t14, 256
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load i32, ptr %v26, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %v24, i64 %t18
  %t20 = load double, ptr %t19, align 8
  %t21 = load i32, ptr %v26, align 4
  %t22 = mul nsw i32 %t21, 3
  %t23 = sub nsw i32 %t22, 100
  %t24 = sitofp i32 %t23 to double
  %t25 = fcmp une double %t20, %t24
  br i1 %t25, label %L9, label %L10
L9:
  ret i32 0
L10:
  br label %L7
L7:
  %t26 = load i32, ptr %v26, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v26, align 4
  br label %L5
L8:
  store <128 x i8> zeroinitializer, ptr %v27, align 1
  %t28 = sext i32 5 to i64
  %t29 = mul i64 %t28, 1
  %t30 = getelementptr inbounds i8, ptr %v27, i64 %t29
  %t31 = trunc i32 3 to i8
  store i8 %t31, ptr %t30, align 1
  %t32 = sext i32 5 to i64
  %t33 = mul i64 %t32, 1
  %t34 = getelementptr inbounds i8, ptr %v27, i64 %t33
  %t35 = load i8, ptr %t34, align 1
  %t36 = sext i32 6 to i64
  %t37 = mul i64 %t36, 1
  %t38 = getelementptr inbounds i8, ptr %v27, i64 %t37
  %t39 = load i8, ptr %t38, align 1
  %t40 = sext i8 %t35 to i32
  %t41 = sext i8 %t39 to i32
  %t42 = add nsw i32 %t40, %t41
  %t43 = add nsw i32 %t42, 4
  ret i32 %t43
}

