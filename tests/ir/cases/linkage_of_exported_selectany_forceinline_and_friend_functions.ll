target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@Exp@@2HA" = dso_local dllexport global i32 3, align 4

$"?chosen@@3HA" = comdat any

@"?chosen@@3HA" = weak_odr dso_local global i32 5, comdat, align 4

define weak_odr dso_local dllexport i32 @"?get@Exp@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Exp@@QEBAHXZ" = comdat any

define dso_local dllexport i32 @"?out@Exp@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local dllexport i32 @"?exported@@YAHH@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define weak_odr dso_local dllexport i32 @"?exported_inline@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?exported_inline@@YAHH@Z" = comdat any

define dso_local i32 @"?deduced@@YA@H@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 1, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 2, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 2, ptr %v41, align 4
  %t0 = call i32 @"?get@Exp@@QEBAHXZ"(ptr %v39)
  %t1 = call i32 @"?out@Exp@@QEBAHXZ"(ptr %v39)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?count@Exp@@2HA", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?exported@@YAHH@Z"(i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?exported_inline@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr @"?chosen@@3HA", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?forced@@YAHH@Z"(i32 1)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?peek@@YAHAEBUFr@@@Z"(ptr %v40)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call zeroext i1 @"??8@YA_NAEBUFr@@0@Z"(ptr %v40, ptr %v41)
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"?deduced@@YA@H@Z"(i32 1)
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"?forced@@YAHH@Z"(i32 %a0) alwaysinline comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

$"?forced@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?peek@@YAHAEBUFr@@@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?peek@@YAHAEBUFr@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUFr@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8@YA_NAEBUFr@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

