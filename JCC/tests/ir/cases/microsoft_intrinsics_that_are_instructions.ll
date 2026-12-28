target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?scan@@YAH_K@Z"(i64 %a0) {
L0:
  %v38 = alloca i64, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i64 %a0, ptr %v38, align 8
  store i32 99, ptr %v40, align 4
  store i32 99, ptr %v41, align 4
  store i32 99, ptr %v42, align 4
  store i32 99, ptr %v43, align 4
  %t0 = load i64, ptr %v38, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = icmp eq i32 %t1, 0
  %t3 = call i32 @llvm.cttz.i32(i32 %t1, i1 true)
  %t4 = load i32, ptr %v40, align 4
  %t5 = select i1 %t2, i32 %t4, i32 %t3
  store i32 %t5, ptr %v40, align 4
  %t7 = xor i1 %t2, true
  %t6 = zext i1 %t7 to i8
  %t8 = load i64, ptr %v38, align 8
  %t9 = trunc i64 %t8 to i32
  %t10 = icmp eq i32 %t9, 0
  %t11 = call i32 @llvm.ctlz.i32(i32 %t9, i1 true)
  %t12 = sub i32 31, %t11
  %t13 = load i32, ptr %v41, align 4
  %t14 = select i1 %t10, i32 %t13, i32 %t12
  store i32 %t14, ptr %v41, align 4
  %t16 = xor i1 %t10, true
  %t15 = zext i1 %t16 to i8
  %t17 = zext i8 %t6 to i32
  %t18 = zext i8 %t15 to i32
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i64, ptr %v38, align 8
  %t21 = icmp eq i64 %t20, 0
  %t22 = call i64 @llvm.cttz.i64(i64 %t20, i1 true)
  %t23 = trunc i64 %t22 to i32
  %t24 = load i32, ptr %v42, align 4
  %t25 = select i1 %t21, i32 %t24, i32 %t23
  store i32 %t25, ptr %v42, align 4
  %t27 = xor i1 %t21, true
  %t26 = zext i1 %t27 to i8
  %t28 = zext i8 %t26 to i32
  %t29 = add nsw i32 %t19, %t28
  %t30 = load i64, ptr %v38, align 8
  %t31 = icmp eq i64 %t30, 0
  %t32 = call i64 @llvm.ctlz.i64(i64 %t30, i1 true)
  %t33 = sub i64 63, %t32
  %t34 = trunc i64 %t33 to i32
  %t35 = load i32, ptr %v43, align 4
  %t36 = select i1 %t31, i32 %t35, i32 %t34
  store i32 %t36, ptr %v43, align 4
  %t38 = xor i1 %t31, true
  %t37 = zext i1 %t38 to i8
  %t39 = zext i8 %t37 to i32
  %t40 = add nsw i32 %t29, %t39
  store i32 %t40, ptr %v44, align 4
  %t41 = load i32, ptr %v44, align 4
  %t42 = mul nsw i32 %t41, 1000
  %t43 = load i32, ptr %v40, align 4
  %t44 = load i32, ptr %v41, align 4
  %t45 = mul i32 %t44, 3
  %t46 = add i32 %t43, %t45
  %t47 = load i32, ptr %v42, align 4
  %t48 = mul i32 %t47, 7
  %t49 = add i32 %t46, %t48
  %t50 = load i32, ptr %v43, align 4
  %t51 = mul i32 %t50, 11
  %t52 = add i32 %t49, %t51
  %t53 = add nsw i32 %t42, %t52
  ret i32 %t53
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i64, align 8
  %v49 = alloca i64, align 8
  %v50 = alloca i64, align 8
  %v51 = alloca i64, align 8
  fence syncscope("singlethread") seq_cst
  call void @llvm.x86.sse.sfence()
  %t0 = sext i32 16 to i64
  %t1 = alloca i8, i64 %t0, align 16
  store ptr %t1, ptr %v46, align 8
  store i32 0, ptr %v47, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v47, align 4
  %t3 = icmp slt i32 %t2, 16
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v47, align 4
  %t5 = trunc i32 %t4 to i8
  %t6 = load ptr, ptr %v46, align 8
  %t7 = load i32, ptr %v47, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store i8 %t5, ptr %t9, align 1
  br label %L3
L3:
  %t10 = load i32, ptr %v47, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v47, align 4
  br label %L1
L4:
  %t12 = sext i32 0 to i64
  store i64 %t12, ptr %v48, align 8
  %t13 = sext i32 3 to i64
  %t14 = zext i64 18446744073709551615 to i128
  %t15 = zext i64 %t13 to i128
  %t16 = mul i128 %t14, %t15
  %t17 = lshr i128 %t16, 64
  %t18 = trunc i128 %t17 to i64
  store i64 %t18, ptr %v48, align 8
  %t19 = trunc i128 %t16 to i64
  store i64 %t19, ptr %v49, align 8
  %t20 = sext i32 0 to i64
  store i64 %t20, ptr %v50, align 8
  %t21 = sub nsw i32 0, 5
  %t22 = sext i32 %t21 to i64
  %t23 = sext i64 %t22 to i128
  %t24 = sext i64 8070450532247928832 to i128
  %t25 = mul i128 %t23, %t24
  %t26 = ashr i128 %t25, 64
  %t27 = trunc i128 %t26 to i64
  store i64 %t27, ptr %v50, align 8
  %t28 = trunc i128 %t25 to i64
  store i64 %t28, ptr %v51, align 8
  %t29 = sext i32 0 to i64
  %t30 = call i32 @"?scan@@YAH_K@Z"(i64 %t29)
  %t31 = sext i32 80 to i64
  %t32 = call i32 @"?scan@@YAH_K@Z"(i64 %t31)
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"?scan@@YAH_K@Z"(i64 9223372036854776064)
  %t35 = add nsw i32 %t33, %t34
  %t36 = load ptr, ptr %v46, align 8
  %t37 = sext i32 15 to i64
  %t38 = getelementptr inbounds i8, ptr %t36, i64 %t37
  %t39 = load i8, ptr %t38, align 1
  %t40 = sext i8 %t39 to i32
  %t41 = add nsw i32 %t35, %t40
  %t42 = load i64, ptr %v48, align 8
  %t43 = trunc i64 %t42 to i32
  %t44 = add nsw i32 %t41, %t43
  %t45 = load i64, ptr %v49, align 8
  %t46 = sext i32 7 to i64
  %t47 = and i64 %t45, %t46
  %t48 = trunc i64 %t47 to i32
  %t49 = add nsw i32 %t44, %t48
  %t50 = sext i32 63 to i64
  %t51 = shl i64 1, %t50
  %t52 = sext i32 4 to i64
  %t53 = zext i64 %t51 to i128
  %t54 = zext i64 %t52 to i128
  %t55 = mul i128 %t53, %t54
  %t56 = lshr i128 %t55, 64
  %t57 = trunc i128 %t56 to i64
  %t58 = trunc i64 %t57 to i32
  %t59 = add nsw i32 %t49, %t58
  %t60 = load i64, ptr %v50, align 8
  %t61 = trunc i64 %t60 to i32
  %t62 = add nsw i32 %t59, %t61
  %t63 = load i64, ptr %v51, align 8
  %t64 = sext i32 60 to i64
  %t65 = ashr i64 %t63, %t64
  %t66 = trunc i64 %t65 to i32
  %t67 = add nsw i32 %t62, %t66
  ret i32 %t67
}

declare i32 @llvm.cttz.i32(i32, i1)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i64 @llvm.cttz.i64(i64, i1)

declare i64 @llvm.ctlz.i64(i64, i1)

declare void @llvm.x86.sse.sfence()

