target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?signaling_float@@YAMXZ"() {
L0:
  ret float 0x7FF0000020000000
}

define dso_local double @"?signaling_double@@YANXZ"() {
L0:
  ret double 0x7FF0000000000001
}

define dso_local ptr @"?find@@YAPEBDPEBDH_K@Z"(ptr %a0, i32 %a1, i64 %a2) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca i64, align 8
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v14, align 4
  store i64 %a2, ptr %v15, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %v14, align 4
  %t2 = load i64, ptr %v15, align 8
  %t3 = call ptr @memchr(ptr %t0, i32 %t1, i64 %t2)
  ret ptr %t3
}

define dso_local zeroext i1 @"?times@@YA_N_K0PEA_K@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v17 = alloca i64, align 8
  %v18 = alloca i64, align 8
  %v19 = alloca ptr, align 8
  store i64 %a0, ptr %v17, align 8
  store i64 %a1, ptr %v18, align 8
  store ptr %a2, ptr %v19, align 8
  %t0 = load i64, ptr %v17, align 8
  %t1 = load i64, ptr %v18, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  store i64 %t4, ptr %t2, align 8
  %t5 = extractvalue { i64, i1 } %t3, 1
  ret i1 %t5
}

define dso_local zeroext i1 @"?times_signed@@YA_NHHPEAH@Z"(i32 %a0, i32 %a1, ptr %a2) {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  store ptr %a2, ptr %v23, align 8
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %t0, i32 %t1)
  %t4 = extractvalue { i32, i1 } %t3, 0
  store i32 %t4, ptr %t2, align 4
  %t5 = extractvalue { i32, i1 } %t3, 1
  ret i1 %t5
}

define dso_local zeroext i1 @"?plus@@YA_NIIPEAI@Z"(i32 %a0, i32 %a1, ptr %a2) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  store ptr %a2, ptr %v27, align 8
  %t0 = load i32, ptr %v25, align 4
  %t1 = load i32, ptr %v26, align 4
  %t2 = load ptr, ptr %v27, align 8
  %t3 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %t0, i32 %t1)
  %t4 = extractvalue { i32, i1 } %t3, 0
  store i32 %t4, ptr %t2, align 4
  %t5 = extractvalue { i32, i1 } %t3, 1
  ret i1 %t5
}

define dso_local zeroext i1 @"?minus@@YA_N_J0PEA_J@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca i64, align 8
  %v31 = alloca ptr, align 8
  store i64 %a0, ptr %v29, align 8
  store i64 %a1, ptr %v30, align 8
  store ptr %a2, ptr %v31, align 8
  %t0 = load i64, ptr %v29, align 8
  %t1 = load i64, ptr %v30, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 %t0, i64 %t1)
  %t4 = extractvalue { i64, i1 } %t3, 0
  store i64 %t4, ptr %t2, align 8
  %t5 = extractvalue { i64, i1 } %t3, 1
  ret i1 %t5
}

define dso_local i32 @"?promised@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i64, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i64, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca [7 x i8], align 1
  %v42 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v36, align 8
  store i32 0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v39, align 8
  %t2 = call float @"?signaling_float@@YAMXZ"()
  %t3 = call float @"?signaling_float@@YAMXZ"()
  %t4 = fcmp une float %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call double @"?signaling_double@@YANXZ"()
  %t6 = call double @"?signaling_double@@YANXZ"()
  %t7 = fcmp une double %t5, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  %t9 = zext i1 %t8 to i32
  store i32 %t9, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 @.str.0, i64 7, i1 false)
  %t10 = sext i8 100 to i32
  %t11 = sext i32 6 to i64
  %t12 = call ptr @"?find@@YAPEBDPEBDH_K@Z"(ptr %v41, i32 %t10, i64 %t11)
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = ptrtoint ptr %v41 to i64
  %t15 = sub i64 %t13, %t14
  %t16 = sext i32 3 to i64
  %t17 = icmp eq i64 %t15, %t16
  br i1 %t17, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t18 = phi i32 [ 0, %L3 ], [ 100, %L4 ]
  store i32 %t18, ptr %v42, align 4
  %t19 = load i32, ptr %v40, align 4
  %t20 = sext i32 3 to i64
  %t21 = sext i32 5 to i64
  %t22 = call zeroext i1 @"?times@@YA_N_K0PEA_K@Z"(i64 %t20, i64 %t21, ptr %v36)
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t19, %t23
  %t25 = xor i64 0, -1
  %t26 = sext i32 2 to i64
  %t27 = call zeroext i1 @"?times@@YA_N_K0PEA_K@Z"(i64 %t25, i64 %t26, ptr %v36)
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 2
  %t30 = add nsw i32 %t24, %t29
  %t31 = shl i32 1, 30
  %t32 = call zeroext i1 @"?times_signed@@YA_NHHPEAH@Z"(i32 %t31, i32 4, ptr %v37)
  %t33 = zext i1 %t32 to i32
  %t34 = mul nsw i32 %t33, 4
  %t35 = add nsw i32 %t30, %t34
  %t36 = xor i32 0, -1
  %t37 = call zeroext i1 @"?plus@@YA_NIIPEAI@Z"(i32 %t36, i32 1, ptr %v38)
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 8
  %t40 = add nsw i32 %t35, %t39
  %t41 = sext i32 1 to i64
  %t42 = sext i32 3 to i64
  %t43 = call zeroext i1 @"?minus@@YA_N_J0PEA_J@Z"(i64 %t41, i64 %t42, ptr %v39)
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 16
  %t46 = add nsw i32 %t40, %t45
  %t47 = load i64, ptr %v39, align 8
  %t48 = trunc i64 %t47 to i32
  %t49 = add nsw i32 %t46, %t48
  %t50 = load i32, ptr %v42, align 4
  %t51 = add nsw i32 %t49, %t50
  %t52 = call i32 @"?promised@@YAHH@Z"(i32 4)
  %t53 = add nsw i32 %t51, %t52
  ret i32 %t53
}

declare ptr @memchr(ptr, i32, i64)

declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64)

declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32)

declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32)

declare { i64, i1 } @llvm.ssub.with.overflow.i64(i64, i64)

@.str.0 = private unnamed_addr constant [7 x i8] c"abcdef\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

