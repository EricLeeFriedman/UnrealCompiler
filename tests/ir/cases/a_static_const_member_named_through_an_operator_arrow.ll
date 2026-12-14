target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?groups@@YAIU?$Ref@UShader@@@@I@Z"(i64 %a0, i32 %a1) {
L0:
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  store i64 %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = call ptr @"??C?$Ref@UShader@@@@QEBAPEAUShader@@XZ"(ptr %v27)
  %t2 = call i32 @"??$DivideAndRoundUp@I@@YAIII@Z"(i32 %t0, i32 64)
  %t3 = call ptr @"??C?$Ref@UShader@@@@QEBAPEAUShader@@XZ"(ptr %v27)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t5 = add i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 1, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v32, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"?groups@@YAIU?$Ref@UShader@@@@I@Z"(i64 %t0, i32 130)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??C?$Ref@UShader@@@@QEBAPEAUShader@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$Ref@UShader@@@@QEBAPEAUShader@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$DivideAndRoundUp@I@@YAIII@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v24, align 4
  %t2 = add i32 %t0, %t1
  %t3 = sub i32 %t2, 1
  %t4 = load i32, ptr %v24, align 4
  %t5 = udiv i32 %t3, %t4
  ret i32 %t5
}

$"??$DivideAndRoundUp@I@@YAIII@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

