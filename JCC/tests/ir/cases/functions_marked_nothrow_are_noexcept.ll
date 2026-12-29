target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?by_declspec@@YAXH@Z"(i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  ret void
}

define dso_local void @"?by_attribute@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?by_throw@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?later@Part@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?taken@@YAHP6AXX_E@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  ret i32 7
}

define dso_local i32 @"?taken@@YAHH@Z"(i32 %a0) {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  ret i32 8
}

define dso_local i32 @"?pointers@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$kind@P6AXH@_E@@YAHP6AXH@_E@Z"(ptr @"?by_declspec@@YAXH@Z")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$kind@P8Part@@EAAXX_E@@YAHP8Part@@EAAXX_E@Z"(ptr @"?member@Part@@QEAAXXZ")
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$kind@P8Part@@EAAHH@_E@@YAHP8Part@@EAAHH@_E@Z"(ptr @"?later@Part@@QEAAHH@Z")
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$kind@P8Part@@EAAXXZ@@YAHP8Part@@EAAXXZ@Z"(ptr @"?plain@Part@@QEAAXXZ")
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?arguments@@YAHXZ"() {
L0:
  %t0 = call i32 @"?taken@@YAHP6AXX_E@Z"(ptr @"?by_attribute@@YAXXZ")
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?taken@@YAHP6AXX_E@Z"(ptr @"?by_throw@@YAXXZ")
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?taken@@YAHP6AXX_E@Z"(ptr @"?single@Part@@SAXXZ")
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$told@$00@@YAHP6AXH@_E@Z"(ptr @"?by_declspec@@YAXH@Z")
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$plain_pointer@$1?by_attribute@@YAXXZ@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 5
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 6
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  %t0 = load i32, ptr %v96, align 4
  ret i32 %t0
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  ret void
}

define dso_local i32 @"?lambdas@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v93 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v95 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v93, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v94, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v95, ptr align 1 %m2, i64 1, i1 false)
  %t0 = call i32 @"??$kind@P6AHX_E@@YAHP6AHX_E@Z"(ptr @"lambda.0.invoke")
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$kind@P6AHXZ@@YAHP6AHXZ@Z"(ptr @"lambda.1.invoke")
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?taken@@YAHP6AXX_E@Z"(ptr @"lambda.3.invoke")
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"lambda.0.invoke"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$plain_pointer@$1?__invoke@V<lambda_762_arg>@?A0x74C3D617@@@@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v98 = alloca [8 x i8], align 8
  %v100 = alloca ptr, align 8
  store ptr @"??_7Part@@6B@", ptr %v98, align 8
  store ptr @"??_7Whole@@6B@", ptr %v98, align 8
  store ptr @"??_9Part@@$BA@AA", ptr %v100, align 8
  %t0 = call i32 @"?pointers@@YAHXZ"()
  %t1 = call i32 @"?arguments@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?lambdas@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v100, align 8
  %t6 = call i32 %t5(ptr %v98, i32 2)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?later@Part@@QEAAHH@Z"(ptr %v98, i32 1)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$kind@P6AXH@_E@@YAHP6AXH@_E@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 4
}

$"??$kind@P6AXH@_E@@YAHP6AXH@_E@Z" = comdat any

define linkonce_odr dso_local void @"?member@Part@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?member@Part@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind@P8Part@@EAAXX_E@@YAHP8Part@@EAAXX_E@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 6
}

$"??$kind@P8Part@@EAAXX_E@@YAHP8Part@@EAAXX_E@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@P8Part@@EAAHH@_E@@YAHP8Part@@EAAHH@_E@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 6
}

$"??$kind@P8Part@@EAAHH@_E@@YAHP8Part@@EAAHH@_E@Z" = comdat any

define linkonce_odr dso_local void @"?plain@Part@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?plain@Part@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind@P8Part@@EAAXXZ@@YAHP8Part@@EAAXXZ@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 5
}

$"??$kind@P8Part@@EAAXXZ@@YAHP8Part@@EAAXXZ@Z" = comdat any

define linkonce_odr dso_local void @"?single@Part@@SAXXZ"() comdat {
L0:
  ret void
}

$"?single@Part@@SAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$told@$00@@YAHP6AXH@_E@Z"(ptr %a0) comdat {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$told@$00@@YAHP6AXH@_E@Z" = comdat any

define linkonce_odr dso_local i32 @"??$plain_pointer@$1?by_attribute@@YAXXZ@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$plain_pointer@$1?by_attribute@@YAXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind@P6AHX_E@@YAHP6AHX_E@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 4
}

$"??$kind@P6AHX_E@@YAHP6AHX_E@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@P6AHXZ@@YAHP6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 3
}

$"??$kind@P6AHXZ@@YAHP6AHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$plain_pointer@$1?__invoke@V<lambda_762_arg>@?A0x74C3D617@@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$plain_pointer@$1?__invoke@V<lambda_762_arg>@?A0x74C3D617@@@@@YAHXZ" = comdat any

@"??_7Part@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7Part@@6B@" = comdat any

@"??_7Whole@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?shared@Whole@@UEAAJH@Z"], comdat, align 8

$"??_7Whole@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?shared@Whole@@UEAAJH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?shared@Whole@@UEAAJH@Z" = comdat any

declare dso_local void @_purecall()

define internal i32 @"lambda.0.invoke"() {
L0:
  %r = call i32 @"lambda.0"(ptr null)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"() {
L0:
  %r = call i32 @"lambda.1"(ptr null)
  ret i32 %r
}

define internal void @"lambda.3.invoke"() {
L0:
  call void @"lambda.3"(ptr null)
  ret void
}

$"??_9Part@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Part@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

