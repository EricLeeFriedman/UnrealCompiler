target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@N1@@YAHZZ"(...) {
L0:
  ret i32 7
}

define dso_local i32 @"?wo@N1@@YAHZZ"(...) {
L0:
  ret i32 8
}

define dso_local i32 @"?b@@YAHAEBUIn@Outer@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v87 = alloca ptr, align 8
  %v88 = alloca i32, align 4
  store ptr %a0, ptr %v87, align 8
  store i32 %a1, ptr %v88, align 4
  ret i32 14
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@W4K@I@N1@@@N1@@YAHW4K@I@0@@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"?h@N1@@YAHZZ"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 (...) @"?wo@N1@@YAHZZ"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 (...) @"?ff@I@N1@@YAHZZ"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@@YAHAEBUIn@Outer@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?t7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?tm@@YAHAEBUIn@?$TO@H@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?b@@YAHAEBUIn@Outer@@H@Z"(ptr %m0, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 (...) @"?z@@YAHZZ"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 (...) @"?wo@N1@@YAHZZ"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?o@@YAHAEBUBase@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?t12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 (...) @"?wo@N1@@YAHZZ"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v102 = alloca i32, align 4
  store i32 0, ptr %v102, align 4
  %t0 = load i32, ptr %v102, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?t1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v102, align 4
  %t4 = load i32, ptr %v102, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"?t2@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v102, align 4
  %t8 = load i32, ptr %v102, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call i32 @"?t3@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v102, align 4
  %t12 = load i32, ptr %v102, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"?t5@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v102, align 4
  %t16 = load i32, ptr %v102, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"?t6@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v102, align 4
  %t20 = load i32, ptr %v102, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"?t7@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v102, align 4
  %t24 = load i32, ptr %v102, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = call i32 @"?t8@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v102, align 4
  %t28 = load i32, ptr %v102, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = call i32 @"?t9@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v102, align 4
  %t32 = load i32, ptr %v102, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = call i32 @"?t10@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v102, align 4
  %t36 = load i32, ptr %v102, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = call i32 @"?t11@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v102, align 4
  %t40 = load i32, ptr %v102, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = call i32 @"?t12@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v102, align 4
  %t44 = load i32, ptr %v102, align 4
  ret i32 %t44
}

define linkonce_odr dso_local i32 @"??$g@W4K@I@N1@@@N1@@YAHW4K@I@0@@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 6
}

$"??$g@W4K@I@N1@@@N1@@YAHW4K@I@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?ff@I@N1@@YAHZZ"(...) comdat {
L0:
  ret i32 21
}

$"?ff@I@N1@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@@YAHAEBUIn@Outer@@@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 4
}

$"?m@@YAHAEBUIn@Outer@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?tm@@YAHAEBUIn@?$TO@H@@@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  ret i32 5
}

$"?tm@@YAHAEBUIn@?$TO@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?z@@YAHZZ"(...) comdat {
L0:
  ret i32 9
}

$"?z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?o@@YAHAEBUBase@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i32 2
}

$"?o@@YAHAEBUBase@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

