target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?numbers@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0T@@QEAA@ZZ"(ptr %v35, i32 0)
  %t1 = call ptr (ptr, ...) @"??0T@@QEAA@ZZ"(ptr %v36, i32 0)
  %t2 = load i32, ptr %v35, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v36, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?fits@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0UA@@@T@@QEAA@UA@@@Z"(ptr %v38, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call ptr (ptr, ...) @"??0T@@QEAA@ZZ"(ptr %v39, i8 %t2)
  %t4 = load i32, ptr %v38, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v39, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?not_constant@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call ptr (ptr, ...) @"??0T@@QEAA@ZZ"(ptr %v41, i8 %t0)
  %t2 = load i32, ptr %v41, align 4
  ret i32 %t2
}

define dso_local i32 @"?by_size@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0H@C@@QEAA@H@Z"(ptr %v43, i32 1)
  %t1 = sitofp i32 1 to double
  %t2 = call ptr @"??0C@@QEAA@N@Z"(ptr %v44, double %t1)
  %t3 = call ptr @"??$?0D@C@@QEAA@D@Z"(ptr %v45, i8 97)
  %t4 = load i32, ptr %v43, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v44, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v45, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"?labeled@@YAHH@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr %v46, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?looped@@YAHXZ"() {
L0:
  %v49 = alloca i32, align 4
  store i32 0, ptr %v49, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v49, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v49, align 4
  %t2 = load i32, ptr %v49, align 4
  %t3 = icmp slt i32 %t2, 4
  br i1 %t3, label %L2, label %L3
L2:
  br label %L1
L3:
  br label %L4
L4:
  br label %L5
L5:
  %t4 = load i32, ptr %v49, align 4
  %t5 = mul nsw i32 %t4, 10
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?numbers@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = call i32 @"?fits@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?not_constant@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?by_size@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?labeled@@YAHH@Z"(i32 3)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?looped@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UA@@@T@@QEAA@UA@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v21, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UA@@@T@@QEAA@UA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@C@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0D@C@@QEAA@D@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

