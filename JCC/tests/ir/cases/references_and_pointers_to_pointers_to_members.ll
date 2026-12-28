target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a1@@YAHAEAP8W@@EAAHH@ZPEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %v18, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 1)
  ret i32 %t3
}

define dso_local i32 @"?a2@@YAHAEBQ8W@@EAAHH@ZPEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 2)
  ret i32 %t3
}

define dso_local i32 @"?a3@@YAHPEAP8W@@EAAHH@ZPEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 3)
  ret i32 %t3
}

define dso_local i32 @"?a4@@YAHPEBQ8W@@EAAHH@ZAEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 4)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 0, ptr %v36, align 4
  store ptr @"?on@W@@QEAAHH@Z", ptr %v37, align 8
  store ptr @"?on@W@@QEAAHH@Z", ptr %v38, align 8
  %t0 = call i32 @"?a1@@YAHAEAP8W@@EAAHH@ZPEAU1@@Z"(ptr %v37, ptr %v36)
  %t1 = call i32 @"?a2@@YAHAEBQ8W@@EAAHH@ZPEAU1@@Z"(ptr %v37, ptr %v36)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?a3@@YAHPEAP8W@@EAAHH@ZPEAU1@@Z"(ptr %v37, ptr %v36)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?a4@@YAHPEBQ8W@@EAAHH@ZAEAU1@@Z"(ptr %v38, ptr %v36)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$a5@AEAP8W@@EAAHH@Z@@YAHAEAP8W@@EAAHH@ZPEAU0@@Z"(ptr %v37, ptr %v36)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$a5@AEBQ8W@@EAAHH@Z@@YAHAEBQ8W@@EAAHH@ZPEAU0@@Z"(ptr %v38, ptr %v36)
  %t10 = add nsw i32 %t8, %t9
  store ptr @"?on@W@@QEAAHH@Z", ptr %m0, align 8
  %t11 = call i32 @"??$a5@P8W@@EAAHH@Z@@YAH$$QEAP8W@@EAAHH@ZPEAU0@@Z"(ptr %m0, ptr %v36)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?on@W@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?on@W@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@AEAP8W@@EAAHH@Z@@YAHAEAP8W@@EAAHH@ZPEAU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 5)
  ret i32 %t3
}

$"??$a5@AEAP8W@@EAAHH@Z@@YAHAEAP8W@@EAAHH@ZPEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@AEBQ8W@@EAAHH@Z@@YAHAEBQ8W@@EAAHH@ZPEAU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 5)
  ret i32 %t3
}

$"??$a5@AEBQ8W@@EAAHH@Z@@YAHAEBQ8W@@EAAHH@ZPEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@P8W@@EAAHH@Z@@YAH$$QEAP8W@@EAAHH@ZPEAU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %t0, i32 5)
  ret i32 %t3
}

$"??$a5@P8W@@EAAHH@Z@@YAH$$QEAP8W@@EAAHH@ZPEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

