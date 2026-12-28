target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store ptr @"?twice@@YAHH@Z", ptr @"?global@@3PEAXEA", align 8
  ret void
}

@"?global@@3PEAXEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local ptr @"?get@@YAP6AHH@ZXZ"() {
L0:
  ret ptr @"?twice@@YAHH@Z"
}

define dso_local i32 @"?call@@YAHPEAXH@Z"(ptr %a0, i32 %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?chosen@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 1
}

define dso_local i32 @"?chosen@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v27 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v27, align 1
  ret i32 2
}

define dso_local i32 @"?fallback@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 1
}

define dso_local i32 @"?fallback@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local ptr @"?give@@YAPEAXP6AHH@Z@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [3 x ptr], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr @"?twice@@YAHH@Z", ptr %v36, align 8
  store ptr @"?twice@@YAHH@Z", ptr %v37, align 8
  %t0 = getelementptr inbounds i8, ptr %v37, i64 8
  store ptr @"?half@Table@@SAHH@Z", ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 24, i1 false)
  store ptr @"?twice@@YAHH@Z", ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  store ptr @"?half@Table@@SAHH@Z", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v38, i64 16
  %t3 = load ptr, ptr %v36, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %v36, align 8
  store ptr %t4, ptr %v39, align 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t5, i32 1)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v38, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t10, i32 20)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t6, %t12
  %t14 = load ptr, ptr %v39, align 8
  %t15 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t14, i32 3)
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr @"?global@@3PEAXEA", align 8
  %t19 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t18, i32 4)
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t17, %t20
  store i32 %t21, ptr %v40, align 4
  %t22 = load ptr, ptr %v36, align 8
  %t23 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t22, i32 5)
  %t24 = call ptr @"?get@@YAP6AHH@ZXZ"()
  %t25 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t24, i32 6)
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v36, align 8
  %t28 = call ptr @"?give@@YAPEAXP6AHH@Z@Z"(ptr %t27)
  %t29 = call i32 @"?call@@YAHPEAXH@Z"(ptr %t28, i32 7)
  %t30 = add nsw i32 %t26, %t29
  %t31 = load i32, ptr %v40, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v40, align 4
  %t33 = load ptr, ptr %v37, align 8
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %v38, i64 %t35
  %t37 = load ptr, ptr %t36, align 8
  %t38 = icmp eq ptr %t33, %t37
  %t39 = getelementptr inbounds i8, ptr %v37, i64 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = icmp ne ptr %t40, null
  %t42 = zext i1 %t38 to i32
  %t43 = zext i1 %t41 to i32
  %t44 = add nsw i32 %t42, %t43
  %t45 = load i32, ptr %v40, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v40, align 4
  %t47 = load i32, ptr %v40, align 4
  %t48 = mul nsw i32 %t47, 100
  %t49 = load ptr, ptr %v36, align 8
  %t50 = call i32 @"?chosen@@YAHPEAX@Z"(ptr %t49)
  %t51 = mul nsw i32 %t50, 10
  %t52 = add nsw i32 %t48, %t51
  %t53 = call i32 @"?fallback@@YAHPEBX@Z"(ptr @"?twice@@YAHH@Z")
  %t54 = add nsw i32 %t52, %t53
  ret i32 %t54
}

define linkonce_odr dso_local i32 @"?half@Table@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = sdiv i32 %t0, 2
  ret i32 %t1
}

$"?half@Table@@SAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

