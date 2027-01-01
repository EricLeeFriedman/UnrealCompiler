target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$use@H@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$use@_J@@YAH_J@Z"(i64 2)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i32 3 to i8
  %t6 = call i32 @"??$use@D@@YAHD@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$use@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca i32, align 4
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = call ptr @"??0?$Box@H@@QEAA@H@Z"(ptr %v22, i32 %t0)
  %t2 = load i32, ptr %v19, align 4
  %t3 = call ptr @"??0?$Box@H@@QEAA@H@Z"(ptr %v23, i32 %t2)
  %t4 = add i64 4, 4
  %t5 = add i64 %t4, 4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %v24, align 4
  %t7 = load i32, ptr %v22, align 4
  %t8 = load i32, ptr %v23, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v24, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v24, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %v23, i64 4, i1 false)
  %t12 = load i32, ptr %v24, align 4
  %t13 = load i32, ptr %v25, align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = trunc i64 4 to i32
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

$"??$use@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v19 = alloca i64, align 8
  %v22 = alloca [8 x i8], align 8
  %v23 = alloca [8 x i8], align 8
  %v24 = alloca i32, align 4
  %v25 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = load i64, ptr %v19, align 8
  %t1 = call ptr @"??0?$Box@_J@@QEAA@_J@Z"(ptr %v22, i64 %t0)
  %t2 = load i64, ptr %v19, align 8
  %t3 = call ptr @"??0?$Box@_J@@QEAA@_J@Z"(ptr %v23, i64 %t2)
  %t4 = add i64 8, 8
  %t5 = add i64 %t4, 8
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %v24, align 4
  %t7 = load i64, ptr %v22, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = load i64, ptr %v23, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v24, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v24, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v25, ptr align 8 %v23, i64 8, i1 false)
  %t14 = load i32, ptr %v24, align 4
  %t15 = load i64, ptr %v25, align 8
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t14, %t16
  %t18 = trunc i64 8 to i32
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

$"??$use@_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v19 = alloca i8, align 1
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v19, align 1
  %t0 = load i8, ptr %v19, align 1
  %t1 = call ptr @"??0?$Box@D@@QEAA@D@Z"(ptr %v22, i8 %t0)
  %t2 = load i8, ptr %v19, align 1
  %t3 = call ptr @"??0?$Box@D@@QEAA@D@Z"(ptr %v23, i8 %t2)
  %t4 = add i64 1, 1
  %t5 = add i64 %t4, 1
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %v24, align 4
  %t7 = load i8, ptr %v22, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = load i8, ptr %v23, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v24, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v24, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %v23, i64 1, i1 false)
  %t14 = load i32, ptr %v24, align 4
  %t15 = load i8, ptr %v25, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t14, %t16
  %t18 = trunc i64 1 to i32
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

$"??$use@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@_J@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v16, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@_J@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v16, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v16, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@D@@QEAA@D@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

