target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca [264 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 264, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = call ptr @"??$make@UItem@@H@@YAPEAUItem@@AEAUStack@@$$QEAH@Z"(ptr %v36, ptr %m0)
  store ptr %t0, ptr %v37, align 8
  %t1 = call ptr @"??2@YAPEAX_KAEAUStack@@HH@Z"(i64 16, ptr %v36, i32 2, i32 8)
  %t2 = call ptr @"??0Item@@QEAA@H@Z"(ptr %t1, i32 5)
  store ptr %t1, ptr %v38, align 8
  %t3 = call ptr @"??2@YAPEAX_KAEAUStack@@HH@Z"(i64 16, ptr %v36, i32 1, i32 16)
  %t4 = call ptr @"??0Item@@QEAA@H@Z"(ptr %t3, i32 6)
  store ptr %t3, ptr %v39, align 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v38, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i64, ptr %t8, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %v39, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v36, i64 256
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t16, %t19
  %t21 = getelementptr inbounds i8, ptr %v36, i64 260
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??$make@UItem@@H@@YAPEAUItem@@AEAUStack@@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call ptr @"??2@YAPEAX_KAEAUStack@@HH@Z"(i64 16, ptr %t0, i32 1, i32 8)
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0Item@@QEAA@H@Z"(ptr %t1, i32 %t3)
  ret ptr %t1
}

$"??$make@UItem@@H@@YAPEAUItem@@AEAUStack@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2@YAPEAX_KAEAUStack@@HH@Z"(i64 %a0, ptr %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v17 = alloca i64, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  store i64 %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  store i32 %a2, ptr %v19, align 4
  store i32 %a3, ptr %v20, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load ptr, ptr %v18, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 256
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr %v22, align 8
  %t6 = load i64, ptr %v17, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = load i32, ptr %v19, align 4
  %t9 = mul nsw i32 %t7, %t8
  %t10 = load ptr, ptr %v18, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 256
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t9
  store i32 %t13, ptr %t11, align 4
  %t14 = load i32, ptr %v20, align 4
  %t15 = load ptr, ptr %v18, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 260
  store i32 %t14, ptr %t16, align 4
  %t17 = load ptr, ptr %v22, align 8
  ret ptr %t17
}

$"??2@YAPEAX_KAEAUStack@@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v27, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = sext i32 %t5 to i64
  store i64 %t6, ptr %t3, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Item@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

