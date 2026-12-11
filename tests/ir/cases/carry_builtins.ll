target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i8 @"?add64@@YAEE_K0PEA_K@Z"(i8 %a0, i64 %a1, i64 %a2, ptr %a3) {
L0:
  %v11 = alloca i8, align 1
  %v12 = alloca i64, align 8
  %v13 = alloca i64, align 8
  %v14 = alloca ptr, align 8
  store i8 %a0, ptr %v11, align 1
  store i64 %a1, ptr %v12, align 8
  store i64 %a2, ptr %v13, align 8
  store ptr %a3, ptr %v14, align 8
  %t0 = load i8, ptr %v11, align 1
  %t1 = load i64, ptr %v12, align 8
  %t2 = load i64, ptr %v13, align 8
  %t3 = load ptr, ptr %v14, align 8
  %t4 = call { i8, i64 } @llvm.x86.addcarry.64(i8 %t0, i64 %t1, i64 %t2)
  %t5 = extractvalue { i8, i64 } %t4, 1
  store i64 %t5, ptr %t3, align 8
  %t6 = extractvalue { i8, i64 } %t4, 0
  ret i8 %t6
}

define dso_local i8 @"?sub64@@YAEE_K0PEA_K@Z"(i8 %a0, i64 %a1, i64 %a2, ptr %a3) {
L0:
  %v16 = alloca i8, align 1
  %v17 = alloca i64, align 8
  %v18 = alloca i64, align 8
  %v19 = alloca ptr, align 8
  store i8 %a0, ptr %v16, align 1
  store i64 %a1, ptr %v17, align 8
  store i64 %a2, ptr %v18, align 8
  store ptr %a3, ptr %v19, align 8
  %t0 = load i8, ptr %v16, align 1
  %t1 = load i64, ptr %v17, align 8
  %t2 = load i64, ptr %v18, align 8
  %t3 = load ptr, ptr %v19, align 8
  %t4 = call { i8, i64 } @llvm.x86.subborrow.64(i8 %t0, i64 %t1, i64 %t2)
  %t5 = extractvalue { i8, i64 } %t4, 1
  store i64 %t5, ptr %t3, align 8
  %t6 = extractvalue { i8, i64 } %t4, 0
  ret i8 %t6
}

define dso_local i8 @"?add32@@YAEEIIPEAI@Z"(i8 %a0, i32 %a1, i32 %a2, ptr %a3) {
L0:
  %v21 = alloca i8, align 1
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i8 %a0, ptr %v21, align 1
  store i32 %a1, ptr %v22, align 4
  store i32 %a2, ptr %v23, align 4
  store ptr %a3, ptr %v24, align 8
  %t0 = load i8, ptr %v21, align 1
  %t1 = load i32, ptr %v22, align 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = load ptr, ptr %v24, align 8
  %t4 = call { i8, i32 } @llvm.x86.addcarry.32(i8 %t0, i32 %t1, i32 %t2)
  %t5 = extractvalue { i8, i32 } %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = extractvalue { i8, i32 } %t4, 0
  ret i8 %t6
}

define dso_local i8 @"?sub32@@YAEEIIPEAI@Z"(i8 %a0, i32 %a1, i32 %a2, ptr %a3) {
L0:
  %v26 = alloca i8, align 1
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i8 %a0, ptr %v26, align 1
  store i32 %a1, ptr %v27, align 4
  store i32 %a2, ptr %v28, align 4
  store ptr %a3, ptr %v29, align 8
  %t0 = load i8, ptr %v26, align 1
  %t1 = load i32, ptr %v27, align 4
  %t2 = load i32, ptr %v28, align 4
  %t3 = load ptr, ptr %v29, align 8
  %t4 = call { i8, i32 } @llvm.x86.subborrow.32(i8 %t0, i32 %t1, i32 %t2)
  %t5 = extractvalue { i8, i32 } %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = extractvalue { i8, i32 } %t4, 0
  ret i8 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i64, align 8
  %v33 = alloca i8, align 1
  %v34 = alloca i64, align 8
  %v35 = alloca i8, align 1
  %v36 = alloca i32, align 4
  %v37 = alloca i8, align 1
  %v38 = alloca i32, align 4
  %v39 = alloca i8, align 1
  %t0 = sext i32 7 to i64
  store i64 %t0, ptr %v32, align 8
  %t1 = trunc i32 1 to i8
  %t2 = xor i64 0, -1
  %t3 = sext i32 0 to i64
  %t4 = call i8 @"?add64@@YAEE_K0PEA_K@Z"(i8 %t1, i64 %t2, i64 %t3, ptr %v32)
  store i8 %t4, ptr %v33, align 1
  %t5 = sext i32 7 to i64
  store i64 %t5, ptr %v34, align 8
  %t6 = trunc i32 1 to i8
  %t7 = sext i32 5 to i64
  %t8 = sext i32 2 to i64
  %t9 = call i8 @"?sub64@@YAEE_K0PEA_K@Z"(i8 %t6, i64 %t7, i64 %t8, ptr %v34)
  store i8 %t9, ptr %v35, align 1
  store i32 7, ptr %v36, align 4
  %t10 = trunc i32 0 to i8
  %t11 = call i8 @"?add32@@YAEEIIPEAI@Z"(i8 %t10, i32 4294967295, i32 2, ptr %v36)
  store i8 %t11, ptr %v37, align 1
  store i32 7, ptr %v38, align 4
  %t12 = trunc i32 0 to i8
  %t13 = call i8 @"?sub32@@YAEEIIPEAI@Z"(i8 %t12, i32 1, i32 2, ptr %v38)
  store i8 %t13, ptr %v39, align 1
  %t14 = load i64, ptr %v32, align 8
  %t15 = sext i32 0 to i64
  %t16 = icmp eq i64 %t14, %t15
  %t17 = load i8, ptr %v33, align 1
  %t18 = zext i8 %t17 to i32
  %t19 = mul nsw i32 2, %t18
  %t20 = zext i1 %t16 to i32
  %t21 = add nsw i32 %t20, %t19
  %t22 = load i64, ptr %v34, align 8
  %t23 = sext i32 2 to i64
  %t24 = icmp eq i64 %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 4, %t25
  %t27 = add nsw i32 %t21, %t26
  %t28 = load i8, ptr %v35, align 1
  %t29 = zext i8 %t28 to i32
  %t30 = mul nsw i32 8, %t29
  %t31 = add nsw i32 %t27, %t30
  %t32 = load i32, ptr %v36, align 4
  %t33 = icmp eq i32 %t32, 1
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 16, %t34
  %t36 = add nsw i32 %t31, %t35
  %t37 = load i8, ptr %v37, align 1
  %t38 = zext i8 %t37 to i32
  %t39 = mul nsw i32 32, %t38
  %t40 = add nsw i32 %t36, %t39
  %t41 = load i32, ptr %v38, align 4
  %t42 = icmp eq i32 %t41, 4294967295
  %t43 = zext i1 %t42 to i32
  %t44 = mul nsw i32 64, %t43
  %t45 = add nsw i32 %t40, %t44
  %t46 = load i8, ptr %v39, align 1
  %t47 = zext i8 %t46 to i32
  %t48 = mul nsw i32 128, %t47
  %t49 = add nsw i32 %t45, %t48
  ret i32 %t49
}

declare { i8, i64 } @llvm.x86.addcarry.64(i8, i64, i64)

declare { i8, i64 } @llvm.x86.subborrow.64(i8, i64, i64)

declare { i8, i32 } @llvm.x86.addcarry.32(i8, i32, i32)

declare { i8, i32 } @llvm.x86.subborrow.32(i8, i32, i32)

