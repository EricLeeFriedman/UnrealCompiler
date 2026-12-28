target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 3
}

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0K@@QEAA@P6AHH@Z@Z"(ptr %v56, ptr @"?h@@YAHH@Z")
  %t1 = call ptr @"??0K@@QEAA@P6AHH@Z@Z"(ptr %v57, ptr @"?h@@YAHH@Z")
  %t2 = call ptr @"??0K2@@QEAA@P6AHPEAH@Z@Z"(ptr %v58, ptr @"??$h@H@@YAHPEAH@Z")
  %t3 = call ptr @"??BA@@QEBAA6AHH@ZXZ"(ptr %v59)
  store ptr %t3, ptr %v61, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 8, i1 false)
  store ptr @"?f1@@YAHH@Z", ptr %v62, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v63, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 @.str.0, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v63, i64 4
  store i32 4, ptr %t4, align 4
  %t5 = load ptr, ptr %v56, align 8
  %t6 = call i32 %t5(i32 1)
  %t7 = load ptr, ptr %v57, align 8
  %t8 = call i32 %t7(i32 1)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v58, align 8
  %t12 = call i32 %t11(ptr null)
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v61, align 8
  %t16 = call i32 %t15(i32 1)
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t14, %t17
  %t19 = call ptr @"??BC@@QEAA$$Q6AHH@ZXZ"(ptr %v62)
  %t20 = call i32 %t19(i32 5)
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t18, %t21
  %t23 = trunc i64 8 to i32
  %t24 = mul nsw i32 %t23, 100000
  %t25 = add nsw i32 %t22, %t24
  %t26 = sext i32 1 to i64
  %t27 = getelementptr inbounds i8, ptr %v63, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = sext i8 %t28 to i32
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t25, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  ret i32 9
}

$"??$h@H@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K2@@QEAA@P6AHPEAH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v39, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K2@@QEAA@P6AHPEAH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??BA@@QEBAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@@YAHH@Z"
}

$"??BA@@QEBAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BC@@QEAA$$Q6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BC@@QEAA$$Q6AHH@ZXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

