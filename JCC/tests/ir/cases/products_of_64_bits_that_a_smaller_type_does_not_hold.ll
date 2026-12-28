target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?unsigned_to_int@@YA_N_K0PEAH@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca i64, align 8
  %v13 = alloca ptr, align 8
  store i64 %a0, ptr %v11, align 8
  store i64 %a1, ptr %v12, align 8
  store ptr %a2, ptr %v13, align 8
  %t0 = load i64, ptr %v11, align 8
  %t1 = load i64, ptr %v12, align 8
  %t2 = load ptr, ptr %v13, align 8
  %t3 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  %t5 = extractvalue { i64, i1 } %t3, 1
  %t6 = trunc i64 %t4 to i32
  %t7 = sext i32 %t6 to i64
  %t8 = icmp ugt i64 %t4, 2147483647
  %t9 = or i1 %t5, %t8
  store i32 %t6, ptr %t2, align 4
  ret i1 %t9
}

define dso_local zeroext i1 @"?unsigned_to_char@@YA_N_K0PEAC@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v15 = alloca i64, align 8
  %v16 = alloca i64, align 8
  %v17 = alloca ptr, align 8
  store i64 %a0, ptr %v15, align 8
  store i64 %a1, ptr %v16, align 8
  store ptr %a2, ptr %v17, align 8
  %t0 = load i64, ptr %v15, align 8
  %t1 = load i64, ptr %v16, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  %t5 = extractvalue { i64, i1 } %t3, 1
  %t6 = trunc i64 %t4 to i8
  %t7 = sext i8 %t6 to i64
  %t8 = icmp ugt i64 %t4, 127
  %t9 = or i1 %t5, %t8
  store i8 %t6, ptr %t2, align 1
  ret i1 %t9
}

define dso_local zeroext i1 @"?unsigned_to_unsigned@@YA_N_K0PEAI@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v19 = alloca i64, align 8
  %v20 = alloca i64, align 8
  %v21 = alloca ptr, align 8
  store i64 %a0, ptr %v19, align 8
  store i64 %a1, ptr %v20, align 8
  store ptr %a2, ptr %v21, align 8
  %t0 = load i64, ptr %v19, align 8
  %t1 = load i64, ptr %v20, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  %t5 = extractvalue { i64, i1 } %t3, 1
  %t6 = trunc i64 %t4 to i32
  %t7 = zext i32 %t6 to i64
  %t8 = icmp ne i64 %t7, %t4
  %t9 = or i1 %t5, %t8
  store i32 %t6, ptr %t2, align 4
  ret i1 %t9
}

define dso_local zeroext i1 @"?signed_to_short@@YA_N_J0PEAF@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v23 = alloca i64, align 8
  %v24 = alloca i64, align 8
  %v25 = alloca ptr, align 8
  store i64 %a0, ptr %v23, align 8
  store i64 %a1, ptr %v24, align 8
  store ptr %a2, ptr %v25, align 8
  %t0 = load i64, ptr %v23, align 8
  %t1 = load i64, ptr %v24, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  %t5 = extractvalue { i64, i1 } %t3, 1
  %t6 = trunc i64 %t4 to i16
  %t7 = sext i16 %t6 to i64
  %t8 = icmp ne i64 %t7, %t4
  %t9 = or i1 %t5, %t8
  store i16 %t6, ptr %t2, align 2
  ret i1 %t9
}

define dso_local zeroext i1 @"?signed_to_unsigned@@YA_N_J0PEAI@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v27 = alloca i64, align 8
  %v28 = alloca i64, align 8
  %v29 = alloca ptr, align 8
  store i64 %a0, ptr %v27, align 8
  store i64 %a1, ptr %v28, align 8
  store ptr %a2, ptr %v29, align 8
  %t0 = load i64, ptr %v27, align 8
  %t1 = load i64, ptr %v28, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call { i64, i1 } @llvm.smul.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  %t5 = extractvalue { i64, i1 } %t3, 1
  %t6 = trunc i64 %t4 to i32
  %t7 = zext i32 %t6 to i64
  %t8 = icmp ne i64 %t7, %t4
  %t9 = or i1 %t5, %t8
  store i32 %t6, ptr %t2, align 4
  ret i1 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i8, align 1
  %v34 = alloca i32, align 4
  %v35 = alloca i16, align 2
  %v36 = alloca i32, align 4
  store i32 0, ptr %v32, align 4
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v33, align 1
  store i32 0, ptr %v34, align 4
  %t1 = trunc i32 0 to i16
  store i16 %t1, ptr %v35, align 2
  %t2 = sext i32 1 to i64
  %t3 = xor i64 0, -1
  %t4 = call zeroext i1 @"?unsigned_to_int@@YA_N_K0PEAH@Z"(i64 %t3, i64 %t2, ptr %v32)
  %t5 = sext i32 1 to i64
  %t6 = sext i32 2147483647 to i64
  %t7 = call zeroext i1 @"?unsigned_to_int@@YA_N_K0PEAH@Z"(i64 %t6, i64 %t5, ptr %v32)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 2, %t8
  %t10 = zext i1 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = sext i32 1 to i64
  %t13 = call zeroext i1 @"?unsigned_to_int@@YA_N_K0PEAH@Z"(i64 2147483648, i64 %t12, ptr %v32)
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 4, %t14
  %t16 = add nsw i32 %t11, %t15
  store i32 %t16, ptr %v36, align 4
  %t17 = sext i32 1 to i64
  %t18 = xor i64 0, -1
  %t19 = sext i32 100 to i64
  %t20 = sub i64 %t18, %t19
  %t21 = call zeroext i1 @"?unsigned_to_char@@YA_N_K0PEAC@Z"(i64 %t20, i64 %t17, ptr %v33)
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 8, %t22
  %t24 = sext i32 1 to i64
  %t25 = sext i32 127 to i64
  %t26 = call zeroext i1 @"?unsigned_to_char@@YA_N_K0PEAC@Z"(i64 %t25, i64 %t24, ptr %v33)
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 16, %t27
  %t29 = add nsw i32 %t23, %t28
  %t30 = load i32, ptr %v36, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v36, align 4
  %t32 = sext i32 1 to i64
  %t33 = xor i64 0, -1
  %t34 = call zeroext i1 @"?unsigned_to_unsigned@@YA_N_K0PEAI@Z"(i64 %t33, i64 %t32, ptr %v34)
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 32, %t35
  %t37 = sext i32 1 to i64
  %t38 = call zeroext i1 @"?unsigned_to_unsigned@@YA_N_K0PEAI@Z"(i64 4294967295, i64 %t37, ptr %v34)
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 64, %t39
  %t41 = add nsw i32 %t36, %t40
  %t42 = load i32, ptr %v36, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v36, align 4
  %t44 = sext i32 5 to i64
  %t45 = sub nsw i32 0, 1
  %t46 = sext i32 %t45 to i64
  %t47 = call zeroext i1 @"?signed_to_short@@YA_N_J0PEAF@Z"(i64 %t46, i64 %t44, ptr %v35)
  %t48 = zext i1 %t47 to i32
  %t49 = mul nsw i32 128, %t48
  %t50 = sext i32 1 to i64
  %t51 = sext i32 40 to i64
  %t52 = shl i64 1, %t51
  %t53 = call zeroext i1 @"?signed_to_short@@YA_N_J0PEAF@Z"(i64 %t52, i64 %t50, ptr %v35)
  %t54 = zext i1 %t53 to i32
  %t55 = mul nsw i32 256, %t54
  %t56 = add nsw i32 %t49, %t55
  %t57 = sext i32 1 to i64
  %t58 = sub nsw i32 0, 1
  %t59 = sext i32 %t58 to i64
  %t60 = call zeroext i1 @"?signed_to_unsigned@@YA_N_J0PEAI@Z"(i64 %t59, i64 %t57, ptr %v34)
  %t61 = zext i1 %t60 to i32
  %t62 = mul nsw i32 512, %t61
  %t63 = add nsw i32 %t56, %t62
  %t64 = load i32, ptr %v36, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v36, align 4
  %t66 = load i32, ptr %v36, align 4
  ret i32 %t66
}

declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64)

declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64)

