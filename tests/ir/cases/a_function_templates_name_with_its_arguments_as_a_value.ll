target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Made@A@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?call@@YAHP6AXAEBUInit@@@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v30, align 4
  store i32 %t0, ptr %v32, align 4
  %t1 = load ptr, ptr %v29, align 8
  call void %t1(ptr %v32)
  %t2 = load i32, ptr @"?Made@A@@2HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?f1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?call@@YAHP6AXAEBUInit@@@ZH@Z"(ptr @"??$InternalConstructor@UA@@@@YAXAEBUInit@@@Z", i32 3)
  ret i32 %t0
}

define dso_local i32 @"?f2@@YAHXZ"() {
L0:
  %v35 = alloca ptr, align 8
  store ptr @"??$InternalConstructor@UA@@@@YAXAEBUInit@@@Z", ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call i32 @"?call@@YAHP6AXAEBUInit@@@ZH@Z"(ptr %t0, i32 4)
  ret i32 %t1
}

define dso_local i32 @"?f3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?call@@YAHP6AXAEBUInit@@@ZH@Z"(ptr @"??$InternalConstructor@UA@@@@YAXAEBUInit@@@Z", i32 5)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YAHXZ"()
  %t1 = call i32 @"?f2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$SizeOf@UA@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"??$InternalConstructor@UA@@@@YAXAEBUInit@@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?Made@A@@2HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?Made@A@@2HA", align 4
  ret void
}

$"??$InternalConstructor@UA@@@@YAXAEBUInit@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$SizeOf@UA@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$SizeOf@UA@@@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

