target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = trunc i32 3 to i8
  store i8 %t1, ptr %t0, align 1
  %t2 = getelementptr inbounds i8, ptr %m0, i64 5
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = call i32 @"??$Make@UD@@X@?$TI@UD@@@@SA?AU0@AEBUD@@@Z"(ptr %m0)
  store i32 %t4, ptr %v59, align 4
  %t5 = load i32, ptr %v59, align 4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$Make@UD@@X@?$TI@UD@@@@SA?AU0@AEBUD@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca ptr, align 8
  %v56 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %v56, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v56, i64 4, i1 false)
  %t5 = load i32, ptr %m0, align 4
  ret i32 %t5
}

$"??$Make@UD@@X@?$TI@UD@@@@SA?AU0@AEBUD@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

