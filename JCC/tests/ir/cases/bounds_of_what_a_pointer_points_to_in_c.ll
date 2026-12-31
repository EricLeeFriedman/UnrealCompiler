target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"calls" = internal global i32 0, align 4

define dso_local i32 @"run"() {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  store i32 5, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = sext i32 %t0 to i64
  store ptr @"static.21.0", ptr %v23, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 20
  %t6 = getelementptr inbounds i8, ptr @"static.21.0", i64 %t5
  store ptr %t6, ptr %v24, align 8
  %t7 = load i32, ptr %v22, align 4
  %t8 = sext i32 %t7 to i64
  store i32 7, ptr %v22, align 4
  store ptr @"static.21.0", ptr %v27, align 8
  %t9 = load ptr, ptr %v24, align 8
  %t10 = load ptr, ptr %v23, align 8
  %t11 = mul i64 %t3, 4
  %t12 = ptrtoint ptr %t9 to i64
  %t13 = ptrtoint ptr %t10 to i64
  %t14 = sub i64 %t12, %t13
  %t15 = sdiv exact i64 %t14, %t11
  %t16 = trunc i64 %t15 to i32
  %t17 = mul i64 %t1, 4
  %t18 = trunc i64 %t17 to i32
  %t19 = mul nsw i32 %t18, 3
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v27, align 8
  %t22 = mul i64 %t8, 4
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, %t22
  %t25 = getelementptr inbounds i8, ptr %t21, i64 %t24
  %t26 = load ptr, ptr %v27, align 8
  %t27 = ptrtoint ptr %t25 to i64
  %t28 = ptrtoint ptr %t26 to i64
  %t29 = sub i64 %t27, %t28
  %t30 = trunc i64 %t29 to i32
  %t31 = mul nsw i32 %t30, 5
  %t32 = add nsw i32 %t20, %t31
  store i32 %t32, ptr %v28, align 4
  store i32 1, ptr %v29, align 4
  br label %L1
L1:
  %t33 = load i32, ptr %v29, align 4
  %t34 = icmp slt i32 %t33, 4
  br i1 %t34, label %L2, label %L4
L2:
  %t35 = load i32, ptr %v29, align 4
  %t36 = sext i32 %t35 to i64
  store ptr @"static.21.0", ptr %v30, align 8
  %t37 = load i32, ptr %v28, align 4
  %t38 = mul nsw i32 %t37, 3
  %t39 = load ptr, ptr %v30, align 8
  %t40 = mul i64 %t36, 4
  %t41 = sext i32 2 to i64
  %t42 = mul i64 %t41, %t40
  %t43 = getelementptr inbounds i8, ptr %t39, i64 %t42
  %t44 = load ptr, ptr %v30, align 8
  %t45 = ptrtoint ptr %t43 to i64
  %t46 = ptrtoint ptr %t44 to i64
  %t47 = sub i64 %t45, %t46
  %t48 = trunc i64 %t47 to i32
  %t49 = add nsw i32 %t38, %t48
  store i32 %t49, ptr %v28, align 4
  br label %L3
L3:
  %t50 = load i32, ptr %v29, align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr %v29, align 4
  br label %L1
L4:
  %t52 = load ptr, ptr %v23, align 8
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr @"static.26.1", i64 %t54
  store ptr %t52, ptr %t55, align 8
  %t56 = load i32, ptr %v28, align 4
  %t57 = call i32 @"parameter"(i32 5, ptr @"static.21.0")
  %t58 = mul nsw i32 %t57, 7
  %t59 = add nsw i32 %t56, %t58
  %t60 = call i32 @"called"(ptr null, ptr null)
  %t61 = mul nsw i32 %t60, 11
  %t62 = add nsw i32 %t59, %t61
  %t63 = load i32, ptr @"calls", align 4
  %t64 = add nsw i32 %t62, %t63
  %t65 = trunc i64 20 to i32
  %t66 = add nsw i32 %t64, %t65
  ret i32 %t66
}

define internal i32 @"parameter"(i32 %a0, ptr %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  store i32 %a0, ptr %v14, align 4
  store ptr %a1, ptr %v15, align 8
  %t0 = load i32, ptr %v14, align 4
  %t1 = sext i32 %t0 to i64
  store i32 9, ptr %v14, align 4
  %t2 = load ptr, ptr %v15, align 8
  %t3 = mul i64 %t1, 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, %t3
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load ptr, ptr %v15, align 8
  %t11 = ptrtoint ptr %t9 to i64
  %t12 = ptrtoint ptr %t10 to i64
  %t13 = sub i64 %t11, %t12
  %t14 = trunc i64 %t13 to i32
  %t15 = mul i64 %t1, 4
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define internal i32 @"called"(ptr %a0, ptr %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = call i32 @"bound"(i32 2)
  %t1 = call i32 @"bound"(i32 3)
  %t2 = sext i32 %t1 to i64
  %t3 = call i32 @"bound"(i32 4)
  %t4 = sext i32 %t3 to i64
  %t5 = call i32 @"bound"(i32 5)
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t4, 4
  %t8 = mul i64 %t2, %t7
  %t9 = mul i64 %t4, 4
  %t10 = add i64 %t8, %t9
  %t11 = mul i64 %t6, 4
  %t12 = add i64 %t10, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

define internal i32 @"bound"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"calls", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"calls", align 4
  %t4 = load i32, ptr %v12, align 4
  ret i32 %t4
}

@"static.21.0" = internal global [80 x i8] zeroinitializer, align 16

@"static.26.1" = internal global [16 x i8] zeroinitializer, align 16

