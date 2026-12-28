target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 7
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %t0 = call i64 @"??$Create@$$V@?$Del@$$A6AHXZ$$V@@SA?AU0@P6AHXZ@Z"(ptr @"lambda.0.invoke")
  store i64 %t0, ptr %v39, align 8
  %t1 = call i64 @"??$Create@$$V@?$Del@$$A6AHH@Z$$V@@SA?AU0@P6AHH@Z@Z"(ptr @"lambda.1.invoke")
  store i64 %t1, ptr %v40, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i32 %t2()
  %t4 = load ptr, ptr %v40, align 8
  %t5 = call i32 %t4(i32 5)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i64 @"??$Create@$$V@?$Del@$$A6AHXZ$$V@@SA?AU0@P6AHXZ@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  %v37 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v37, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v37, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$Create@$$V@?$Del@$$A6AHXZ$$V@@SA?AU0@P6AHXZ@Z" = comdat any

define linkonce_odr dso_local i64 @"??$Create@$$V@?$Del@$$A6AHH@Z$$V@@SA?AU0@P6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  %v37 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v37, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v37, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$Create@$$V@?$Del@$$A6AHH@Z$$V@@SA?AU0@P6AHH@Z@Z" = comdat any

define internal i32 @"lambda.0.invoke"() {
L0:
  %r = call i32 @"lambda.0"(ptr null)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

