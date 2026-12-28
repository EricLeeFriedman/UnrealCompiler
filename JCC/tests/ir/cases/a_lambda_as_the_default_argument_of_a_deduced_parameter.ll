target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i1 true
}

define dso_local i32 @"?f0@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  store ptr @"lambda.0.invoke", ptr %m1, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call zeroext i1 @"??$l0@PEAHP6A_NAEAH@Z@@YA_NPEAH$$QEAP6A_NAEAH@Z@Z"(ptr %t0, ptr %m1)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define dso_local i32 @"?f1@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr @"lambda.1.invoke", ptr %m1, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call zeroext i1 @"??$l1@PEAHP6A_NAEAH@Z@@YA_NPEAH$$QEAP6A_NAEAH@Z@Z"(ptr %t0, ptr %m1)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define dso_local i32 @"?f2@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr @"lambda.2.invoke", ptr %m1, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call zeroext i1 @"??$l2@PEAHP6A_NPEAH@Z@@YA_NPEAH$$QEAP6A_N0@Z@Z"(ptr %t0, ptr %m1)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define dso_local i32 @"?f3@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call zeroext i1 @"??$l3@PEAHP6A_NPEAH@Z@@YA_NPEAHP6A_N0@Z@Z"(ptr %t0, ptr @"lambda.3.invoke")
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal zeroext i1 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define dso_local i32 @"?f4@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call zeroext i1 @"??$l4@PEAH@@YA_NPEAHP6A_N0@Z@Z"(ptr %t0, ptr @"lambda.4.invoke")
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 1, ptr %v64, align 4
  %t0 = call i32 @"?f0@@YAHPEAH@Z"(ptr %v64)
  %t1 = call i32 @"?f1@@YAHPEAH@Z"(ptr %v64)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f2@@YAHPEAH@Z"(ptr %v64)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?f3@@YAHPEAH@Z"(ptr %v64)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f4@@YAHPEAH@Z"(ptr %v64)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local zeroext i1 @"??$l0@PEAHP6A_NAEAH@Z@@YA_NPEAH$$QEAP6A_NAEAH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = call zeroext i1 %t1(ptr %t2)
  ret i1 %t3
}

$"??$l0@PEAHP6A_NAEAH@Z@@YA_NPEAH$$QEAP6A_NAEAH@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$l1@PEAHP6A_NAEAH@Z@@YA_NPEAH$$QEAP6A_NAEAH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = call zeroext i1 %t1(ptr %t2)
  ret i1 %t3
}

$"??$l1@PEAHP6A_NAEAH@Z@@YA_NPEAH$$QEAP6A_NAEAH@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$l2@PEAHP6A_NPEAH@Z@@YA_NPEAH$$QEAP6A_N0@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call zeroext i1 %t1(ptr %t2)
  ret i1 %t3
}

$"??$l2@PEAHP6A_NPEAH@Z@@YA_NPEAH$$QEAP6A_N0@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$l3@PEAHP6A_NPEAH@Z@@YA_NPEAHP6A_N0@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = call zeroext i1 %t0(ptr %t1)
  ret i1 %t2
}

$"??$l3@PEAHP6A_NPEAH@Z@@YA_NPEAHP6A_N0@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$l4@PEAH@@YA_NPEAHP6A_N0@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = call zeroext i1 %t0(ptr %t1)
  ret i1 %t2
}

$"??$l4@PEAH@@YA_NPEAHP6A_N0@Z@Z" = comdat any

define internal zeroext i1 @"lambda.0.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.0"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.1.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.1"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.2.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.2"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.3.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.3"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.4.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.4"(ptr null, ptr %a0)
  ret i1 %r
}

