target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?k24_use@@YAMXZ"() {
L0:
  %t0 = sitofp i32 4 to float
  %t1 = fmul float 0x4058000000000000, %t0
  %t2 = fadd float %t1, 0x4004000000000000
  %t3 = fdiv double 0x3FF0000000000000, 0x4010000000000000
  %t4 = fneg double %t3
  %t5 = sitofp i32 2 to double
  %t6 = fmul double %t4, %t5
  %t7 = fptrunc double %t6 to float
  %t8 = fadd float %t2, %t7
  ret float %t8
}

define dso_local void @"?Dump24@@YAXAEAUOut24@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?cs24b@@YAHP6AXAEAUOut24@@@Z@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 20, ptr %v47, align 4
  %t0 = load ptr, ptr %v45, align 8
  call void %t0(ptr %v47)
  %t1 = load i32, ptr %v47, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v68 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 0, ptr %v68, align 4
  %t0 = call i64 @"??$CreateStatic@$$V@?$Del24@$$A6AXAEAUOut24@@@Z$$V@@SA?AU0@P6AXAEAUOut24@@@Z@Z"(ptr @"?Dump24@@YAXAEAUOut24@@@Z")
  store i64 %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %m0, align 8
  call void %t1(ptr %v68)
  %t2 = call float @"?k24_use@@YAMXZ"()
  %t3 = fptosi float %t2 to i32
  %t4 = mul nsw i32 %t3, 10000
  %t5 = call i32 @"??$cs24@$$V@@YAHP6AXAEAUOut24@@@Z@Z"(ptr @"?Dump24@@YAXAEAUOut24@@@Z")
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?cs24b@@YAHP6AXAEAUOut24@@@Z@Z"(ptr @"?Dump24@@YAXAEAUOut24@@@Z")
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v68, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i64 @"??$CreateStatic@$$V@?$Del24@$$A6AXAEAUOut24@@@Z$$V@@SA?AU0@P6AXAEAUOut24@@@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v62 = alloca ptr, align 8
  %v66 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  store ptr %t0, ptr %v66, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v66, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$CreateStatic@$$V@?$Del24@$$A6AXAEAUOut24@@@Z$$V@@SA?AU0@P6AXAEAUOut24@@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cs24@$$V@@YAHP6AXAEAUOut24@@@Z@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v43 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 10, ptr %v43, align 4
  %t0 = load ptr, ptr %v39, align 8
  call void %t0(ptr %v43)
  %t1 = load i32, ptr %v43, align 4
  ret i32 %t1
}

$"??$cs24@$$V@@YAHP6AXAEAUOut24@@@Z@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

