target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v32 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 7, ptr %v30, align 4
  store ptr null, ptr %v32, align 8
  store ptr null, ptr %v36, align 8
  call void @"??$fill@HUbox@@$$V@@YAXAEAP6AHAEAUbox@@@Z@Z"(ptr %v32)
  call void @"??$fill@HUbox@@HH@@YAXAEAP6AHAEAUbox@@HH@Z@Z"(ptr %v36)
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call i32 %t0(ptr %v30)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %v36, align 8
  %t4 = call i32 %t3(ptr %v30, i32 2, i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"??$unnamed@$$V@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$unnamed@HHD@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$fill@HUbox@@$$V@@YAXAEAP6AHAEAUbox@@@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  store ptr @"lambda.1.invoke", ptr %t0, align 8
  ret void
}

$"??$fill@HUbox@@$$V@@YAXAEAP6AHAEAUbox@@@Z@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v22 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v38, align 4
  store i32 %a2, ptr %v39, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v39, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$fill@HUbox@@HH@@YAXAEAP6AHAEAUbox@@HH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  store ptr @"lambda.3.invoke", ptr %t0, align 8
  ret void
}

$"??$fill@HUbox@@HH@@YAXAEAP6AHAEAUbox@@HH@Z@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$unnamed@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca ptr, align 8
  store ptr @"lambda.5.invoke", ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 %t0()
  ret i32 %t1
}

$"??$unnamed@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure, i32 %a0, i32 %a1, i8 %a2) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i8, align 1
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i8 %a2, ptr %v40, align 1
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$unnamed@HHD@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca ptr, align 8
  store ptr @"lambda.7.invoke", ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 %t0(i32 0, i32 0, i8 0)
  ret i32 %t1
}

$"??$unnamed@HHD@@YAHXZ" = comdat any

define internal i32 @"lambda.1.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, ptr %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %r = call i32 @"lambda.3"(ptr null, ptr %a0, i32 %a1, i32 %a2)
  ret i32 %r
}

define internal i32 @"lambda.5.invoke"() {
L0:
  %r = call i32 @"lambda.5"(ptr null)
  ret i32 %r
}

define internal i32 @"lambda.7.invoke"(i32 %a0, i32 %a1, i8 %a2) {
L0:
  %r = call i32 @"lambda.7"(ptr null, i32 %a0, i32 %a1, i8 %a2)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

