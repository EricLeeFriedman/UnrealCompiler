target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a2@@3PAY01HA" = dso_local global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?a1@@3PAHA" = dso_local global [2 x i32] [i32 5, i32 6], align 4

define dso_local i32 @"?f@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?g@@YAHAEAY01$$CBH@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local ptr @"?cref@@YAAEAY111$$CBHXZ"() {
L0:
  ret ptr @"?a2@@3PAY01HA"
}

define dso_local ptr @"?pick@@YAAEAY111$$CBH_N@Z"(i1 zeroext %a0) {
L0:
  %v27 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load i8, ptr %v27, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = call ptr @"?cref@@YAAEAY111$$CBHXZ"()
  br label %L3
L3:
  %t4 = phi ptr [ @"?a2@@3PAY01HA", %L1 ], [ %t3, %L2 ]
  ret ptr %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca i32, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v30, align 4
  %t22 = load i32, ptr %v30, align 4
  %t23 = call i32 @"?f@@YAHAEAY111$$CBH@Z"(ptr @"?a2@@3PAY01HA")
  %t24 = call i32 @"?g@@YAHAEAY01$$CBH@Z"(ptr @"?a1@@3PAHA")
  %t25 = add nsw i32 %t23, %t24
  %t26 = call ptr @"?pick@@YAAEAY111$$CBH_N@Z"(i1 zeroext true)
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t25, %t33
  %t35 = mul nsw i32 1000, %t34
  %t36 = add nsw i32 %t22, %t35
  ret i32 %t36
}

