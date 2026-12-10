target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [24 x i8], align 8
  %v35 = alloca i32, align 4
  store i32 4, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 24, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v34, i64 8
  store ptr %v33, ptr %m0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store ptr %v33, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??$Emplace@PEAHUValue@@@?$Map@PEAHUValue@@@@QEAAAEAUValue@@$$QEAPEAH$$QEAU1@@Z"(ptr %v34, ptr %m0, ptr %m1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v35, align 4
  %t5 = load i32, ptr %v35, align 4
  %t6 = getelementptr inbounds i8, ptr %v34, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  store i64 0, ptr %m2, align 8
  %t11 = call i32 @"??$size_of@_J@@YAH$$QEA_J@Z"(ptr %m2)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  store i32 1, ptr %m3, align 4
  %t14 = call i32 @"??$size_of@H@@YAH$$QEAH@Z"(ptr %m3)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??$Emplace@PEAHUValue@@@?$Map@PEAHUValue@@@@QEAAAEAUValue@@$$QEAPEAH$$QEAU1@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t5, ptr align 8 %t3, i64 16, i1 false)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  ret ptr %t7
}

$"??$Emplace@PEAHUValue@@@?$Map@PEAHUValue@@@@QEAAAEAUValue@@$$QEAPEAH$$QEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@_J@@YAH$$QEA_J@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$size_of@_J@@YAH$$QEA_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@H@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size_of@H@@YAH$$QEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

