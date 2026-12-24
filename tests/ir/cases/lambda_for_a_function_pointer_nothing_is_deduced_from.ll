target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 7
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v61 = alloca [2 x i32], align 4
  %v62 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  store i32 5, ptr %v61, align 4
  %t0 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 6, ptr %t0, align 4
  store ptr %v61, ptr %v62, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = call i32 @"??$sorted@PEAH@@YAHPEAHP6AHPEBH@Z@Z"(ptr %t1, ptr @"lambda.0.invoke")
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load ptr, ptr %v62, align 8
  %t5 = call i32 @"??$picks@PEAH@@YAHPEAHP6AHPEBH@Z@Z"(ptr %t4, ptr @"lambda.1.invoke")
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"??$whole@H@@YAHHP6AHH@Z@Z"(i32 3, ptr @"lambda.2.invoke")
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$fixed@H@@YAHHP6AHH@Z@Z"(i32 3, ptr @"lambda.3.invoke")
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$result@H@@YAHHP6AHH@Z@Z"(i32 3, ptr @"lambda.4.invoke")
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$sorted@PEAH@@YAHPEAHP6AHPEBH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call i32 %t0(ptr %t1)
  ret i32 %t2
}

$"??$sorted@PEAH@@YAHPEAHP6AHPEBH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$picks@PEAH@@YAHPEAHP6AHPEBH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v39, align 8
  ret i32 3
}

$"??$picks@PEAH@@YAHPEAHP6AHPEBH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$whole@H@@YAHHP6AHH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v43 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  store i32 %a0, ptr %v43, align 4
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$whole@H@@YAHHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fixed@H@@YAHHP6AHH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v49 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  store i32 %a0, ptr %v49, align 4
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??$fixed@H@@YAHHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$result@H@@YAHHP6AHH@Z@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v55 = alloca i32, align 4
  %v57 = alloca ptr, align 8
  store i32 %a0, ptr %v55, align 4
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call i32 %t0(i32 4)
  ret i32 %t1
}

$"??$result@H@@YAHHP6AHH@Z@Z" = comdat any

define internal i32 @"lambda.0.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, ptr %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, ptr %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.4.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.4"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

