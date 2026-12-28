target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define dso_local i32 @"?f0@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call zeroext i1 @"??$l5@PEAH@@YA_NPEAHP6A_NAEAH@Z@Z"(ptr %t0, ptr @"lambda.0.invoke")
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define dso_local i32 @"?f1@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call zeroext i1 @"??$l6@PEAH@@YA_NPEAHP6A_NAEAH@Z@Z"(ptr %t0, ptr @"lambda.1.invoke")
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?f3@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %v44, align 8
  %t2 = call zeroext i1 @"??$l8@PEAH@@YA_NPEAHH@Z"(ptr %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca i32, align 4
  store i32 1, ptr %v47, align 4
  %t0 = call i32 @"?f0@@YAHPEAH@Z"(ptr %v47)
  %t1 = call i32 @"?f1@@YAHPEAH@Z"(ptr %v47)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f3@@YAHPEAH@Z"(ptr %v47)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local zeroext i1 @"??$l5@PEAH@@YA_NPEAHP6A_NAEAH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %v15, align 8
  %t2 = call zeroext i1 %t0(ptr %t1)
  ret i1 %t2
}

$"??$l5@PEAH@@YA_NPEAHP6A_NAEAH@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$l6@PEAH@@YA_NPEAHP6A_NAEAH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v22, align 8
  %t2 = call zeroext i1 %t0(ptr %t1)
  ret i1 %t2
}

$"??$l6@PEAH@@YA_NPEAHP6A_NAEAH@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$l8@PEAH@@YA_NPEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = icmp ne i32 %t0, 0
  ret i1 %t1
}

$"??$l8@PEAH@@YA_NPEAHH@Z" = comdat any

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

