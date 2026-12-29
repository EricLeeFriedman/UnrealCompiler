target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?throws@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?never@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?called@@YAHH@Z"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  ret i32 %t0
}

define dso_local i32 @"?quiet@@YAHH@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  ret i32 %t0
}

define dso_local i32 @"?object@@YAHULoud@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?listed@@YAHUP@@@Z"(i64 %a0) {
L0:
  %v50 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [1 x i8], align 1
  %v61 = alloca [24 x i8], align 1
  %v63 = alloca i32, align 4
  %v64 = alloca i8, align 1
  %t0 = call ptr @"??0K@@QEAA@H@Z"(ptr %v58, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v61, i8 0, i64 24, i1 false)
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %v61, align 1
  %t2 = getelementptr inbounds i8, ptr %v61, i64 1
  %t3 = zext i1 true to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %v61, i64 2
  %t5 = zext i1 true to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = getelementptr inbounds i8, ptr %v61, i64 3
  %t7 = zext i1 false to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v61, i64 4
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = getelementptr inbounds i8, ptr %v61, i64 5
  %t11 = zext i1 false to i8
  store i8 %t11, ptr %t10, align 1
  %t12 = getelementptr inbounds i8, ptr %v61, i64 6
  %t13 = zext i1 false to i8
  store i8 %t13, ptr %t12, align 1
  %t14 = getelementptr inbounds i8, ptr %v61, i64 7
  %t15 = zext i1 true to i8
  store i8 %t15, ptr %t14, align 1
  %t16 = getelementptr inbounds i8, ptr %v61, i64 8
  %t17 = zext i1 false to i8
  store i8 %t17, ptr %t16, align 1
  %t18 = getelementptr inbounds i8, ptr %v61, i64 9
  %t19 = zext i1 true to i8
  store i8 %t19, ptr %t18, align 1
  %t20 = getelementptr inbounds i8, ptr %v61, i64 10
  %t21 = zext i1 false to i8
  store i8 %t21, ptr %t20, align 1
  %t22 = getelementptr inbounds i8, ptr %v61, i64 11
  %t23 = zext i1 true to i8
  store i8 %t23, ptr %t22, align 1
  %t24 = getelementptr inbounds i8, ptr %v61, i64 12
  %t25 = zext i1 true to i8
  store i8 %t25, ptr %t24, align 1
  %t26 = getelementptr inbounds i8, ptr %v61, i64 13
  %t27 = zext i1 false to i8
  store i8 %t27, ptr %t26, align 1
  %t28 = getelementptr inbounds i8, ptr %v61, i64 14
  %t29 = zext i1 true to i8
  store i8 %t29, ptr %t28, align 1
  %t30 = getelementptr inbounds i8, ptr %v61, i64 15
  %t31 = zext i1 false to i8
  store i8 %t31, ptr %t30, align 1
  %t32 = getelementptr inbounds i8, ptr %v61, i64 16
  %t33 = zext i1 true to i8
  store i8 %t33, ptr %t32, align 1
  %t34 = getelementptr inbounds i8, ptr %v61, i64 17
  %t35 = zext i1 false to i8
  store i8 %t35, ptr %t34, align 1
  %t36 = getelementptr inbounds i8, ptr %v61, i64 18
  %t37 = zext i1 false to i8
  store i8 %t37, ptr %t36, align 1
  %t38 = getelementptr inbounds i8, ptr %v61, i64 19
  %t39 = zext i1 true to i8
  store i8 %t39, ptr %t38, align 1
  %t40 = getelementptr inbounds i8, ptr %v61, i64 20
  %t41 = zext i1 false to i8
  store i8 %t41, ptr %t40, align 1
  %t42 = getelementptr inbounds i8, ptr %v61, i64 21
  %t43 = zext i1 true to i8
  store i8 %t43, ptr %t42, align 1
  %t44 = getelementptr inbounds i8, ptr %v61, i64 22
  %t45 = zext i1 true to i8
  store i8 %t45, ptr %t44, align 1
  %t46 = getelementptr inbounds i8, ptr %v61, i64 23
  %t47 = zext i1 true to i8
  store i8 %t47, ptr %t46, align 1
  store i32 0, ptr %v63, align 4
  store ptr %v61, ptr %m1, align 8
  %t48 = getelementptr inbounds i8, ptr %v61, i64 24
  store ptr %t48, ptr %m2, align 8
  br label %L1
L1:
  %t49 = load ptr, ptr %m1, align 8
  %t50 = load ptr, ptr %m2, align 8
  %t51 = icmp ne ptr %t49, %t50
  br i1 %t51, label %L2, label %L4
L2:
  %t52 = load ptr, ptr %m1, align 8
  %t53 = load i8, ptr %t52, align 1
  %t54 = trunc i8 %t53 to i1
  %t55 = zext i1 %t54 to i8
  store i8 %t55, ptr %v64, align 1
  %t56 = load i32, ptr %v63, align 4
  %t57 = mul nsw i32 %t56, 2
  %t58 = load i8, ptr %v64, align 1
  %t59 = trunc i8 %t58 to i1
  %t60 = zext i1 %t59 to i32
  %t61 = add nsw i32 %t57, %t60
  %t62 = srem i32 %t61, 1000003
  store i32 %t62, ptr %v63, align 4
  br label %L3
L3:
  %t63 = load ptr, ptr %m1, align 8
  %t64 = getelementptr inbounds i8, ptr %t63, i64 1
  store ptr %t64, ptr %m1, align 8
  br label %L1
L4:
  %t65 = load i32, ptr %v63, align 4
  ret i32 %t65
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

