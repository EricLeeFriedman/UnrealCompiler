target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca [16 x i8], align 8
  %v41 = alloca [16 x i8], align 8
  %t0 = call ptr @"??$?0$$V@?$State@$$V@@QEAA@XZ"(ptr %v40)
  store i32 1, ptr %m0, align 4
  store i8 99, ptr %m1, align 1
  %t1 = call ptr @"??$?0HD@?$State@HD@@QEAA@$$QEAH$$QEAD@Z"(ptr %v41, ptr %m0, ptr %m1)
  %t2 = load i32, ptr %v40, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = load i32, ptr %v41, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$State@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = trunc i64 0 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0Handle@@QEAA@W4Kind@0@@Z"(ptr %t3, i32 0)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0$$V@?$State@$$V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0HD@?$State@HD@@QEAA@$$QEAH$$QEAD@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load ptr, ptr %v44, align 8
  %t4 = call ptr @"??$?0HD@?$Tup@HD@@QEAA@$$QEAH$$QEAD@Z"(ptr %t1, ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0Handle@@QEAA@W4Kind@0@@Z"(ptr %t5, i32 0)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0HD@?$State@HD@@QEAA@$$QEAH$$QEAD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Handle@@QEAA@W4Kind@0@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 7 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Handle@@QEAA@W4Kind@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0HD@?$Tup@HD@@QEAA@$$QEAH$$QEAD@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  %t3 = add nsw i32 100, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0HD@?$Tup@HD@@QEAA@$$QEAH$$QEAD@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

