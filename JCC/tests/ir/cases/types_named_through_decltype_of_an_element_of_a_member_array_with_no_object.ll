target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  store float 0x4004000000000000, ptr %m0, align 4
  %t0 = call ptr @"??$?0M@?$Val@UCh@@@@QEAA@$$QEAMH@Z"(ptr %v39, ptr %m0, i32 1)
  store float 0x4008000000000000, ptr %m1, align 4
  %t1 = call ptr @"??$?0M@?$Val@UCh@@@@QEAA@$$QEAMH@Z"(ptr %v40, ptr %m1, i32 2)
  %t2 = load float, ptr %v39, align 4
  %t3 = fptosi float %t2 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = getelementptr inbounds i8, ptr %v39, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v40, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = trunc i64 4 to i32
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$?0M@?$Val@UCh@@@@QEAA@$$QEAMH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load float, ptr %t2, align 4
  store float %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load i32, ptr %v35, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0M@?$Val@UCh@@@@QEAA@$$QEAMH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

