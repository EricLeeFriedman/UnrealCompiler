target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?likely@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = icmp sgt i32 %t0, 3
  %t2 = xor i1 %t1, true
  %t3 = xor i1 %t2, true
  %t4 = zext i1 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2, !prof !{!"branch_weights", i32 2000, i32 1}
L1:
  %t6 = load i32, ptr %v11, align 4
  %t7 = mul nsw i32 %t6, 2
  ret i32 %t7
L2:
  %t8 = load i32, ptr %v11, align 4
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L3, label %L4, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t10 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  ret i32 %t10
}

define dso_local i32 @"?bits@@YAHI_K@Z"(i32 %a0, i64 %a1) {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i64, align 8
  store i32 %a0, ptr %v13, align 4
  store i64 %a1, ptr %v14, align 8
  %t0 = load i32, ptr %v13, align 4
  %t1 = call i32 @llvm.ctpop.i32(i32 %t0)
  %t2 = load i64, ptr %v14, align 8
  %t3 = call i64 @llvm.ctpop.i64(i64 %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t1, %t5
  %t7 = load i32, ptr %v13, align 4
  %t8 = call i32 @llvm.ctlz.i32(i32 %t7, i1 true)
  %t9 = mul nsw i32 %t8, 5
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i64, ptr %v14, align 8
  %t12 = call i64 @llvm.ctlz.i64(i64 %t11, i1 true)
  %t13 = trunc i64 %t12 to i32
  %t14 = mul nsw i32 %t13, 7
  %t15 = add nsw i32 %t10, %t14
  %t16 = load i32, ptr %v13, align 4
  %t17 = call i32 @llvm.cttz.i32(i32 %t16, i1 true)
  %t18 = mul nsw i32 %t17, 11
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i64, ptr %v14, align 8
  %t21 = call i64 @llvm.cttz.i64(i64 %t20, i1 true)
  %t22 = trunc i64 %t21 to i32
  %t23 = mul nsw i32 %t22, 13
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

define dso_local i32 @"?rotate@@YAII_K@Z"(i32 %a0, i64 %a1) {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i64, align 8
  store i32 %a0, ptr %v16, align 4
  store i64 %a1, ptr %v17, align 8
  %t0 = load i32, ptr %v16, align 4
  %t1 = call i32 @llvm.fshl.i32(i32 %t0, i32 %t0, i32 5)
  %t2 = load i32, ptr %v16, align 4
  %t3 = call i32 @llvm.fshr.i32(i32 %t2, i32 %t2, i32 9)
  %t4 = xor i32 %t1, %t3
  %t5 = load i64, ptr %v17, align 8
  %t6 = sext i32 40 to i64
  %t7 = call i64 @llvm.fshl.i64(i64 %t5, i64 %t5, i64 %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = xor i32 %t4, %t8
  %t10 = load i64, ptr %v17, align 8
  %t11 = sext i32 3 to i64
  %t12 = call i64 @llvm.fshr.i64(i64 %t10, i64 %t10, i64 %t11)
  %t13 = sext i32 32 to i64
  %t14 = lshr i64 %t12, %t13
  %t15 = trunc i64 %t14 to i32
  %t16 = xor i32 %t9, %t15
  ret i32 %t16
}

define dso_local i32 @"?never@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  unreachable
L2:
  %t2 = load i32, ptr %v20, align 4
  ret i32 %t2
}

define dso_local i32 @"?stop@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.trap()
  unreachable
L2:
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?likely@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?likely@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?likely@@YAHH@Z"(i32 0)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?bits@@YAHI_K@Z"(i32 15790080, i64 17592186044672)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?rotate@@YAII_K@Z"(i32 305419896, i64 81985529216486895)
  %t8 = urem i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?chosen@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?never@@YAHH@Z"(i32 7)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?stop@@YAHH@Z"(i32 8)
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?chosen@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?chosen@@YAHXZ" = comdat any

declare i32 @llvm.ctpop.i32(i32)

declare i64 @llvm.ctpop.i64(i64)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i64 @llvm.ctlz.i64(i64, i1)

declare i32 @llvm.cttz.i32(i32, i1)

declare i64 @llvm.cttz.i64(i64, i1)

declare i32 @llvm.fshl.i32(i32, i32, i32)

declare i32 @llvm.fshr.i32(i32, i32, i32)

declare i64 @llvm.fshl.i64(i64, i64, i64)

declare i64 @llvm.fshr.i64(i64, i64, i64)

declare void @llvm.trap()

