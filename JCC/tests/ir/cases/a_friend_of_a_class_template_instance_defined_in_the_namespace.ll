target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$Samp@$01@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v23, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr %v22, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %v22, align 8
  ret ptr %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 0, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  store i32 3, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 4, ptr %t0, align 4
  call void @"??$ser@V?$Samp@$01@@@@YAXAEAUAr@@AEAV?$Samp@$01@@@Z"(ptr %v31, ptr %v32)
  %t1 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$Samp@$01@@@Z"(ptr %v31, ptr %v32)
  %t2 = load i32, ptr %v31, align 4
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$ser@V?$Samp@$01@@@@YAXAEAUAr@@AEAV?$Samp@$01@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAV?$Samp@$01@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$ser@V?$Samp@$01@@@@YAXAEAUAr@@AEAV?$Samp@$01@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

