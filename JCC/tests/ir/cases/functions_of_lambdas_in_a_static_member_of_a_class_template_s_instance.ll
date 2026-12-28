target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 5, ptr %v37, align 4
  %t0 = call ptr @"??$Make@UD@@HH@@YAPEBUImpl@@HH@Z"(i32 1, i32 2)
  store ptr %t0, ptr %v38, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %v37, i32 3)
  %t4 = load ptr, ptr %v38, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %v37)
  %t8 = mul nsw i32 %t7, 100
  %t9 = load ptr, ptr %v38, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??$Make@UD@@HH@@YAPEBUImpl@@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  ret ptr @"?Instance@?$Iface@UD@@$01@@2UImpl@@B"
}

$"??$Make@UD@@HH@@YAPEBUImpl@@HH@Z" = comdat any

define internal i32 @"lambda.0.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, ptr %a0)
  ret i32 %r
}

define internal void @"lambda.1.invoke"(ptr %a0, i32 %a1) {
L0:
  call void @"lambda.1"(ptr null, ptr %a0, i32 %a1)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal void @"lambda.1"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?Instance@?$Iface@UD@@$01@@2UImpl@@B" = comdat any

@"?Instance@?$Iface@UD@@$01@@2UImpl@@B" = linkonce_odr dso_local constant <{ [8 x i8], ptr, ptr }> <{ [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @"lambda.0.invoke", ptr @"lambda.1.invoke" }>, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

