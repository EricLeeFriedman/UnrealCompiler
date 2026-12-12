target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca i64, align 8
  %v23 = alloca i64, align 8
  %v24 = alloca ptr, align 8
  %t0 = sext i32 1 to i64
  %t1 = sext i32 4 to i64
  %t2 = call i64 @llvm.fshl.i64(i64 %t0, i64 9223372036854775809, i64 %t1)
  store i64 %t2, ptr %v22, align 8
  %t3 = sext i32 16 to i64
  %t4 = sext i32 3 to i64
  %t5 = sext i32 4 to i64
  %t6 = call i64 @llvm.fshr.i64(i64 %t4, i64 %t3, i64 %t5)
  store i64 %t6, ptr %v23, align 8
  %t7 = sext i32 48 to i64
  %t8 = inttoptr i64 %t7 to ptr addrspace(256)
  %t9 = load volatile i64, ptr addrspace(256) %t8, align 1
  %t10 = inttoptr i64 %t9 to ptr
  store ptr %t10, ptr %v24, align 8
  %t11 = load i64, ptr %v22, align 8
  %t12 = load i64, ptr %v23, align 8
  %t13 = sext i32 60 to i64
  %t14 = lshr i64 %t12, %t13
  %t15 = add i64 %t11, %t14
  %t16 = load ptr, ptr %v24, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t18 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t19 = sext i32 %t18 to i64
  %t20 = add i64 %t15, %t19
  %t21 = trunc i64 %t20 to i32
  ret i32 %t21
}

declare i64 @llvm.fshl.i64(i64, i64, i64)

declare i64 @llvm.fshr.i64(i64, i64, i64)

