target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Pair@@3PA_JA" = dso_local global [2 x i64] zeroinitializer, align 16

@"?Swapping@@3R6A_N_J0PEA_J@ZEA" = dso_local global <{ ptr }> <{ ptr @"?Swap@@YA_N_J0PEA_J@Z" }>, align 8

define dso_local i64 @"?Wide@@YA_KIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = load i32, ptr %v51, align 4
  %t2 = add i32 %t1, 1
  %t3 = zext i32 %t0 to i64
  %t4 = zext i32 %t2 to i64
  %t5 = mul nuw i64 %t3, %t4
  %t6 = load i32, ptr %v52, align 4
  %t7 = sub nsw i32 0, 3
  %t8 = sext i32 %t6 to i64
  %t9 = sext i32 %t7 to i64
  %t10 = mul nsw i64 %t8, %t9
  %t11 = add i64 %t5, %t10
  ret i64 %t11
}

define dso_local ptr @"?Slot@@YAPEAXXZ"() {
L0:
  %t0 = call ptr @llvm.addressofreturnaddress.p0()
  ret ptr %t0
}

define dso_local void @"?Stop@@YAXI@Z"(i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v55, align 4
  call void asm sideeffect "int $$0x29", "{cx}"(i32 %t2)
  unreachable
L2:
  ret void
}

define dso_local i32 @"?Bits@@YAIGK_K@Z"(i16 %a0, i32 %a1, i64 %a2) {
L0:
  %v57 = alloca i16, align 2
  %v58 = alloca i32, align 4
  %v59 = alloca i64, align 8
  store i16 %a0, ptr %v57, align 2
  store i32 %a1, ptr %v58, align 4
  store i64 %a2, ptr %v59, align 8
  %t0 = load i16, ptr %v57, align 2
  %t1 = call i16 @llvm.ctpop.i16(i16 %t0)
  %t2 = load i16, ptr %v57, align 2
  %t3 = call i16 @llvm.bswap.i16(i16 %t2)
  %t4 = zext i16 %t1 to i32
  %t5 = zext i16 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v58, align 4
  %t8 = call i32 @llvm.bswap.i32(i32 %t7)
  %t9 = add i32 %t6, %t8
  %t10 = load i64, ptr %v59, align 8
  %t11 = call i64 @llvm.bswap.i64(i64 %t10)
  %t12 = sext i32 7 to i64
  %t13 = lshr i64 %t11, %t12
  %t14 = trunc i64 %t13 to i32
  %t15 = add i32 %t9, %t14
  ret i32 %t15
}

define dso_local i64 @"?Turn@@YA_KI_KH@Z"(i32 %a0, i64 %a1, i32 %a2) {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i64, align 8
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  store i64 %a1, ptr %v62, align 8
  store i32 %a2, ptr %v63, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = load i32, ptr %v63, align 4
  %t2 = call i32 @llvm.fshl.i32(i32 %t0, i32 %t0, i32 %t1)
  %t3 = load i32, ptr %v61, align 4
  %t4 = call i32 @llvm.fshr.i32(i32 %t3, i32 %t3, i32 3)
  %t5 = add i32 %t2, %t4
  %t6 = load i64, ptr %v62, align 8
  %t7 = load i32, ptr %v63, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = call i64 @llvm.fshl.i64(i64 %t6, i64 %t6, i64 %t8)
  %t10 = zext i32 %t5 to i64
  %t11 = add i64 %t10, %t9
  %t12 = load i32, ptr %v61, align 4
  %t13 = call i32 @llvm.fshl.i32(i32 %t12, i32 %t12, i32 2)
  %t14 = zext i32 %t13 to i64
  %t15 = add i64 %t11, %t14
  %t16 = load i32, ptr %v61, align 4
  %t17 = trunc i32 %t16 to i8
  %t18 = trunc i32 3 to i8
  %t19 = call i8 @llvm.fshl.i8(i8 %t17, i8 %t17, i8 %t18)
  %t20 = zext i8 %t19 to i64
  %t21 = add i64 %t15, %t20
  %t22 = load i32, ptr %v61, align 4
  %t23 = trunc i32 %t22 to i16
  %t24 = trunc i32 5 to i16
  %t25 = call i16 @llvm.fshr.i16(i16 %t23, i16 %t23, i16 %t24)
  %t26 = zext i16 %t25 to i64
  %t27 = add i64 %t21, %t26
  ret i64 %t27
}

define dso_local zeroext i1 @"?Swap@@YA_N_J0PEA_J@Z"(i64 %a0, i64 %a1, ptr %a2) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+cx16" {
L0:
  %v66 = alloca i64, align 8
  %v67 = alloca i64, align 8
  %v68 = alloca ptr, align 8
  store i64 %a0, ptr %v66, align 8
  store i64 %a1, ptr %v67, align 8
  store ptr %a2, ptr %v68, align 8
  %t0 = load i64, ptr %v66, align 8
  %t1 = load i64, ptr %v67, align 8
  %t2 = load ptr, ptr %v68, align 8
  %t3 = zext i64 %t0 to i128
  %t4 = shl nuw i128 %t3, 64
  %t5 = zext i64 %t1 to i128
  %t6 = or i128 %t4, %t5
  %t7 = load i128, ptr %t2, align 16
  %t8 = cmpxchg volatile ptr @"?Pair@@3PA_JA", i128 %t7, i128 %t6 seq_cst seq_cst, align 16
  %t9 = extractvalue { i128, i1 } %t8, 0
  store i128 %t9, ptr %t2, align 16
  %t10 = extractvalue { i128, i1 } %t8, 1
  %t11 = zext i1 %t10 to i8
  %t12 = zext i8 %t11 to i32
  %t13 = icmp eq i32 %t12, 1
  ret i1 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca [2 x i64], align 16
  %v76 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 16, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v75, align 8
  %t1 = getelementptr inbounds i8, ptr %v75, i64 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = call i64 @"?Wide@@YA_KIH@Z"(i32 4294967280, i32 7)
  %t4 = sext i32 5 to i64
  %t5 = lshr i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  %t7 = call ptr @"?Slot@@YAPEAXXZ"()
  %t8 = icmp ne ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v76, align 4
  call void @"?Stop@@YAXI@Z"(i32 0)
  %t11 = load i32, ptr %v76, align 4
  %t12 = mul nsw i32 %t11, 31
  %t13 = trunc i32 4660 to i16
  %t14 = call i32 @"?Bits@@YAIGK_K@Z"(i16 %t13, i32 2309737967, i64 72623859790382856)
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v76, align 4
  %t16 = load i32, ptr %v76, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i64 @"?Turn@@YA_KI_KH@Z"(i32 2147483649, i64 9223372036854775811, i32 4)
  %t19 = sext i32 3 to i64
  %t20 = lshr i64 %t18, %t19
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t17, %t21
  store i32 %t22, ptr %v76, align 4
  %t23 = load i32, ptr %v76, align 4
  %t24 = mul nsw i32 %t23, 31
  %t25 = load atomic volatile ptr, ptr @"?Swapping@@3R6A_N_J0PEA_J@ZEA" acquire, align 8
  %t26 = sext i32 7 to i64
  %t27 = sext i32 9 to i64
  %t28 = call zeroext i1 %t25(i64 %t26, i64 %t27, ptr %v75)
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t24, %t29
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr @"?Pair@@3PA_JA", i64 %t32
  %t34 = load i64, ptr %t33, align 8
  %t35 = trunc i64 %t34 to i32
  %t36 = add nsw i32 %t30, %t35
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr @"?Pair@@3PA_JA", i64 %t38
  %t40 = load i64, ptr %t39, align 8
  %t41 = trunc i64 %t40 to i32
  %t42 = mul nsw i32 %t41, 3
  %t43 = add nsw i32 %t36, %t42
  store i32 %t43, ptr %v76, align 4
  %t44 = sext i32 0 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %v75, i64 %t45
  %t47 = sext i32 1 to i64
  store i64 %t47, ptr %t46, align 8
  %t48 = load i32, ptr %v76, align 4
  %t49 = mul nsw i32 %t48, 31
  %t50 = load atomic volatile ptr, ptr @"?Swapping@@3R6A_N_J0PEA_J@ZEA" acquire, align 8
  %t51 = sext i32 5 to i64
  %t52 = sext i32 6 to i64
  %t53 = call zeroext i1 %t50(i64 %t51, i64 %t52, ptr %v75)
  %t54 = zext i1 %t53 to i32
  %t55 = add nsw i32 %t49, %t54
  %t56 = sext i32 0 to i64
  %t57 = mul i64 %t56, 8
  %t58 = getelementptr inbounds i8, ptr %v75, i64 %t57
  %t59 = load i64, ptr %t58, align 8
  %t60 = trunc i64 %t59 to i32
  %t61 = mul nsw i32 %t60, 5
  %t62 = add nsw i32 %t55, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 8
  %t65 = getelementptr inbounds i8, ptr %v75, i64 %t64
  %t66 = load i64, ptr %t65, align 8
  %t67 = trunc i64 %t66 to i32
  %t68 = mul nsw i32 %t67, 7
  %t69 = add nsw i32 %t62, %t68
  store i32 %t69, ptr %v76, align 4
  %t70 = load i32, ptr %v76, align 4
  ret i32 %t70
}

declare ptr @llvm.addressofreturnaddress.p0()

declare i16 @llvm.ctpop.i16(i16)

declare i16 @llvm.bswap.i16(i16)

declare i32 @llvm.bswap.i32(i32)

declare i64 @llvm.bswap.i64(i64)

declare i32 @llvm.fshl.i32(i32, i32, i32)

declare i32 @llvm.fshr.i32(i32, i32, i32)

declare i64 @llvm.fshl.i64(i64, i64, i64)

declare i8 @llvm.fshl.i8(i8, i8, i8)

declare i16 @llvm.fshr.i16(i16, i16, i16)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

