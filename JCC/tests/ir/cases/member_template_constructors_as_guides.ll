target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = call ptr @"??$?0D@?$c_s@H@@QEAA@HD@Z"(ptr %v30, i32 %t0, i8 97)
  store i8 97, ptr %m0, align 1
  %t2 = call ptr @"??0?$c_s@D@@QEAA@J$$QEAD@Z"(ptr %v31, i32 2, ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v30, i64 4, i1 false)
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??$c_which@H@@YAHU?$c_s@H@@@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v30, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v31, i64 4, i1 false)
  %t8 = load i32, ptr %m2, align 4
  %t9 = call i32 @"??$c_which@D@@YAHU?$c_s@D@@@Z"(i32 %t8)
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v31, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t7, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?0D@?$c_s@H@@QEAA@HD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store i8 %a1, ptr %v21, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0D@?$c_s@H@@QEAA@HD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$c_s@D@@QEAA@J$$QEAD@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$c_s@D@@QEAA@J$$QEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_which@H@@YAHU?$c_s@H@@@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$c_which@H@@YAHU?$c_s@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_which@D@@YAHU?$c_s@D@@@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$c_which@D@@YAHU?$c_s@D@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

