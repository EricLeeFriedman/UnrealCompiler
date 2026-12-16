target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v67 = alloca i32, align 4
  %v68 = alloca [8 x i8], align 8
  %v69 = alloca [8 x i8], align 8
  %v70 = alloca [4 x i8], align 4
  store i32 4, ptr %v67, align 4
  %t0 = call ptr @"??0?$Box@H@lib@@QEAA@AEAH@Z"(ptr %v68, ptr %v67)
  call void @llvm.memset.p0.i64(ptr align 8 %v69, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v69, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v69, i64 8, i1 false)
  %t2 = load i64, ptr %m1, align 8
  %t3 = call ptr @"??$?0U?$Iter@F@lib@@@?$Queue@FJH@lib@@QEAA@U?$Iter@F@1@0@Z"(ptr %v70, i64 %t1, i64 %t2)
  %t4 = call i32 @"??$boxed@H@@YAHXZ"()
  %t5 = load ptr, ptr %v68, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v70, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = trunc i64 4 to i32
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0?$Box@H@lib@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@lib@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$Iter@F@lib@@@?$Queue@FJH@lib@@QEAA@U?$Iter@F@1@0@Z"(ptr %this, i64 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 8
  store i64 %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$Iter@F@lib@@@?$Queue@FJH@lib@@QEAA@U?$Iter@F@1@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$boxed@H@@YAHXZ"() comdat {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca [8 x i8], align 8
  store i32 3, ptr %v63, align 4
  %t0 = call ptr @"??0?$Box@H@lib@@QEAA@AEAH@Z"(ptr %v64, ptr %v63)
  %t1 = load ptr, ptr %v64, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$boxed@H@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

