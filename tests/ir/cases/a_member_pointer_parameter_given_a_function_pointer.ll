target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?Free@@YAXAEAUW@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 0, ptr %v32, align 4
  store ptr @"?Free@@YAXAEAUW@@@Z", ptr %m0, align 8
  %t0 = call i32 @"??$Bind@P6AXAEAUW@@@Z@@YAHPEAUW@@$$QEAP6AXAEAU0@@Z@Z"(ptr %v32, ptr %m0)
  store i32 %t0, ptr %v33, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v32, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Bind@P6AXAEAUW@@@Z@@YAHPEAUW@@$$QEAP6AXAEAU0@@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v25, align 8
  call void %t1(ptr %t2)
  ret i32 2
}

$"??$Bind@P6AXAEAUW@@@Z@@YAHPEAUW@@$$QEAP6AXAEAU0@@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

